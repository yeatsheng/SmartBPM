using System;
using System.Collections.Generic;
using System.Data;
using System.Globalization;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Topco.DAL.Services.DB;
using Topco.Utility.Extends;

public partial class YZSoft_forms_CommonUILibrary_erpPJPSC_MasterView : BaseUserControl
{
    private readonly ERPService _erpSrv;
    private readonly ERPPJPSCService _frmmSrv;
    private readonly IDbService _dbSrv;

    public string CoCode { get; set; }
    public string FormInstID { get; set; }
    public string DocType { get; set; }
    public string HtmlMemo { get; set; }

    public YZSoft_forms_CommonUILibrary_erpPJPSC_MasterView()
    {
        _erpSrv = new ERPService(LoginUser.Language);
        _dbSrv = new DbService();
        _frmmSrv = new ERPPJPSCService(_dbSrv, _logSrv);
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

        lblPD_DATE.Text = masterData.PD_DATE.FormatDateDisplay();
        lblCHECK_DATE.Text = masterData.CHECK_DATE.FormatDateDisplay();
        lblCHECK_DATE1.Text = masterData.CHECK_DATE1.FormatDateDisplay();
        switch (masterData.CHECK_RESULT)
        {
            case "Q":
                lblCHECK_RESULT.Text = string.Format(PageLangs.Get("CHECK_RESULT_Q", "合格，全數進貨。"));
                break;
            case "P":
                lblCHECK_RESULT.Text = string.Format(PageLangs.Get("CHECK_RESULT_P", "部分不合格，核退數{0} pcs/sets，予以扣款NT${1}。"), masterData.RETURN_QTY, masterData.RETURN_AMT);
                break;
            case "X":
                lblCHECK_RESULT.Text = string.Format(PageLangs.Get("CHECK_RESULT_X", "不合格，全數予以退貨，供應商同意於{0}前重新辦理進貨。"), masterData.RESTOCK_DATE.FormatDateDisplay());
                break;
            default:
                lblCHECK_RESULT.Text = "";
                break;
        }

        HtmlMemo = HttpUtility.HtmlEncode(masterData.MEMO).Replace("\n", "<br>");
    }

    private void BindDetailData()
    {
        rptDetail.DataSource = _frmmSrv.GetDetailData(CoCode, DocType, FormInstID);
        rptDetail.DataBind();
    }
}