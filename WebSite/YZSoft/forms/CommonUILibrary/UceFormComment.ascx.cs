using System;
using System.Text;

public partial class YZSoft_forms_CommonUILibrary_UceFormComment : BaseUserControl
{
    protected void Page_Load(object sender, EventArgs e)
    {
        divComment.Visible = pid > 0;

        var js = new StringBuilder();
        js.Append("<script type=\"text/javascript\">");
        js.Append("TOPCO.FnsReady.push(function () {");
        js.AppendFormat("$UceFormComment_txtComment = $('#{0}');", txtComment.ClientID);
        js.Append("});");
        js.Append("</script>");
        if (!Page.ClientScript.IsClientScriptIncludeRegistered(this.Page.GetType(), "YZSoft_forms_CommonUILibrary_UceFormComment_js_init"))
            Page.ClientScript.RegisterClientScriptBlock(this.GetType(), "YZSoft_forms_CommonUILibrary_UceFormComment_js_init", js.ToString());

        if (!Page.ClientScript.IsClientScriptIncludeRegistered(this.Page.GetType(), "YZSoft_forms_CommonUILibrary_UceFormComment_js"))
            Page.ClientScript.RegisterClientScriptInclude(this.Page.GetType(), "YZSoft_forms_CommonUILibrary_UceFormComment_js", "../../scripts/eForm/CommonUILibrary/uceFormComment.min.js?2024008001");
    }
}