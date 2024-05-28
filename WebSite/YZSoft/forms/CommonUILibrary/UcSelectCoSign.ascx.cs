using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using Topco.Utility.Services;

public partial class YZSoft_forms_CommonUILibrary_UcSelectCoSign : BaseUserControl
{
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
    protected void Page_Load(object sender, EventArgs e)
    {
        _logSrv.Log(LogLevel.Information, string.Format("開始 Page_Load:{0} {1}", ControlName, tid));
        if (!Page.ClientScript.IsClientScriptIncludeRegistered(this.Page.GetType(), "SelectCoSign")) // 嵌入js
        {

            Page.ClientScript.RegisterClientScriptInclude(this.Page.GetType(), "SelectCoSign", "../../scripts/eForm/CommonUILibrary/SelectCoSign.min.js?20240115001");
        }

        TitleName = TitleName ?? PageLangs.Get("EForm_CoSign", "會簽人員");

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
        macCoSign.OnClientValueChanged = "onChange";

        chkIsCosignByAdd.XDataBind = chkIsCosignByAdd.GetBPMBindingString("APP_EFORM_COMMON");
        chkIsCosignByAdd.Text = PageLangs.Get("EForm_CoSign_Remark_1", "依會簽人員選擇順序進行簽核");

        if (DialogSource != null && DialogSource.Any())
        {
            lbSource.DataSource = DialogSource;
            lbSource.DataBind();

            Page.ClientScript.RegisterClientScriptBlock(this.GetType(), "coSignDialogJson", string.Format("<script type=\"text/javascript\">var coSignDialogData=JSON.parse('{0}');</script>", JsonConvert.SerializeObject(DialogSource)));
        }
        _logSrv.Log(LogLevel.Information, string.Format("結束 Page_Load:{0} {1}", ControlName, tid));
    }
}

