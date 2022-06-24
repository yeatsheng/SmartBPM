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
    public readonly IBPMClientService _bpmSrv;
    public readonly IEncryptService _encrySrv;
    public readonly IWAMService _wamSrv;
    private Dictionary<string, string> _pageLangs;
    private UserInfoModel _loginUserVM;
    private bool _permission = true;
    private string _permissionMsg = "您沒有該表單的使用權限";
    private bool _isShowCostInfo = true;
    private string _jsonDraftFormData = string.Empty;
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
            return string.Format("執行時間：{0} sec", execTime);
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
        get { return _permissionMsg; }
        set { _permissionMsg = value; }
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
    /// 取得Json格式的暫存資料
    /// </summary>
    public string JsonDraftFormData
    {
        get
        {
            if (!string.IsNullOrEmpty(_jsonDraftFormData)) return _jsonDraftFormData;

            var yz = new YZRequest(Context);
            var did = yz.GetString("did");

            if (string.IsNullOrEmpty(did)) return string.Empty;

            var xmlDraftFormData = string.Empty;
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMDBConnString))
            {
                var sql = "select FormData from BPMInstDrafts where DraftID = @did";
                var sqlParams = new { did = did };

                xmlDraftFormData = ee.ExecuteScalar<string>(sql, sqlParams);
            }

            if (string.IsNullOrEmpty(xmlDraftFormData)) return string.Empty;

            var doc = new System.Xml.XmlDocument();
            doc.LoadXml(xmlDraftFormData);
            _jsonDraftFormData = JsonConvert.SerializeXmlNode(doc);
            
            return _jsonDraftFormData;
        }
    }
    public BaseForm()
    {
        _tamSrv = new TAMService(Context);
        _dbSrv = new DbService();
        _logSrv = new LogService();
        _commSrv = new CommonService();
        _bpmSrv = new BPMClientService();
        _encrySrv = new EncryptService();
        _wamSrv = new WAMService(Context);

        SetPageLangs();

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
    }

    public T GetDraftFormData<T>()
    {
        var json = JsonDraftFormData;

        if (string.IsNullOrEmpty(json)) return default(T);

        json = json.Replace("{\"FormData\":", "").Replace("}}}", "}}");//去掉最外層節點
        return JsonConvert.DeserializeObject<T>(json);
    }
}