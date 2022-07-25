using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.DAL.Services.Encrypt;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Service.WAM;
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
    public readonly IBPMClientService _bpmClientSrv;
    public readonly IEncryptService _encrySrv;
    public readonly IWAMService _wamSrv;
    public readonly BPMService _bpmSrv;

    private Dictionary<string, string> _pageLangs;
    private Dictionary<string, string> _commonLangs;
    private UserInfoModel _loginUserVM;
    private bool _permission = true;
    private bool _isShowCostInfo = true;
    /// <summary>
    /// 開始執行時間
    /// </summary>
    private DateTime BeginTime { get; set; }
    /// <summary>
    /// 取得花費時間的資訊
    /// </summary>
    public string CostInfo
    {
        get
        {
            var execTime = string.Format("{0:0.00}", (DateTime.Now.Ticks - BeginTime.Ticks) / 10000000.0);
            return string.Format("{0}：{1} sec", ExecTimeMsg, execTime);
        }
    }
    /// <summary>
    /// 是否在表單上顯示運行時間
    /// </summary>
    public bool IsShowCostInfo
    {
        get { return _isShowCostInfo; }
        set { _isShowCostInfo = value; }
    }
    /// <summary>
    /// 是否有表單權限
    /// </summary>
    public bool HasPermission
    {
        get { return _permission; }
        set { _permission = value; }
    }
    /// <summary>
    /// 沒有表單權限時，彈跳的訊息內容
    /// </summary>
    public string PermissionMsg
    {
        get { return _commonLangs.Get("PermissionMsg", "您沒有該表單的使用權限"); }
    }
    /// <summary>
    /// 執行時間訊息
    /// </summary>
    public string ExecTimeMsg
    {
        get { return _commonLangs.Get("ExecTimeMsg", "執行時間"); }
    }
    /// <summary>
    /// 登入人員資訊
    /// </summary>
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
    /// <summary>
    /// 表單暫存編號
    /// </summary>
    public string did { get; set; }
    /// <summary>
    /// 表單節點編號
    /// </summary>
    public string pid { get; set; }
    /// <summary>
    /// 表單流程編號
    /// </summary>
    public string tid { get; set; }

    public BaseForm()
    {
        _tamSrv = new TAMService(Context);
        _dbSrv = new DbService();
        _logSrv = new LogService();
        _commSrv = new CommonService();
        _bpmClientSrv = new BPMClientService();
        _encrySrv = new EncryptService();
        _wamSrv = new WAMService(Context);
        _bpmSrv = new BPMService(_dbSrv);

        SetPageLangs();

        _commonLangs = _commSrv.GetLangText(LoginUser.UserID, LoginUser.UserPwd, new LangQueryModel
        {
            ProjName = "BPM",
            PageName = "*",
            Lang = LoginUser.Language,
        });
    }

    protected override void OnPreRenderComplete(EventArgs e)
    {
        if (!HasPermission)
        {
            ClientScript.RegisterStartupScript(this.GetType(), "validePermission",
                string.Format(@"
                <script>
                    handleNoPermisson('{0}');
                </script>
                ", PermissionMsg));
        }

        if (IsShowCostInfo)
        {
            ClientScript.RegisterStartupScript(this.GetType(), "showCostInfo",
               string.Format(@"
                <script>
                    $('div.bpm-form').before('<div class=""time""><div class=""time-box"" style=""text-align:left;"">{0}</div></div>');
                   </script>
                ", CostInfo));
        }

        var waData = new WAModel
        {
            Action = Request.AppRelativeCurrentExecutionFilePath.Replace("~/YZSoft/Forms/XForm/", ""),
            App = "BPM",
            ReqUrl = _tamSrv.GetReqURL(),
            Timeout = string.Format("{0:0.00}", (DateTime.Now.Ticks - BeginTime.Ticks) / 10000000.0)
        };

        _wamSrv.SaveWA(waData);
        _wamSrv.SaveWALog(waData);
    }

    protected override void OnPreInit(EventArgs e)
    {
        BeginTime = DateTime.Now;//開始處理時間紀錄

        var yz = new YZRequest(Context);

        did = yz.GetString("did", string.Empty);
        pid = yz.GetString("pid", string.Empty);
        tid = yz.GetString("tid", string.Empty);
    }

    private void SetLoginUser()
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            if (!_tamSrv.IsAuthenticated(ee)) return;

            var request = new YZRequest(Context);
            var reqCoCode = request.GetString("cocode", string.Empty);

            if (string.IsNullOrEmpty(reqCoCode) || reqCoCode == _tamSrv.LoginUser.CoCode)
            {
                _loginUserVM = _tamSrv.LoginUser;
                return;
            }

            _loginUserVM = _tamSrv.GetUserProfile(ee, reqCoCode, _tamSrv.LoginUser.UserID);
            return;
        }
    }

    private void SetPageLangs()
    {
        PageLangs = _commSrv.GetLangText(LoginUser.UserID, LoginUser.UserPwd, new LangQueryModel
        {
            ProjName = "BPM",
            PageName = PageName,
            Lang = LoginUser.Language,
        });

        //BPM語系同步設定
        var lcid = 1028;
        switch (LoginUser.Language)
        {
            case "zh_CN":
                lcid = 2052;
                break;
            case "en_US":
                lcid = 1033;
                break;
        }
        YZAuthHelper.SetLangPersistent(lcid);
    }
    /// <summary>
    /// 取得表單相關資料(Json)
    /// </summary>
    /// <typeparam name="T"></typeparam>
    /// <returns></returns>
    public string GetJsonFormData<T>()
    {
        if (!string.IsNullOrEmpty(did))
        {
            var xml = _bpmSrv.GetXMLDraftFormData(did);
            return _bpmSrv.ConvertXmlToJson<T>(xml);
        }

        return _bpmSrv.GetJsonFormData<T>(tid);
    }
    /// <summary>
    /// 取得表單相關資料(強型別)
    /// </summary>
    /// <typeparam name="T"></typeparam>
    /// <returns></returns>
    public T GetFormData<T>()
    {
        var json = GetJsonFormData<T>();
        return JsonConvert.DeserializeObject<T>(json);
    }
    /// <summary>
    /// 取得BPstation
    /// </summary>
    /// <returns></returns>
    public string GetBPstation()
    {
        var result = _bpmSrv.GetNodeName(tid, pid);

        if (string.IsNullOrEmpty(result) || !result.Contains("-")) return string.Empty;

        return result.Split('-').FirstOrDefault();
    }
}