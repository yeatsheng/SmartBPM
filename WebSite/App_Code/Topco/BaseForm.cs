using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;
using Topco.Utility.Services.Common;

/// <summary>
/// BaseForm 的摘要描述
/// </summary>
public class BaseForm : System.Web.UI.Page
{
    public readonly ITAMService _tamSrv;
    public readonly ICommonService _commSrv;
    public readonly IDbService _dbSrv;
    public readonly ILogService _logSrv;
    private Dictionary<string, string> _pageLangs;
    private UserInfoModel _loginUserVM;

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
    public string PageName
    {
        get
        {
            return this.GetType().Name.Replace("yzsoft_forms_xform_", "").Split('_').FirstOrDefault();
        }
    }
    public BaseForm()
    {
        _tamSrv = new TAMService(Context);
        _dbSrv = new DbService();
        _logSrv = new LogService();
        _commSrv = new CommonService();

        PageLangs = _commSrv.GetLangText(LoginUser.UserID, LoginUser.UserPwd, new LangQueryModel
        {
            ProjName = "BPM",
            PageName = PageName,
            Lang = LoginUser.Language,
        });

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
        //TODO 透過API抓語系資料
        _pageLangs = new Dictionary<string, string>();
    }
}