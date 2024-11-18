using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using Topco.Utility.Services;

public partial class YZSoft_forms_CommonUILibrary_UcSelectCoSign : BaseUserControl
{
    private string _XDataBindTable = "APP_EFORM_COSIGN";
    private string _XDataBindTableCosignByAdd = "APP_EFORM_COMMON";
    /// <summary>
    /// 是否依會簽人員選擇順序進行簽核資料綁定的資料表
    /// </summary>
    public string XDataBindTableCosignByAdd
    {
        get { return _XDataBindTableCosignByAdd; }
        set { _XDataBindTableCosignByAdd = value; }
    }
    /// <summary>
    ///會簽人員資料綁定的資料表
    /// </summary>
    public string XDataBindTable
    {
        get { return _XDataBindTable; }
        set { _XDataBindTable = value; }
    }
    /// <summary>
    /// 是否顯示順序簽核選項
    /// </summary>
    public bool HasOption
    {
        get
        {
            return divChooseOption.Visible;
        }
        set
        {
            divChooseOption.Visible = value;
        }
    }
    /// <summary>
    /// 開窗資料來源
    /// </summary>
    public IEnumerable<CoSignDialogSelectModel> DialogSource { get; set; }
    /// <summary>
    /// 開窗按鈕的名稱
    /// </summary>
    public string DialogBtnText { get; set; }
    public bool ReadOnly { get; set; }
    public string TitleName { get; set; }
    public int ColSize { get; set; }
    /// <summary>
    /// 依照該欄位順序顯示會簽人員
    /// </summary>
    public string AssignDestinationUserColName { get; set; }
    protected void Page_Load(object sender, EventArgs e)
    {
        _logSrv.Log(LogLevel.Information, string.Format("開始 Page_Load:{0} {1}", ControlName, tid));

        TitleName = TitleName ?? PageLangs.Get("EForm_CoSign", "會簽人員");

        tableCoSign.SetGridAttr(tableName: XDataBindTable, hasHeader: false);
        lblCosignUser.XDataBind = lblCosignUser.GetBPMBindingString(XDataBindTable);
        lblCosignUserName.XDataBind = lblCosignUserName.GetBPMBindingString(XDataBindTable);

        ColSize = 12;

        if (ReadOnly)
        {
            macCoSign.ReadOnly = ReadOnly;
            pHint.Visible = false;
            macCoSign.Visible = false;
            macCoSign.Width = Unit.Parse(Convert.ToString(macCoSign.Width.Value + 20));
            return;
        }

        if (!string.IsNullOrEmpty(DialogBtnText))
        {
            divBtn.Visible = true;
            ColSize = 10;
        }

        var srv = new SelectCoSignService(_dbSrv);
        macCoSign.DataSource = srv.GetCoSigns(LoginUser.CoCode);
        macCoSign.OnClientValueChanged = string.Format("{0}_onChange", this.ClientID);

        chkIsCosignByAdd.XDataBind = chkIsCosignByAdd.GetBPMBindingString(XDataBindTableCosignByAdd);
        chkIsCosignByAdd.Text = PageLangs.Get("EForm_CoSign_Remark_1", "依會簽人員選擇順序進行簽核");

        if (DialogSource != null && DialogSource.Any())
        {
            lbSource.DataSource = DialogSource;
            lbSource.DataBind();

            var key = string.Format("{0}_coSignDialogData", this.ClientID);
            Page.ClientScript.RegisterClientScriptBlock(this.GetType(), key, string.Format("<script type=\"text/javascript\">var {0}=JSON.parse('{1}');</script>", key, JsonConvert.SerializeObject(DialogSource)));
        }

        lbSource.Attributes.Add("ondblclick", string.Format("{0}_addCoSign(this)", this.ClientID));
        lbSelected.Attributes.Add("ondblclick", string.Format("{0}_removeCoSign(this)", this.ClientID));

        if (!Page.ClientScript.IsClientScriptIncludeRegistered(this.Page.GetType(), "YZSoft_forms_CommonUILibrary_UcSelectCoSign_js"))
            Page.ClientScript.RegisterClientScriptInclude(this.Page.GetType(), "YZSoft_forms_CommonUILibrary_UcSelectCoSign_js", "../../scripts/eForm/CommonUILibrary/ucSelectCoSign.min.js?20240423002");

        _logSrv.Log(LogLevel.Information, string.Format("結束 Page_Load:{0} {1}", ControlName, tid));
    }
}

