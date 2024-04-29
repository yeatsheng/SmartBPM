using BPM;
using BPM.Client;
using iTextSharp.text.pdf.parser;
using Newtonsoft.Json;
using System;
using System.Collections;
using System.Collections.Generic;
using System.Linq;
using System.Runtime.Remoting.Contexts;
using System.Text;
using System.Web;
using System.Web.Caching;
using System.Web.UI;
using System.Web.UI.HtmlControls;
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
    public readonly SettingService _settingSrv;

    private Dictionary<string, string> _pageLangs;
    private Dictionary<string, string> _commonLangs;
    private UserInfoModel _loginUserVM;
    private bool _permission = true;
    private bool _isShowCostInfo = true;
    private string _permissionMsg;
    private string _erpCoCode;
    private string _erpDocType;
    private string _erpFormInstID;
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
        get { return _permissionMsg; }
        set { _permissionMsg = value; }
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

            if (_loginUserVM == null)
            {
                var request = new YZRequest(Context);
                _logSrv.Log(LogLevel.Information, string.Format("LoginUser is null：reqCoCode={0},empno={1}", request.GetString("cocode", string.Empty), _tamSrv.LoginUser.UserID));
                _logSrv.Log(LogLevel.Information, string.Format("LoginUser is null：CoCode={0},empno={1}", _tamSrv.LoginUser.CoCode, _tamSrv.LoginUser.UserID));
                throw new Exception(string.Format("查無您({0})在該公司({1})的人事資料", _tamSrv.LoginUser.UserID, request.GetString("cocode", _tamSrv.LoginUser.CoCode)));
            }

            return _loginUserVM;
        }
        set { _loginUserVM = value; }
    }
    /// <summary>
    /// 是否為合約類表單
    /// </summary>
    public bool IsContractForm { get; set; }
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
    public string FormID
    {
        get
        {
            var result = PageName;

            if (result.StartsWith("eform")) return result.Replace("eform", "");

            return PageName;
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

    public string erpCoCode
    {
        get
        {
            if (string.IsNullOrEmpty(_erpCoCode)) SetERPInfo();
            return _erpCoCode;
        }
        set
        {
            _erpCoCode = value;
        }
    }
    public string erpDocType
    {
        get
        {
            if (string.IsNullOrEmpty(_erpDocType)) SetERPInfo();
            return _erpDocType;
        }
        set
        {
            _erpDocType = value;
        }
    }
    public string erpFormInstID
    {
        get
        {
            if (string.IsNullOrEmpty(_erpFormInstID)) SetERPInfo();
            return _erpFormInstID;
        }
        set
        {
            _erpFormInstID = value;
        }
    }
    /// <summary>
    /// 表單共用設定檔
    /// </summary>
    public FormSettingModel FormSetting { get; set; }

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
        _commonLangs = new Dictionary<string, string>();
        _settingSrv = new SettingService(Context);

        SetPageLangs();

        PermissionMsg = _commonLangs.Get("PermissionMsg", "您沒有該表單的使用權限");

        var yzReq = new YZRequest(Context);
        var erpSn = yzReq.GetString("FormInstSN", string.Empty);

        if (!string.IsNullOrEmpty(erpSn) && erpSn.Count(x => x == '.') == 2)
        {
            var spiltSn = erpSn.Split('.');
            erpCoCode = spiltSn.FirstOrDefault();
            erpFormInstID = spiltSn.LastOrDefault();
            erpDocType = spiltSn[1];
        }
        FormSetting = _settingSrv.GetFormSetting(PageName);
    }

    protected override void OnPreRenderComplete(EventArgs e)
    {
        _logSrv.Log(LogLevel.Information, string.Format("開始 BaseForm OnPreRenderComplete:{0}", tid));
        if (!HasPermission)
        {
            ClientScript.RegisterStartupScript(this.GetType(), "validePermission",
                string.Format(@"
                <script>
                    TOPCO.handleNoPermisson('{0}');
                </script>
                ", PermissionMsg));
        }

        if (IsShowCostInfo)
        {
            ClientScript.RegisterStartupScript(this.GetType(), "showCostInfo",
               string.Format(@"
                <script>
                    $('div.bpm-form').before('<div class=""time d-none""><div class=""time-box"" style=""text-align:left;"">{0}</div></div>');
                   </script>
                ", CostInfo));
        }

        ClientScript.RegisterStartupScript(this.GetType(), "IsContractForm", string.Format(@"<script>TOPCO.IsContractForm=('{0}'.toLowerCase() === 'true');</script>", IsContractForm));

        try
        {
            foreach (var item in Header.Controls)
            {
                if ((item as LiteralControl) != null)
                {
                    var ctrl = item as LiteralControl;
                    var text = ctrl.Text;
                    if (string.IsNullOrEmpty(text) || !text.Contains("Base.min.js")) continue;

                    var jss = text.Split(new string[] { "\r\n" }, System.StringSplitOptions.None);
                    var baseJS = jss.FirstOrDefault(x => x.Contains("Base.min.js"));
                    ctrl.Text = text.Replace(baseJS, string.Format("    <script src=\"../../scripts/eForm/Base.min.js?{0}\"></script>", GetFileHashCode("Base.min.js")));

                    continue;
                }

                if ((item as HtmlLink) != null)
                {
                    var link = item as HtmlLink;

                    if (!link.Href.Contains("style.css") && !link.Href.Contains("style.min.css")) continue;

                    link.Href = string.Format("../../style/eForm/style.min.css?{0}", GetFileHashCode("style.min.css"));
                }
            }

            ClientScript.RegisterStartupScript(this.GetType(), "hasSendFormMsg", string.Format(@"<script>if(typeof(YZSoft) != 'undefined' && YZSoft.TOPCO !== undefined) YZSoft.TOPCO.HiddenPostResultMessage={0}</script>",
               hasSendFormMsg("0", PageName.Substring(PageName.Length - 3), LoginUser.CoCode, LoginUser.UserID).ToString().ToLower()));

            ClientScript.RegisterStartupScript(this.GetType(), "FormID", string.Format(@"<script>if(typeof(YZSoft) != 'undefined' && YZSoft.TOPCO !== undefined) YZSoft.TOPCO.FORMID='{0}'</script>", FormID));
        }
        catch (Exception ex)
        {
            _logSrv.Log(LogLevel.Information, ex, string.Format("{0} PageName:{1}", LoginUser.UserID, PageName));
        }

        var waData = new WAModel
        {
            Action = PageName,
            ReqUrl = _tamSrv.GetReqURL(),
            Timeout = string.Format("{0:0.00}", (DateTime.Now.Ticks - BeginTime.Ticks) / 10000000.0),
            JsonAPPSource = new WAAPPModel
            {
                PageName = PageName,
                ProjName = "BPM",
                Category = "BPM",
            }
        };

        _logSrv.Log(LogLevel.Information, string.Format("開始 BaseForm SaveWALog:{0}", tid));
        //_wamSrv.SaveWA(waData);
        _wamSrv.SaveWALog(waData);
        _logSrv.Log(LogLevel.Information, string.Format("結束 BaseForm SaveWALog:{0}", tid));

        _logSrv.Log(LogLevel.Information, string.Format("結束 BaseForm OnPreRenderComplete:{0}", tid));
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
        _logSrv.Log(LogLevel.Information, string.Format("開始 BaseForm SetLoginUser:{0}", tid));

        var cocode = _tamSrv.LoginUser.CoCode;
        var userid = _tamSrv.LoginUser.UserID;
        var request = new YZRequest(Context);
        var reqCoCode = request.GetString("cocode", string.Empty);
        var lang = _tamSrv.LoginUser.Language;

        if (!string.IsNullOrEmpty(reqCoCode)) cocode = reqCoCode;
        if (!string.IsNullOrEmpty(did))
        {
            var baseFormData = GetFormData<BaseFormData>();
            cocode = baseFormData.APP_EFORM_COMMON.Cocode;
        }

        var cache = HttpRuntime.Cache;
        var cacheKey = string.Format("{0}-{1}", cocode, userid);
        if (cache.Get(cacheKey) == null)
        {
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
            {
                var cacheData = _tamSrv.GetUserProfile(ee, cocode, userid);
                if (cacheData != null)
                    cache.Insert(cacheKey, cacheData, null, DateTime.Now.AddMinutes(30), System.Web.Caching.Cache.NoSlidingExpiration);
            }
        }

        _loginUserVM = cache.Get(cacheKey) as UserInfoModel ?? new UserInfoModel();
        if (string.IsNullOrEmpty(_loginUserVM.CoCode)) _loginUserVM.CoCode = cocode;
        _loginUserVM.Language = lang;
        _logSrv.Log(LogLevel.Information, string.Format("結束 BaseForm SetLoginUser:{0}", tid));
    }
    /// <summary>
    /// 是否顯示表單送件後彈跳訊息
    /// </summary>
    /// <returns></returns>
    private bool hasSendFormMsg(string msgType, string formid, string cocode, string empno)
    {
        var sql = @"
            with A as (
	            select Cocode,eFormID,Empno
	            from TOPCO_EFORM.dbo.APP_EFORM_MSGCTRL 
	            where Convert(nvarchar(10), getdate(), 112) BETWEEN Convert(nvarchar(10), StartDateTime, 112) AND Convert(nvarchar(10),StopDateTime, 112) and MessageType =@msgType
            ),
            B as (
	            select * from A where A.Cocode =@cocode and Empno=@empno and eFormID=@eformid
	            union
	            select * from A where A.Cocode =@cocode and Empno=@empno and eFormID='*'
	            union
	            select * from A where A.Cocode ='*' and Empno=@empno and eFormID='*'
	            union
	            select * from A where A.Cocode ='*' and Empno='*' and eFormID='*'
            )
            select count(*) as total from B
        ";
        var sqlParams = new
        {
            msgType = msgType,
            cocode = cocode,
            empno = empno,
            eformid = formid
        };
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            try
            {
                var count = 0;
                return int.TryParse(Convert.ToString(ee.ExecuteScalar(sql, sqlParams)), out count) && count > 0;
            }
            catch (Exception ex)
            {
                _logSrv.Log(LogLevel.Information, ex, string.Format("cocode:{0},empno:{1},formid:{2}", cocode, empno, formid));
            }
        }
        return true;
    }
    /// <summary>
    /// 設定多語化處理
    /// </summary>
    private void SetPageLangs()
    {
        if (LoginUser == null) return;
        _logSrv.Log(LogLevel.Information, string.Format("開始 BaseForm SetPageLangs:{0}", tid));
        var query = new LangQueryModel
        {
            ProjName = "BPM",
            PageName = PageName,
            Lang = LoginUser.Language,
        };
        var cacheKey = string.Format("{0}-{1}-{2}", query.ProjName, query.PageName, query.Lang);
        var cache = HttpRuntime.Cache;

        if (cache.Get(cacheKey) == null)
            cache.Insert(cacheKey, _commSrv.GetLangText(LoginUser.UserID, LoginUser.UserPwd, query), null, System.DateTime.Now.AddMinutes(30), System.Web.Caching.Cache.NoSlidingExpiration);

        PageLangs = cache.Get(cacheKey) as Dictionary<string, string>;

        if (PageLangs == null) PageLangs = new Dictionary<string, string>();
        _logSrv.Log(LogLevel.Information, string.Format("結束 BaseForm SetPageLangs:{0}", tid));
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

        return result.Trim().Split('-').FirstOrDefault();
    }

    private string GetFileHashCode(string targetFile)
    {
        var cacheKey = targetFile;
        var cache = HttpRuntime.Cache;

        if (cache.Get(cacheKey) == null)
        {
            var fileExt = System.IO.Path.GetExtension(targetFile);
            var typePath = fileExt.Contains("js") ? "scripts" : "style";
            var filePath = Server.MapPath(string.Format("/BPM/YZSoft/forms/{0}/eform/{1}", typePath, targetFile));

            if (!System.IO.File.Exists(filePath)) return string.Empty;

            var text = System.IO.File.ReadAllText(filePath);
            var hashMessage = System.Security.Cryptography.SHA256.Create().ComputeHash(Encoding.UTF8.GetBytes(text));
            var value = BitConverter.ToString(hashMessage).Replace("-", "").ToLower();
            cache.Insert(cacheKey, value);
        }

        return Convert.ToString(cache.Get(cacheKey));
    }
    private void SetERPInfo()
    {
        var data = GetFormData<BaseFormData>();
        erpCoCode = data.APP_EFORM_COMMON.Cocode;
        erpDocType = data.APP_EFORM_COMMON.DocType;
        erpFormInstID = data.APP_EFORM_COMMON.FormInstID;
    }
}