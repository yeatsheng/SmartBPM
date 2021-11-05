using System;
using System.Data;
using System.Configuration;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;
using System.Web.Configuration;
//請將程式佈署於
//請於 web.config 設定 ssourl
namespace sso
{
    public partial class YzSoftLoginSso : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            string sessionId = "";
            sessionId = Request.Form["uid"];

            if (sessionId.Equals("") )
            {
            Response.Write("無有效uid!!");
            Response.End();
            }

        //中市警SSO 缺少安全驗證機制
        //取得URL Parameter的Id 判斷該sessionId是否合法(sessionId有時間限制)，如是合法則會返回登錄者帳號
            
        //    ILdapService service = new ILdapService();

        //    service.Url = "http://127.0.0.1/ldapService.do";
        //    string account = service.verifySessionId(sessionId);
        
            if (!account.Equals("")) //驗證成功
            {
                //Response.Write(account);
                //成功後寫入cookie
                HttpCookie cookie = new HttpCookie("ys-dLogin.UserId", account);
                cookie.HttpOnly = true;
                Response.SetCookie(cookie);

                //YZAuthHelper.SetAuthCookie(account);
                //YZAuthHelper.ClearLogoutFlag();
                //導入首頁
                if (!String.IsNullOrEmpty(Request.QueryString["ReturnURL"]))
                   returnUrl = this.ResolveClientUrl(Request.QueryString["ReturnURL"]);
                else
                   returnUrl = this.ResolveClientUrl("~/");
            }
            else
            {
                Response.Write("驗証失敗");
            }
        }
    }
}