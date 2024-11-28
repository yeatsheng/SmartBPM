using System;
using System.Collections.Generic;
using System.Data;
using System.Globalization;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Topco.DAL.Services.DB;

public partial class YZSoft_forms_CommonUILibrary_erpPRG_MasterView : BaseUserControl
{
    private readonly ERPService _erpSrv;
    private readonly ERPPRGService _frmmSrv;
    private readonly IDbService _dbSrv;

    public string CoCode { get; set; }
    public string FormInstID { get; set; }
    public string DocType { get; set; }

    public YZSoft_forms_CommonUILibrary_erpPRG_MasterView()
    {
        _erpSrv = new ERPService(LoginUser.Language);
        _dbSrv = new DbService();
        _frmmSrv = new ERPPRGService();
    }

    protected void Page_Load(object sender, EventArgs e)
    {

    }

    public override void DataBind()
    {
        BindMasterData();
        BindDetailData();
    }

    private void BindMasterData()
    {
        var masterData = _frmmSrv.GetMasterData(CoCode, DocType, FormInstID);

        this.SetCtrlValue(masterData);

        lblPAYMT3.Text = !string.IsNullOrEmpty(masterData.PAYMT3) ? masterData.PAYMT3 : PageLangs.Get("None", "無");
        lblADD_CAUSE.Text = _erpSrv.GetAddCause(masterData.ADD_CAUSE);
        lblPU_TYPE.Text = _erpSrv.GetPUType(masterData.PU_TYPE);
        lblCONT_YN.Text = _erpSrv.GetYesOrNo(masterData.CONT_YN);
        lblDELIVERY_TYPE.Text = _erpSrv.GetDeliveryType(masterData.DELIVERY_TYPE);

        lblCURRAMT1.Text = masterData.CURRAMT1.HasValue
            ? string.Format("{0} {1}", masterData.CURR, masterData.CURRAMT1.Value.FormatDecimal(_erpSrv.GetDecimalPoint(masterData.CURR)))
            : "";

        lblEXRATE.Text = masterData.EXRATE.HasValue
            ? masterData.EXRATE.Value.FormatDecimal(_erpSrv.GetDecimalPoint(masterData.CURR))
            : string.Empty;

        if (!string.IsNullOrEmpty(masterData.DOC_DEPTNO))
        {
            var deptInfo = _erpSrv.GetDeptInfo(masterData.COCODE, masterData.DOC_DEPTNO);
            lblDoc_DeptName.Text = LoginUser.Language == "en_US" ? deptInfo.DEPTNAMEE : deptInfo.DEPTNAMEC;
        }

        lblCHECKLIST.Text = string.Format("<a href=\"/WebRoot/Approve/PRG_CHECKLIST_Approve.aspx?doc_type=PRG&FormInstSN={0}&cocode={1}&tid={2}\" target=\"_self\" style=\"text-decoration:underline;color:Blue\">{0}</a>", masterData.DOC_NO, masterData.COCODE, tid);

        var userInfos = _erpSrv.GetEmpInfos(masterData.COCODE, new List<string> { masterData.INV_EMPNO, masterData.CHECK_EMPNO, masterData.ADD_EMPNO, masterData.REQ_EMPNO, masterData.SIGN_EMPNO });
        var chkUserInfo = userInfos.FirstOrDefault(x => x.EMPNO == masterData.CHECK_EMPNO) ?? new EmpInfoModel();
        lblCHECK_EMPNO.Text = LoginUser.Language == "en_US" ? chkUserInfo.EMPNAMEE_WITH_EMPNO : chkUserInfo.EMPNAMEC_WITH_EMPNO;

        var addUserInfo = userInfos.FirstOrDefault(x => x.EMPNO == masterData.ADD_EMPNO) ?? new EmpInfoModel();
        lblADD_EMPNO.Text = LoginUser.Language == "en_US" ? addUserInfo.EMPNAMEE_WITH_EMPNO : addUserInfo.EMPNAMEC_WITH_EMPNO;
        lblADD_DEPTNO.Text = LoginUser.Language == "en_US" ? addUserInfo.DEPTNAMEE_WITH_DEPTNO : addUserInfo.DEPTNAMEC_WITH_DEPTNO;
        lblADD_TEL.Text = addUserInfo.TELEPHONE;
        lblADD_EXT_NO.Text = addUserInfo.EXT_NO;

        var reqUserInfo = userInfos.FirstOrDefault(x => x.EMPNO == masterData.REQ_EMPNO) ?? new EmpInfoModel();
        lblREQ_EMPNO.Text = LoginUser.Language == "en_US" ? reqUserInfo.EMPNAMEE_WITH_EMPNO : reqUserInfo.EMPNAMEC_WITH_EMPNO;
        lblREQ_DEPTNO.Text = LoginUser.Language == "en_US" ? reqUserInfo.DEPTNAMEE_WITH_DEPTNO : reqUserInfo.DEPTNAMEC_WITH_DEPTNO;
        lblREQ_TEL.Text = reqUserInfo.TELEPHONE;
        lblREQ_EXT_NO.Text = reqUserInfo.EXT_NO;

        lblAmt1.Text = masterData.AMT1.HasValue
            ? string.Format("{0} {1}", reqUserInfo.LOCAL_CURRENCY, masterData.AMT1.Value.FormatDecimal(_erpSrv.GetDecimalPoint(reqUserInfo.LOCAL_CURRENCY)))
            : string.Empty;
        lblAmt1_Value.Text = masterData.AMT1.HasValue ? masterData.AMT1.Value.ToString() : string.Empty;

        var signUserInfo = userInfos.FirstOrDefault(x => x.EMPNO == masterData.SIGN_EMPNO) ?? new EmpInfoModel();
        lblSIGN_EMPNO.Text = LoginUser.Language == "en_US" ? signUserInfo.EMPNAMEE_WITH_EMPNO : signUserInfo.EMPNAMEC_WITH_EMPNO;
        lblSIGN_DEPTNO.Text = LoginUser.Language == "en_US" ? signUserInfo.DEPTNAMEE_WITH_DEPTNO : signUserInfo.DEPTNAMEC_WITH_DEPTNO;
        lblSIGN_TEL.Text = signUserInfo.TELEPHONE;
        lblSIGN_EXT_NO.Text = signUserInfo.EXT_NO;
    }

    private void BindDetailData()
    {
        var sql = @"
            SELECT a.doc_seq, a.itemno, c.abbv_e,c.abbv_c,a.qty, a.qty1, a.memo1, a.memo2, a.curramt1, a.cust_pono, a.pd_date, a.currprice1, a.exunit, a.suno_memo
            FROM DPU152 a
            LEFT JOIN DCD101 c ON a.cocode=c.cocode AND a.suno=c.cuno
            WHERE a.cocode =:cocode AND a.req_serino =:forminstid
            ORDER BY a.doc_seq ASC
        ";

        var sqlParams = new
        {
            cocode = CoCode,
            formInstID = FormInstID,
        };

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, CoCode))
        {
            rptDetail.DataSource = ee.Query<PRGDetailModel>(sql, sqlParams);
            rptDetail.DataBind();
        }
    }

    protected void rptDetail_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        var rowData = e.Item.DataItem as PRGDetailModel;

        if (rowData == null) return;

        rowData.ABBV = LoginUser.Language == "en_US" ? rowData.ABBV_E : (string.IsNullOrEmpty(rowData.ABBV_C) ? rowData.SUNO_MEMO : rowData.ABBV_C);
        rowData.CURRAMT1 = rowData.CURRAMT1.ToDecimal().FormatDecimal(_erpSrv.GetDecimalPoint(lblCURR.Text));
        rowData.CURRPRICE1 = rowData.CURRPRICE1.ToDecimal().FormatDecimal(_erpSrv.GetDecimalPoint(lblCURR.Text));
        rowData.PD_DATE = rowData.PD_DATE.FormatDateDisplay();

        e.Item.SetCtrlValue(rowData);
    }
}