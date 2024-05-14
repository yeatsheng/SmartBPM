using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Linq;
using Topco.Utility.Services;

public partial class YZSoft_forms_CommonUILibrary_UceFormApply : BaseUserControl
{
    private bool _hasApprove = true;
    private bool _hasPrint = true;
    private bool _isManualPrint = false;
    private bool _isShowGroupManConfirm = true;
    private bool _isGoToInBoxAfterSave = true;
    /// <summary>
    /// 是否顯示上呈按鈕
    /// </summary>
    public bool HasReportTo { get; set; }
    /// <summary>
    /// 是否顯示瞭解按鈕
    /// </summary>
    public bool HasUnderstand { get; set; }
    /// <summary>
    /// 是否顯示列印按鈕
    /// </summary>
    public bool HasPrint
    {
        get { return _hasPrint; }
        set { _hasPrint = value; }
    }
    /// <summary>
    /// 隱藏/顯是控件
    /// </summary>
    public override bool Visible
    {
        get
        {
            return base.Visible;
        }
        set
        {
            base.Visible = value;
        }
    }
    /// <summary>
    /// 是否顯示送件按鈕
    /// </summary>
    public bool HasApprove
    {
        get { return _hasApprove; }
        set { _hasApprove = value; _isManualPrint = true; }
    }
    /// <summary>
    /// 是否顯示暫存按鈕
    /// </summary>
    public bool HasSave { get; set; }
    /// <summary>
    /// 是否顯示歸檔通知選項
    /// </summary>
    public bool HasRemind
    {
        get { return divRemind.Visible; }
        set { divRemind.Visible = value; }
    }
    /// <summary>
    /// 有上呈按鈕時，點擊非上呈按鈕時是否出現跳過集董提示訊息
    /// </summary>
    public bool IsShowGroupManConfirm
    {
        get { return _isShowGroupManConfirm; }
        set { _isShowGroupManConfirm = value; }
    }
    /// <summary>
    /// 暫存後是否轉向回收件匣
    /// </summary>
    public bool IsGoToInBoxAfterSave
    {
        get { return _isGoToInBoxAfterSave; }
        set { _isGoToInBoxAfterSave = value; }
    }
    /// <summary>
    /// 是否驗證必填意見
    /// </summary>
    public bool IsValidateRecedeBackReason { get; set; }
    protected void Page_Load(object sender, EventArgs e)
    {
        _logSrv.Log(LogLevel.Information, string.Format("開始 Page_Load:{0} {1}", ControlName, tid));
        var imgSuffix = string.Empty;
        switch (LoginUser.Language)
        {
            case "zh_CN":
                imgSuffix = "_CH";
                break;
            case "en_US":
                imgSuffix = "_US";
                break;
        }

        btnPrint.Attributes["title"] = PageLangs.Get("Print", "列印");

        if (HasReportTo) Custom_ReportTo_XButton.RemoveAttrValue("d-none");
        if (HasUnderstand) Custom_Understand_XButton.RemoveAttrValue("d-none");
        if (!HasApprove) Custom_Agree_XButton.Style.Add("display", "none");
        if (HasSave) Custom_PostSaveDraft_XButton.RemoveAttrValue("d-none");

        SetBtnPrint();

        if (!Page.ClientScript.IsClientScriptIncludeRegistered(this.Page.GetType(), "YZSoft_forms_CommonUILibrary_UceFormApply_js_init"))
        {
            var js = new StringBuilder();
            js.Append("<script type=\"text/javascript\">");
            js.Append("TOPCO.FnsReady.push(function () {");
            js.AppendFormat("UceFormApply_validateInputSizeText = '{0}';", PageLangs.Get("validateInputSizeText", "以下資料長度超出限制，請調整輸入內容"));
            js.AppendFormat("UceFormApply_hintInputSizeText = '{0}';", PageLangs.Get("hintInputSizeText", "上限字數"));
            js.AppendFormat("UceFormApply_hintUploadingText = '{0}';", PageLangs.Get("hintUploadingText", "檔案上傳中，請稍後"));
            js.AppendFormat("UceFormApply_isGoToInBoxAfterSave = '{0}'.toLowerCase() == true.toLocaleString();", IsGoToInBoxAfterSave);
            js.AppendFormat("UceFormApply_EForm_FormApprove_Msg_1 = '{0}';", PageLangs.Get("EForm_FormApprove_Msg_1", "注意:您確定要退件嗎?"));
            js.AppendFormat("UceFormApply_ConfirmDeleteForm = '{0}';", PageLangs.Get("Confirm DeleteForm", "確認刪除表單?"));
            js.AppendFormat("UceFormApply_EForm_FormApprove_Msg_3 = '{0}';", PageLangs.Get("EForm_FormApprove_Msg_3", "將略過集董轉至下關，是否繼續？"));
            js.AppendFormat("UceFormApply_isShowChairmanFonfirm = '{0}'.toLowerCase() == true.toLocaleString();", IsShowGroupManConfirm);
            js.AppendFormat("UceFormApply_EForm_FormApprove_Msg_4 = '{0}';", PageLangs.Get("EForm_FormApprove_Msg_4", "退件必須寫意見才可退件!"));
            js.AppendFormat("UceFormApply_IsValidateRecedeBackReason = '{0}'.toLowerCase() == true.toLocaleString();", IsValidateRecedeBackReason);
            js.Append("});");
            js.Append("</script>");
            Page.ClientScript.RegisterClientScriptBlock(this.GetType(), "YZSoft_forms_CommonUILibrary_UceFormApply_js_init", js.ToString());
        }

        if (!Page.ClientScript.IsClientScriptIncludeRegistered(this.Page.GetType(), "YZSoft_forms_CommonUILibrary_UceFormApply_js"))
            Page.ClientScript.RegisterClientScriptInclude(this.Page.GetType(), "YZSoft_forms_CommonUILibrary_UceFormApply_js", "../../scripts/eForm/CommonUILibrary/uceFormApply.min.js?2024008002");

        _logSrv.Log(LogLevel.Information, string.Format("結束 Page_Load:{0} {1}", ControlName, tid));
    }

    private void SetBtnPrint()
    {
        if (_isManualPrint == true)
        {
            if (HasPrint) btnPrint.Attributes["class"] = btnPrint.Attributes["class"].Replace("d-none", "");
            return;
        }

        if (tid > 0)
        {
            btnPrint.Attributes["class"] = btnPrint.Attributes["class"].Replace("d-none", "");
            return;
        }
    }
}