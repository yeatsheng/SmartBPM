using System;
using System.Collections;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using Newtonsoft.Json;
using Newtonsoft.Json.Converters;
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
    /// 取得Json格式的暫存資料
    /// </summary>
    public string XMLDraftFormData { get; set; }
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
        _bpmSrv = new BPMService(_dbSrv);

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

        XMLDraftFormData = _bpmSrv.GetXMLDraftFormData(did);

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
            rv["success"] = false;
            rv["errorMessage"] = HttpUtility.HtmlEncode(YZSetting.Debug ? String.Format("{0}.{1}\n{2}", this.GetType().FullName, context.Request.Params["method"], e.Message) : e.Message);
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
                LoginUser = tamSrv.GetUserProfile(ee, reqCoCode, tamSrv.LoginUser.UserID);
            }

            PageLangs = _commSrv.GetLangText(LoginUser.UserID, LoginUser.UserPwd, new LangQueryModel
            {
                ProjName = "BPM",
                PageName = PageName,
                Lang = LoginUser.Language,
            });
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
    /// 取得暫存資料(JSON)
    /// </summary>
    /// <typeparam name="T"></typeparam>
    /// <param name="xml"></param>
    /// <returns></returns>
    public string GetJsonDraftFormData<T>(string xml = "")
    {
        if (string.IsNullOrEmpty(xml)) xml = XMLDraftFormData;
        return _bpmSrv.ConvertXmlToJson<T>(xml);
    }
    /// <summary>
    ///  取得暫存資料(強型別)
    /// </summary>
    /// <typeparam name="T"></typeparam>
    /// <returns></returns>
    public T GetDraftFormData<T>(string json = "")
    {
        if (string.IsNullOrEmpty(json)) json = GetJsonDraftFormData<T>();
        return _bpmSrv.GetDraftFromJson<T>(json);
    }
    /// <summary>
    /// 取得表單相關資料
    /// </summary>
    /// <typeparam name="T"></typeparam>
    /// <returns></returns>
    public IEnumerable<T> GetFormData<T>() where T : class
    {
        return _bpmSrv.GetFormData<T>(tid);
    }
    /// <summary>
    /// 取得表單相關資料
    /// </summary>
    /// <typeparam name="T"></typeparam>
    /// <returns></returns>
    public IEnumerable<T> GetFormData<T>(IExecutionEngine ee) where T : class
    {
        return _bpmSrv.GetFormData<T>(ee, tid);
    }
}

public sealed class YZWebMethodMethodAttribute : Attribute
{
    public bool AutoResponse { get; set; }
}