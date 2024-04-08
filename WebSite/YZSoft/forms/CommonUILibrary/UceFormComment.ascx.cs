using System;

public partial class YZSoft_forms_CommonUILibrary_UceFormComment : BaseUserControl
{
    protected void Page_Load(object sender, EventArgs e)
    {
        divComment.Visible = pid > 0;

        if (!Page.ClientScript.IsClientScriptIncludeRegistered(this.Page.GetType(), "YZSoft_forms_CommonUILibrary_UceFormComment_js_init"))
            Page.ClientScript.RegisterClientScriptBlock(this.GetType(), "YZSoft_forms_CommonUILibrary_UceFormComment_js_init", string.Format("<script type=\"text/javascript\">$UceFormComment_txtComment = $('#{0}');</script>", txtComment.ClientID));

        if (!Page.ClientScript.IsClientScriptIncludeRegistered(this.Page.GetType(), "YZSoft_forms_CommonUILibrary_UceFormComment_js"))
            Page.ClientScript.RegisterClientScriptInclude(this.Page.GetType(), "YZSoft_forms_CommonUILibrary_UceFormComment_js", "../../scripts/eForm/CommonUILibrary/uceFormComment.min.js?2024008001");
    }
}