using System;
using System.Collections;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using Newtonsoft.Json;
using Newtonsoft.Json.Linq;
using BPM;
using BPM.Client;
using System.Web.Security;
using GleamTech.Reflection;
using System.Dynamic;
using Topco.Utility.Services.Common;
using Topco.Utility.Services;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using System.Web.SessionState;
using Topco.DAL.Services.Encrypt;
using Topco.DAL;
using System.Web.Caching;

/// <summary>
///YZServiceHandler 的摘要說明
/// </summary>
public class YZServiceHandler : IHttpHandler, IRequiresSessionState
{
    public readonly ICommonService _commSrv;
    public readonly IDbService _dbSrv;
    public readonly ILogService _logSrv;
    public readonly IEncryptService _encryptSrv;
    public readonly IConfigService _configSrv;
    public readonly IBPMClientService _bpmClientSrv;
    public readonly BPMService _bpmSrv;

    public bool Simulate { get; set; }
    public string SimulateAccount { get; set; }

    public Dictionary<string, string> PageLangs { get; set; }
    public UserInfoModel LoginUser { get; set; }
    public string PageName
    {
        get
        {
            return this.GetType().Name;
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

    public YZServiceHandler()
    {
        _commSrv = new CommonService();
        _dbSrv = new DbService();
        _logSrv = new LogService();
        _encryptSrv = new EncryptService();
        _configSrv = new ConfigService();
        _bpmClientSrv = new BPMClientService();
        _bpmSrv = new BPMService();

        PageLangs = new Dictionary<string, string>();
    }

    public virtual void ProcessRequest(HttpContext context)
    {
        this.AshxAccessCheck(context);
        this.AuthCheck(context);

        YZRequest request = new YZRequest(context);
        did = request.GetString("did", string.Empty);
        pid = request.GetString("pid", string.Empty);
        tid = request.GetString("tid", string.Empty);

        //模擬仿真訊息
        string simulateAuthcookie = request.GetString("stk", null);
        if (!String.IsNullOrEmpty(simulateAuthcookie))
        {
            try
            {
                FormsAuthenticationTicket ticket = FormsAuthentication.Decrypt(simulateAuthcookie);
                this.SimulateAccount = ticket.Name;
                this.Simulate = true;
            }
            catch
            {
            }
        }

        try
        {
            string method = request.GetString("Method");

            if (method.Contains(",")) method = HttpUtility.ParseQueryString(context.Request.Url.Query).Get("Method");//當傳遞過來的資料有重複的變數時，以url params為主

            if (method.Contains(",")) method = HttpUtility.ParseQueryString(context.Request.Url.Query).Get("Method");//當傳遞過來的資料有重複的變數時，以url params為主

            if (!YZNameChecker.IsValidMethodName(method))
                throw new Exception("Invalid method name");

            Type type = this.GetType();
            System.Reflection.MethodInfo methodcall = type.GetMethod(method, System.Reflection.BindingFlags.Instance | System.Reflection.BindingFlags.NonPublic | System.Reflection.BindingFlags.Public, null, new Type[] { typeof(HttpContext) }, null);
            if (methodcall == null)
                throw new Exception(String.Format(Resources.YZStrings.Aspx_UnknowCommand, method));

            object rv;
            try
            {
                rv = methodcall.Invoke(this, new object[] { context });
            }
            catch (Exception exp)
            {
                _logSrv.Log(LogLevel.Warning, exp.InnerException, string.Format("{0} {1}.{2} 出現例外錯誤", YZAuthHelper.LoginUserAccount, this.GetType().FullName, context.Request.Params["method"]));
                throw exp.InnerException;
            }

            if (rv is JsonItem || rv is JsonItemCollection)
                throw new Exception("JsonItem/JsonItemCollection is Obsoleted, please replace with JObject/JArray");

            YZWebMethodMethodAttribute attr = methodcall.GetCustomAttribute<YZWebMethodMethodAttribute>();
            bool autoResponse = true;
            if (attr != null)
                autoResponse = attr.AutoResponse;

            if (autoResponse)
            {
                JToken jToken;
                if (rv == null)
                {
                    jToken = new JObject();
                    jToken["success"] = true;
                }
                else if (rv is JToken)
                {
                    jToken = rv as JToken;
                }
                else
                {
                    if (rv is string)
                        jToken = JValue.FromObject(rv);
                    else if (rv is ExpandoObject)
                        jToken = JValue.FromObject(rv);
                    else if (rv is IEnumerable)
                        jToken = JArray.FromObject(rv);
                    else
                        jToken = JValue.FromObject(rv);
                }

                if (context.Request.Params["DateFormat"] == "text")
                    context.Response.Write(jToken.ToString(Formatting.Indented));
                else
                    context.Response.Write(jToken.ToString(Formatting.Indented, request.Converters));
            }

        }
        catch (Exception e)
        {
            JObject rv = new JObject();
            var errorMessage = YZSetting.Debug ? String.Format("{0}.{1}\n{2}", this.GetType().FullName, context.Request.Params["method"], e.Message) : e.Message;
            var bpmExpType = string.Empty;

            #region 套用公司語化設定
            var bpmException = e as BPMException;
            try
            {
                if (bpmException != null)
                {
                    var loginUser = new TAMService(context).LoginUser;
                    var query = new LangQueryModel
                    {
                        ProjName = "BPM",
                        PageName = "BPMException",
                        Lang = loginUser.Language,
                    };

                    var cache = HttpRuntime.Cache;
                    var cacheKey = string.Format("{0}-{1}-{2}", query.ProjName, query.PageName, query.Lang);
                    if (cache.Get(cacheKey) == null)
                        cache.Insert(cacheKey, _commSrv.GetLangText(loginUser.UserID, loginUser.UserPwd, query), null, DateTime.Now.AddMinutes(10), Cache.NoSlidingExpiration);

                    var expDic = cache.Get(cacheKey) as Dictionary<string, string>;
                    bpmExpType = bpmException.ExceptionType.ToString();

                    if (expDic != null)
                    {
                        switch (expDic.ContainsKey(bpmExpType))
                        {
                            case true:
                                errorMessage = expDic[bpmExpType];
                                break;
                            default:
                                var langDic = _commSrv.GetLangText(loginUser.UserID, loginUser.UserPwd, query);
                                if (langDic != null && langDic.ContainsKey(bpmExpType))
                                {
                                    cache.Remove(cacheKey);
                                    cache.Insert(cacheKey, _commSrv.GetLangText(loginUser.UserID, loginUser.UserPwd, query), null, DateTime.Now.AddMinutes(10), Cache.NoSlidingExpiration);
                                    errorMessage = langDic[bpmExpType];
                                    break;
                                }
                                _logSrv.Log(LogLevel.Warning, string.Format("BPMException沒有設定AP對應的替換訊息代號設定：{0}", bpmExpType));
                                break;
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                _logSrv.Log(LogLevel.Information, ex, string.Format("抓取BPMException對應訊息出錯"));
            }
            #endregion

            rv["success"] = false;
            rv["errorType"] = bpmExpType;
            rv["errorMessage"] = HttpUtility.HtmlEncode(errorMessage);
            context.Response.Write(rv.ToString(Formatting.Indented, request.Converters));
        }
    }

    protected virtual void AshxAccessCheck(HttpContext context)
    {
        YZAuthHelper.AshxAccessCheck(context);
    }

    protected virtual void AuthCheck(HttpContext context)
    {
        YZAuthHelper.AshxAuthCheck();

        //非表單相關的handler不用進行後續的程式處理
        if (!context.Request.Path.StartsWith("/BPM/YZSoft/Forms/Handlers/")
            && (context.Request.UrlReferrer == null || !context.Request.UrlReferrer.AbsolutePath.Contains("TaskTraceInfo.aspx"))) return;

        try
        {
            //BPM認證後進行自訂處理
            var tamSrv = new TAMService(context);
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
            {
                tamSrv.IsAuthenticated(ee);
                LoginUser = tamSrv.LoginUser;

                var request = new YZRequest(context);
                var reqCoCode = request.GetString("cocode", string.Empty);

                if (!string.IsNullOrEmpty(reqCoCode) && reqCoCode != tamSrv.LoginUser.CoCode)
                {
                    var reqLoginUser = tamSrv.GetUserProfile(ee, reqCoCode, tamSrv.LoginUser.UserID);
                    if (reqLoginUser != null) LoginUser = reqLoginUser;
                }
                var query = new LangQueryModel
                {
                    ProjName = "BPM",
                    PageName = PageName,
                    Lang = LoginUser.Language,
                };

                var cacheKey = string.Format("{0}-{1}-{2}", query.ProjName, query.PageName, query.Lang);
                var cache = HttpRuntime.Cache;

                if (cache.Get(cacheKey) == null)
                    cache.Insert(cacheKey, _commSrv.GetLangText(LoginUser.UserID, LoginUser.UserPwd, query), null, System.DateTime.Now.AddMinutes(10), System.Web.Caching.Cache.NoSlidingExpiration);

                PageLangs = cache.Get(cacheKey) as Dictionary<string, string>;

                if (PageLangs == null) PageLangs = new Dictionary<string, string>();
            }
        }
        catch (Exception)
        {

        }
    }

    public virtual bool IsReusable
    {
        get
        {
            return true;
        }
    }

    public string ResolveUrl(HttpContext context, string relativeUrl)
    {
        string uri = context.Request.Url.AbsolutePath;
        int index = uri.LastIndexOf('/');
        string path = uri.Substring(0, index + 1) + relativeUrl;
        return path;
    }

    public void OpenConnection(BPMConnection cn, string bpmServer)
    {
        if (String.IsNullOrEmpty(bpmServer))
            cn.WebOpen();
        else
        {
            using (BPMConnection cn1 = new BPMConnection())
            {
                cn1.WebOpen();
                BPMServer server = BPMServer.OpenByName(cn1, bpmServer);
                cn.Open(server.CnnData);
            }
        }
    }

    public void ApproveCheck(HttpContext context)
    {
        if (!this.Simulate)
        {
            YZRequest request = new YZRequest(context);
            string openuid = request.GetString("uid", null);

            if (!String.IsNullOrEmpty(openuid) && !NameCompare.EquName(openuid, YZAuthHelper.LoginUserAccount))
                throw new Exception(Resources.YZStrings.Aspx_LoginUser_Changed);
        }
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

        result = result.Split('-').FirstOrDefault();

        if (string.IsNullOrEmpty(result)) return string.Empty;

        return result.Trim();
    }
}

public sealed class YZWebMethodMethodAttribute : Attribute
{
    public bool AutoResponse { get; set; }
}