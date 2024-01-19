using System;
using System.Data;
using System.Configuration;
using System.Collections;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;
using Newtonsoft.Json.Linq;
using BPM;
using BPM.Client;
using System.Linq;
using Topco.DAL;
using Topco.Utility.Services;
using System.Diagnostics;

public partial class Forms_Read : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!YZAuthHelper.IsAuthenticated)
        {
            FormsAuthentication.RedirectToLoginPage();
            return;
        }

        string js =
            "<script type=\"text/javascript\">" +
                "var params={0};" +
            "</script>";

        JObject rv = new JObject();
        foreach (string key in this.Request.QueryString.Keys)
            rv[key] = this.Request.QueryString[key];

        this._litJS.Text = String.Format(js, rv.ToString());

        #region 額外擴充
        var tamSrv = new Topco.Utility.Service.Authentication.TAMService(Context);
        new BPMService().SetLangPersistent(tamSrv.LoginUser.Language);//與EIP語系一致

        if (tamSrv.GetClientBroswer().ToUpper().Contains("IE"))
        {
            Response.Redirect("Unsupported.aspx");
        }

        HandlePermissionFromOtherProj(tamSrv);
        #endregion
    }
    /// <summary>
    /// 處理其他專案開啟BPM表單的權限
    /// </summary>
    void HandlePermissionFromOtherProj(Topco.Utility.Service.Authentication.TAMService tamSrv)
    {
        if (Context.Request.UrlReferrer == null) return;//不是藉由其他專案連結開啟

        var allowProj = new System.Collections.Generic.List<string> { "/BPM", "/EFORM", "/EFNET", "/WEBROOT", "/WEBERP2", "/TOPCOWEBCORE" };
        var fromUrl = Context.Request.UrlReferrer.AbsoluteUri.ToUpper();
        var tid = new YZRequest(Context).GetInt32("tid", -1);
        var logSrv = new LogService();

        if (!allowProj.Any(x => fromUrl.Contains(x)))
        {
            logSrv.Log(LogLevel.Information, string.Format("非限定專案嘗試開啟表單(tid:{0})，對象：{1}", tid, tamSrv.LoginUser.UserID));
            return;
        }

        var configSrv = new ConfigService();
        var bpmClientSrv = new BPMClientService();
        var bpmSrv = new BPMService();

        try
        {
            using (var conn = bpmClientSrv.GetConnection(configSrv.GetSetting("BPMServerName"), configSrv.GetSetting("BPMServerUID"), configSrv.GetSetting("BPMServerPWD"), configSrv.GetSetting("BPMServerPort")))
            {
                bpmSrv.TaskPublic(conn, tid, tamSrv.LoginUser.UserID);
            }
        }
        catch (Exception ex)
        {
            logSrv.Log(LogLevel.Information, ex, string.Format("開放表單(tid:{0})權限失敗，對象：{1}", tid, tamSrv.LoginUser.UserID));
        }
    }
}
