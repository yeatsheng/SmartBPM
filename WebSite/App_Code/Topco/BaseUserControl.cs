using System.Collections.Generic;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;
using Topco.Utility.Services.Common;

/// <summary>
/// BaseUserControl 的摘要描述
/// </summary>
public class BaseUserControl : System.Web.UI.UserControl
{
    public readonly ITAMService _tamSrv;
    public readonly ICommonService _commSrv;
    public readonly IDbService _dbSrv;
    private Dictionary<string, string> _pageLangs;
    private UserInfoModel _loginUserVM;

    public string ControlName
    {
        get
        {
            var fullName = this.GetType().Name;
            var splitNames = fullName.Split('_');

            return splitNames[splitNames.Length - 2];
        }
    }

    public UserInfoModel LoginUser
    {
        get
        {
            if (_loginUserVM == null) SetLoginUser();

            return _loginUserVM;
        }
        set { _loginUserVM = value; }
    }
    public Dictionary<string, string> PageLangs
    {
        get
        {
            if (_pageLangs == null) SetPageLangs();

            return _pageLangs;
        }
        set { _pageLangs = value; }
    }

    public BaseUserControl(HttpContext context = null)
    {
        _tamSrv = new TAMService(context ?? Context);
        _dbSrv = new DbService();
        _commSrv = new CommonService();
    }

    private void SetLoginUser()
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            _tamSrv.IsAuthenticated(ee);

            _loginUserVM = _tamSrv.LoginUser;
        }
    }

    private void SetPageLangs()
    {
        var uid = LoginUser.UserID;
        _pageLangs = _commSrv.GetLangText(LoginUser.UserID, LoginUser.UserPwd, new LangQueryModel
        {
            ProjName = "BPM",
            PageName = ControlName,
            Lang = LoginUser.Language,
        });
    }
}