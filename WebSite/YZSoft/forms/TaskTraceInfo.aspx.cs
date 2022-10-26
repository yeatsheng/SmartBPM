using System;
using System.Web.Security;
using Newtonsoft.Json.Linq;

public partial class YZSoft_forms_TaskTraceInfo : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!YZAuthHelper.IsAuthenticated)
        {
            FormsAuthentication.RedirectToLoginPage();
            return;
        }

        #region 與EIP語系一致
        var tamSrv = new Topco.Utility.Service.Authentication.TAMService(Context);
        new BPMService().SetLangPersistent(tamSrv.LoginUser.Language);
        #endregion

        string js =
            "<script type=\"text/javascript\">" +
                "var params={0};" +
            "</script>";

        JObject rv = new JObject();
        foreach (string key in this.Request.QueryString.Keys)
            rv[key] = this.Request.QueryString[key];

        this._litJS.Text = String.Format(js, rv.ToString());
    }
}