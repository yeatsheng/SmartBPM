using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;
using Topco.Utility.Services.Common;

public partial class YZSoft_forms_Unsupported : System.Web.UI.Page
{
    public string PageName
    {
        get
        {
            return this.GetType().Name.Replace("yzsoft_forms_xform_", "").Split('_').FirstOrDefault();
        }
    }
    public string LogoURL { get; set; }
    public Dictionary<string, string> PageLangs { get; set; }
    public UserInfoModel LoginUser { get; set; }
    protected void Page_Load(object sender, EventArgs e)
    {
        PageLangs = new Dictionary<string, string>();
        LoginUser = new UserInfoModel();
        LogoURL = "images/eform/form_logo_A.gif";

        try
        {
            var tamSrv = new TAMService(Context);
            var commSrv = new CommonService();
            var dbSrv = new DbService();

            using (var ee = dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
            {
                tamSrv.IsAuthenticated(ee);
                LoginUser = tamSrv.LoginUser;

                LogoURL = string.Format("images/eform/form_logo_{0}.gif", LoginUser.CoCode);
            }

            if (LoginUser.Language == "zh_TW") return;//繁體語系吃預設文字

            var query = new LangQueryModel
            {
                ProjName = "BPM",
                PageName = PageName,
                Lang = LoginUser.Language,
            };

            PageLangs = commSrv.GetLangText(LoginUser.UserID, LoginUser.UserPwd, query);
        }
        catch (Exception ex)
        {

        }
    }
}