using System;
using System.Collections.Generic;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Topco.DAL.Services.DB;
using Topco.Utility.Services;
using Topco.WebUserControls.AutoComplete;

public partial class YZSoft_forms_CommonUILibrary_ucUsereFormHistory : BaseUserControl
{
    private const string BindTable = "APP_EFORM_COMMON";
    private readonly SharedService _shareSrv;

    public string EasyFlowURL
    {
        get
        {
            return _config.GetSetting("EasyFlowURL");
        }
    }

    public string EasyFlowId
    {
        get
        {
            return new SharedService().GetEasyFlowSuperHashId(LoginUser.UserID);
        }
    }
    /// <summary>
    /// 選項切換綁定JS事件
    /// </summary>

    public string OnClientSelectedValueChanged { get; set; }
    /// <summary>
    /// 是否顯示附加表單的附件連結
    /// </summary>
    public bool IsShowOptionFiles { get; set; }
    /// <summary>
    /// 是否夾帶附加表單的附件做為表單附件
    /// </summary>
    public bool IsAttachOptionFiles { get; set; }
    /// <summary>
    /// 附加表單的附件顯示後的JS事件呼叫的function
    /// </summary>
    public string AfterShowUpFiles { get; set; }

    public YZSoft_forms_CommonUILibrary_ucUsereFormHistory()
    {
        _shareSrv = new SharedService();
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        _logSrv.Log(LogLevel.Information, string.Format("開始 Page_Load:{0} {1}", ControlName, tid));
        InitControl();
        RegisterClientScript();
        _logSrv.Log(LogLevel.Information, string.Format("結束 Page_Load:{0} {1}", ControlName, tid));
    }

    private void InitControl()
    {
        hidAttachFormUrl.XDataBind = hidAttachFormUrl.GetBPMBindingString(BindTable);
        atcAttachForm.XDataBindText = atcAttachForm.GetBPMBindingString(BindTable, colName: "AttachFormName");
        atcAttachForm.XDataBindValue = atcAttachForm.GetBPMBindingString(BindTable, colName: "AttachForm");
        atcAttachForm.Columns.Add(new AutoCompleteColumn { BaseFieldName = "FormInstID", Title = PageLangs.Get("DocNo", "單號"), Width = 150 });
        atcAttachForm.Columns.Add(new AutoCompleteColumn { BaseFieldName = "Folio", Title = PageLangs.Get("EForm_FormHistory_eFormInfo", "表單資訊"), Width = 250 });
        atcAttachForm.BackColor = Color.White;

        if (ReadOnly)
        {
            if (Colorable) atcAttachForm.BackColor = Color.WhiteSmoke;
            atcAttachForm.Visible = false;

            linkAttach.Visible = true;
            linkAttach.HiddenExpress = string.Format("javascript('setAttachLink',{0})", hidAttachFormUrl.XDataBind);
            return;
        }

        if (Colorable) atcAttachForm.BackColor = Color.LightGoldenrodYellow;
        atcAttachForm.Enabled = true;
        atcAttachForm.DataSource = _shareSrv.GetFormHistoryList(LoginUser.CoCode, LoginUser.UserID, AssignForms);
    }

    public bool Colorable { get; set; }

    public bool ReadOnly { get; set; }
    /// <summary>
    /// 指定單別
    /// </summary>
    public IEnumerable<string> AssignForms { get; set; }
    private void RegisterClientScript()
    {
        var js = string.Empty;
        js += "<script type=\"text/javascript\">";
        js += "TOPCO.FnsReady.push(function () {";
        js += string.Format("isShowOptionFiles = '{0}'.toLowerCase() == 'true';", IsShowOptionFiles);
        js += string.Format("isAttachOptionFiles = '{0}'.toLowerCase() == 'true';", IsAttachOptionFiles);
        js += "ucUsereFormHistory = {};";
        js += string.Format("ucUsereFormHistory.$ucUsereFormHistory = $('#{0} input');", hidAttachFormUrl.ClientID);
        js += string.Format("ucUsereFormHistory.OnClientSelectedValueChanged = '{0}';", OnClientSelectedValueChanged);
        js += string.Format("ucUsereFormHistory.EasyFlowURL = '{0}';", EasyFlowURL);
        js += string.Format("ucUsereFormHistory.UserID = '{0}';", LoginUser.UserID);
        js += string.Format("ucUsereFormHistory.EasyFlowId = '{0}';", EasyFlowId);
        js += string.Format("ucUsereFormHistory.AfterShowUpFiles = '{0}';", AfterShowUpFiles);
        js += "});";
        js += "</script>";

        if (!Page.ClientScript.IsClientScriptIncludeRegistered(this.Page.GetType(), "YZSoft_forms_CommonUILibrary_UcUsereFormHistory_js_init"))
            Page.ClientScript.RegisterClientScriptBlock(this.GetType(), "YZSoft_forms_CommonUILibrary_UcUsereFormHistory_js_init", js.ToString());

        if (!Page.ClientScript.IsClientScriptIncludeRegistered(this.Page.GetType(), "YZSoft_forms_CommonUILibrary_UcUsereFormHistory_js"))
            Page.ClientScript.RegisterClientScriptInclude(this.Page.GetType(), "YZSoft_forms_CommonUILibrary_UcUsereFormHistory_js", "../../scripts/eForm/CommonUILibrary/ucUsereFormHistory.min.js?20240430001");
    }
}

class AttachInfo
{
    public string AttachFormName { get; set; }
    public int TaskID { get; set; }
    public int StepID { get; set; }
    public string Cocode { get; set; }
    public string FormInstID { get; set; }
    public string ItemClient { get; set; }
}