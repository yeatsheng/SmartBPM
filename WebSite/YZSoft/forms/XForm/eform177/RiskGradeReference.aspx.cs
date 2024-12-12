using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using Topco.DAL;
using Topco.DAL.Services.DB;
using Topco.DAL.Services.Encrypt;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Service.WAM;
using Topco.Utility.Services;
using Topco.Utility.Services.Batch;
using Topco.Utility.Services.Common;

public partial class YZSoft_forms_XForm_eform177_RiskGradeReference : System.Web.UI.Page
{
    public readonly ITAMService _tamSrv;
    public readonly IDbService _dbSrv;
    public readonly ICommonService _commSrv;
    public readonly ILogService _logSrv;
    public readonly IBPMClientService _bpmClientSrv;
    private readonly IConfigService _configSrv;

    private UserInfoModel _loginUserVM;
    private Dictionary<string, string> _pageLangs;
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    public YZSoft_forms_XForm_eform177_RiskGradeReference()
    {

        _tamSrv = new TAMService(Context);
        _dbSrv = new DbService();
        _logSrv = new LogService();
        _commSrv = new CommonService();
        _bpmClientSrv = new BPMClientService();
        _configSrv = new ConfigService();
        SetPageLangs();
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
    /// <summary>
    /// 登入人員資訊
    /// </summary>
    public UserInfoModel LoginUser
    {
        get
        {
            if (_loginUserVM == null) SetLoginUser();

            if (_loginUserVM == null)
            {
                _logSrv.Log(LogLevel.Information, string.Format("RiskGradeReference:LoginUser is null：CoCode={0},empno={1}", _tamSrv.LoginUser.CoCode, _tamSrv.LoginUser.UserID));
                throw new Exception(string.Format("RiskGradeReference:查無您({0})在該公司({1})的人事資料", _tamSrv.LoginUser.UserID, _tamSrv.LoginUser.CoCode));
            }

            return _loginUserVM;
        }
        set { _loginUserVM = value; }
    }
    /// <summary>
    /// 設定多語化處理
    /// </summary>
    private void SetPageLangs()
    {
        if (LoginUser == null) return;
        var query = new LangQueryModel
        {
            ProjName = "BPM",
            PageName = PageName,
            Lang = LoginUser.Language,
        };
        var cacheKey = string.Format("{0}-{1}-{2}", query.ProjName, query.PageName, query.Lang);
        var cache = HttpRuntime.Cache;
        using (var cn = _bpmClientSrv.GetConnection(_configSrv.GetSetting("BPMServerName"), _configSrv.GetSetting("BPMServerUID"), _configSrv.GetSetting("BPMServerPWD"), _configSrv.GetSetting("BPMServerPort")))
        {
            if (cache.Get(cacheKey) == null)
                cache.Insert(cacheKey, _commSrv.GetLangText(query, cn), null, System.DateTime.Now.AddMinutes(30), System.Web.Caching.Cache.NoSlidingExpiration);
        }

        PageLangs = cache.Get(cacheKey) as Dictionary<string, string>;

        if (PageLangs == null) PageLangs = new Dictionary<string, string>();
    }
    private void SetLoginUser()
    {
        var cocode = _tamSrv.LoginUser.CoCode;
        var userid = _tamSrv.LoginUser.UserID;
        var lang = _tamSrv.LoginUser.Language;

        var cache = HttpRuntime.Cache;
        var cacheKey = string.Format("{0}-{1}", cocode, userid);
        if (cache.Get(cacheKey) == null)
        {
            using (var cn = _bpmClientSrv.GetConnection(_configSrv.GetSetting("BPMServerName"), _configSrv.GetSetting("BPMServerUID"), _configSrv.GetSetting("BPMServerPWD"), _configSrv.GetSetting("BPMServerPort")))
            using (var ee = _dbSrv.CreateExecutionEngine(cn, ConnStringEnum.JPSConnString))
            {
                var cacheData = _tamSrv.GetUserProfile(ee, cocode, userid);
                if (cacheData != null)
                    cache.Insert(cacheKey, cacheData, null, DateTime.Now.AddMinutes(30), System.Web.Caching.Cache.NoSlidingExpiration);
            }
        }

        _loginUserVM = cache.Get(cacheKey) as UserInfoModel ?? new UserInfoModel();
        if (string.IsNullOrEmpty(_loginUserVM.CoCode)) _loginUserVM.CoCode = cocode;
        _loginUserVM.Language = lang;
    }



}