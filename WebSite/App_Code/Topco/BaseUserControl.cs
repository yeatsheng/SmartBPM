using System.Collections.Generic;
using System.Web;
using System.Linq;
using Topco.DAL;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;
using Topco.Utility.Services.Common;
using Org.BouncyCastle.Asn1.Ocsp;
using System.Windows.Forms;
using System.Collections;

/// <summary>
/// BaseUserControl 的摘要描述
/// </summary>
public class BaseUserControl : System.Web.UI.UserControl
{
    public readonly ITAMService _tamSrv;
    public readonly ICommonService _commSrv;
    public readonly IDbService _dbSrv;
    public readonly IConfigService _config;
    public readonly ILogService _logSrv;
    public readonly SettingService _settingSrv;
    public readonly BPMService _bpmSrv;
    private Dictionary<string, string> _pageLangs;
    private UserInfoModel _loginUserVM;
    /// <summary>
    /// 流程編號
    /// </summary>
    public int tid { get; set; }
    public int pid { get; set; }
    public string CoCode { get; set; }

    public string ControlName
    {
        get
        {
            var fullName = this.GetType().Name;
            var splitNames = fullName.Split('_');
            var matchTypes = new List<string> { "eform", "erp" };

            foreach (var type in matchTypes)
            {
                if (splitNames.Any(x => x.StartsWith(type))) return splitNames.FirstOrDefault(x => x.StartsWith(type));
            }

            return splitNames[splitNames.Length - 2];
        }
    }
    /// <summary>
    /// 套用這個控件的表單編號
    /// </summary>
    public string FormId
    {
        get
        {
            try
            {
                return this.Parent.Parent.TemplateSourceDirectory.Substring(this.Parent.Parent.TemplateSourceDirectory.Length - 3);
            }
            catch
            {
                return string.Empty;
            }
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
    /// <summary>
    /// 流程名稱
    /// </summary>
    public string ProcessName { get; set; }
    /// <summary>
    /// 表單共用設定檔
    /// </summary>
    public FormSettingModel FormSetting { get; set; }

    public BaseUserControl(HttpContext context = null)
    {
        _tamSrv = new TAMService(context ?? Context);
        _dbSrv = new DbService();
        _commSrv = new CommonService();
        _config = new ConfigService();
        _logSrv = new LogService();
        _settingSrv = new SettingService(context ?? Context);
        _bpmSrv = new BPMService(_dbSrv);

        var request = new YZRequest(Context);
        tid = request.GetInt32("tid", -1);
        pid = request.GetInt32("pid", -1);
        CoCode = request.GetString("cocode", string.Empty);
        ProcessName = _bpmSrv.GetProcessName(tid);

        _logSrv.Log(LogLevel.Information, string.Format("開始 BaseUserControl:{0} {1}", ControlName, tid));

        if (string.IsNullOrEmpty(ProcessName)) ProcessName = request.GetString("pn", string.Empty);

        FormSetting = _settingSrv.GetFormSetting(ProcessName);

        _logSrv.Log(LogLevel.Information, string.Format("結束 BaseUserControl:{0} {1}", ControlName, tid));
    }

    private void SetLoginUser()
    {
        var cocode = _tamSrv.LoginUser.CoCode;
        var userid = _tamSrv.LoginUser.UserID;
        var lang = _tamSrv.LoginUser.Language;

        if (!string.IsNullOrEmpty(CoCode) && CoCode != cocode) cocode = CoCode;

        var cache = HttpRuntime.Cache;
        var cacheKey = string.Format("{0}-{1}", cocode, userid);

        if (cache.Get(cacheKey) == null)
        {
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
            {
                var cacheData = _tamSrv.GetUserProfile(ee, cocode, userid);
                if (cacheData != null)
                    cache.Insert(cacheKey, cacheData, null, System.DateTime.Now.AddMinutes(30), System.Web.Caching.Cache.NoSlidingExpiration);
            }
        }

        _loginUserVM = cache.Get(cacheKey) as UserInfoModel ?? new UserInfoModel();
        if(string.IsNullOrEmpty(_loginUserVM.CoCode)) _loginUserVM.CoCode = cocode;
        _loginUserVM.Language = lang;
    }

    private void SetPageLangs()
    {
        if (LoginUser.Language == "zh_TW") return;//繁體語系吃預設文字

        var cache = HttpRuntime.Cache;
        var query = new LangQueryModel
        {
            ProjName = "BPM",
            PageName = ControlName,
            Lang = LoginUser.Language,
        };
        var cacheKey = string.Format("{0}-{1}-{2}", query.ProjName, query.PageName, query.Lang);

        if (cache.Get(cacheKey) == null)
            cache.Insert(cacheKey, _commSrv.GetLangText(LoginUser.UserID, LoginUser.UserPwd, query), null, System.DateTime.Now.AddMinutes(30), System.Web.Caching.Cache.NoSlidingExpiration);
        PageLangs = cache.Get(cacheKey) as Dictionary<string, string>;

        if (PageLangs == null) PageLangs = new Dictionary<string, string>();
    }
}