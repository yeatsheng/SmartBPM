using System;
using System.Web.UI;
using System.Web.UI.WebControls;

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
    public bool ReadOnly { get; set; }
    public string TitleName { get; set; }
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.ClientScript.IsClientScriptIncludeRegistered(this.Page.GetType(), "SelectCoSign")) // 嵌入js
        {
            Page.ClientScript.RegisterClientScriptInclude(this.Page.GetType(), "SelectCoSign", "../../scripts/eForm/CommonUILibrary/SelectCoSign.min.js?20230321001");
        }

        TitleName = TitleName ?? PageLangs.Get("EForm_CoSign", "會簽人員");

        if (ReadOnly)
        {
            macCoSign.ReadOnly = ReadOnly;
            pHint.Visible = false;
            macCoSign.Visible = false;
            macCoSign.Width = Unit.Parse(Convert.ToString(macCoSign.Width.Value + 20));
            return;
        }

        var srv = new SelectCoSignService(_dbSrv);
        macCoSign.DataSource = srv.GetCoSigns(LoginUser.CoCode);
        macCoSign.OnClientValueChanged = "onChange";

        chkIsCosignByAdd.XDataBind = chkIsCosignByAdd.GetBPMBindingString("APP_EFORM_COMMON");
        chkIsCosignByAdd.Text = PageLangs.Get("EForm_CoSign_Remark_1", "依會簽人員選擇順序進行簽核");
    }
}