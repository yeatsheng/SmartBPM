using System;
using System.Collections.Generic;
using System.Globalization;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Topco.DAL.Services.DB;

public partial class YZSoft_forms_CommonUILibrary_eformPRG_MasterView : BaseUserControl
{
    private readonly ERPService _erpSrv;
    private readonly IDbService _dbSrv;

    public string CoCode { get; set; }
    public string FormInstID { get; set; }
    public string DocType { get; set; }

    public YZSoft_forms_CommonUILibrary_eformPRG_MasterView()
    {
        _erpSrv = new ERPService(LoginUser.Language);
        _dbSrv = new DbService();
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
        var masterData = new PRGMasterModel();
        var sql = " select * from dpu151 where cocode=:cocode and req_serino =:forminstid and doc_type =:docType ";
        var sqlParams = new
        {
            cocode = CoCode,
            formInstID = FormInstID,
            docType = DocType,
        };

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, CoCode))
        {
            var result = ee.Query<PRGMasterModel>(sql, sqlParams);

            if (result.Any()) masterData = result.FirstOrDefault();
        }

        this.SetCtrlValue(masterData);

        lblPAYMT3.Text = !string.IsNullOrEmpty(masterData.PAYMT3) ? masterData.PAYMT3 : PageLangs.Get("None", "無");
        lblADD_CAUSE.Text = _erpSrv.GetAddCause(masterData.ADD_CAUSE);
        lblPU_TYPE.Text = _erpSrv.GetPUType(masterData.PU_TYPE);
        lblCONT_YN.Text = _erpSrv.GetYesOrNo(masterData.CONT_YN);
        lblDELIVERY_TYPE.Text = _erpSrv.GetDeliveryType(masterData.DELIVERY_TYPE);

        lblCURRAMT1.Text = masterData.CURRAMT1.HasValue
            ? string.Format("{0} {1}", masterData.CURR, masterData.CURRAMT1.Value.FormatDecimal(_erpSrv.GetDecimalPoint(masterData.CURR)))
            : "";
        lblAmt1.Text = masterData.AMT1.HasValue
            ? string.Format("{0} {1}", masterData.CURR, masterData.AMT1.Value.FormatDecimal(_erpSrv.GetDecimalPoint(masterData.CURR)))
            : "";
        lblAmt1_Value.Text = masterData.AMT1.HasValue ? masterData.AMT1.Value.ToString() : string.Empty;


        if (!string.IsNullOrEmpty(masterData.DOC_DEPTNO))
        {
            var deptInfo = _erpSrv.GetDeptInfo(masterData.COCODE, masterData.DOC_DEPTNO);
            lblDoc_DeptName.Text = LoginUser.Language == "en_US" ? deptInfo.DEPTNAMEE : deptInfo.DEPTNAMEC;
        }

        var invUserInfo = _erpSrv.GetEmpInfo(masterData.COCODE, masterData.INV_EMPNO);
        lblINV_EMPNO.Text = LoginUser.Language == "en_US" ? invUserInfo.EMPNAMEE_WITH_EMPNO : invUserInfo.EMPNAMEC_WITH_EMPNO;

        var chkUserInfo = _erpSrv.GetEmpInfo(masterData.COCODE, masterData.CHECK_EMPNO);
        lblCHECK_EMPNO.Text = LoginUser.Language == "en_US" ? chkUserInfo.EMPNAMEE_WITH_EMPNO : chkUserInfo.EMPNAMEC_WITH_EMPNO;

        var addUserInfo = _erpSrv.GetEmpInfo(masterData.COCODE, masterData.ADD_EMPNO);
        lblADD_EMPNO.Text = LoginUser.Language == "en_US" ? addUserInfo.EMPNAMEE_WITH_EMPNO : addUserInfo.EMPNAMEC_WITH_EMPNO;
        lblADD_DEPTNO.Text = LoginUser.Language == "en_US" ? addUserInfo.DEPTNAMEE_WITH_DEPTNO : addUserInfo.DEPTNAMEC_WITH_DEPTNO;
        lblADD_TEL.Text = addUserInfo.TELEPHONE;
        lblADD_EXT_NO.Text = addUserInfo.EXT_NO;

        var reqUserInfo = _erpSrv.GetEmpInfo(masterData.COCODE, masterData.REQ_EMPNO);
        lblREQ_EMPNO.Text = LoginUser.Language == "en_US" ? reqUserInfo.EMPNAMEE_WITH_EMPNO : reqUserInfo.EMPNAMEC_WITH_EMPNO;
        lblREQ_DEPTNO.Text = LoginUser.Language == "en_US" ? reqUserInfo.DEPTNAMEE_WITH_DEPTNO : reqUserInfo.DEPTNAMEC_WITH_DEPTNO;
        lblREQ_TEL.Text = reqUserInfo.TELEPHONE;
        lblREQ_EXT_NO.Text = reqUserInfo.EXT_NO;

        var signUserInfo = _erpSrv.GetEmpInfo(masterData.COCODE, masterData.SIGN_EMPNO);
        lblSIGN_EMPNO.Text = LoginUser.Language == "en_US" ? signUserInfo.EMPNAMEE_WITH_EMPNO : signUserInfo.EMPNAMEC_WITH_EMPNO;
        lblSIGN_DEPTNO.Text = LoginUser.Language == "en_US" ? signUserInfo.DEPTNAMEE_WITH_DEPTNO : signUserInfo.DEPTNAMEC_WITH_DEPTNO;
        lblSIGN_TEL.Text = signUserInfo.TELEPHONE;
        lblSIGN_EXT_NO.Text = signUserInfo.EXT_NO;
    }

    private void BindDetailData()
    {
        var sql = @"
         SELECT a.doc_seq, a.itemno, c.abbv_e,c.abbv_c,a.qty, a.qty1, a.memo1, a.memo2, a.curramt1, a.cust_pono, a.pd_date, a.currprice1,
            a.exunit, Get_Item_Stock_Qty(a.cocode, a.itemno, a.doc_deptno) as item_stock_qty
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

        rowData.ABBV = LoginUser.Language == "en_US" ? rowData.ABBV_E : rowData.ABBV_C;
        rowData.CURRAMT1 = rowData.CURRAMT1.ToDecimal().FormatDecimal(_erpSrv.GetDecimalPoint(lblCURR.Text));
        rowData.CURRPRICE1 = rowData.CURRPRICE1.ToDecimal().FormatDecimal(_erpSrv.GetDecimalPoint(lblCURR.Text));
        rowData.PD_DATE = rowData.PD_DATE.FormatDateDisplay();

        e.Item.SetCtrlValue(rowData);
    }
}