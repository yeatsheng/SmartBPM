using BPM.Client;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Xml;
using Topco.DAL.Services.DB;
using Topco.Utility.Services;

/// <summary>
/// BPMService 的摘要描述
/// </summary>
public class BPMService
{
    private const string OULEVEL = "部門";
    private readonly IBPMClientService _bpmClientSrv;
    private readonly IDbService _dbSrv;

    public BPMService()
    {
        _bpmClientSrv = new BPMClientService();
        _dbSrv = new DbService();
    }

    public BPMService(IDbService dbSrv)
    {
        _bpmClientSrv = new BPMClientService();
        _dbSrv = dbSrv;
    }

    /// <summary>
    /// 取得BPM部門資訊
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="empno"></param>
    /// <returns></returns>
    public OU GetOU(string cocode, string empno)
    {
        using (var conn = _bpmClientSrv.GetConnection())
        {
            return GetOU(conn, cocode, empno);
        }
    }
    /// <summary>
    /// 取得BPM部門資訊
    /// </summary>
    /// <param name="conn"></param>
    /// <param name="cocode"></param>
    /// <param name="empno"></param>
    /// <returns></returns>
    public OU GetOU(BPMConnection conn, string cocode, string empno)
    {
        var member = GetMember(conn, cocode, empno);
        if (member == null) return new OU();

        return member.GetParentOU(conn, OULEVEL);
    }
    /// <summary>
    /// 取得BPM人員資訊
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="empno"></param>
    /// <returns></returns>
    public Member GetMember(string cocode, string empno)
    {
        using (var conn = _bpmClientSrv.GetConnection())
        {
            return GetMember(conn, cocode, empno);
        }
    }
    /// <summary>
    /// 取得BPM人員資訊
    /// </summary>
    /// <param name="conn"></param>
    /// <param name="cocode"></param>
    /// <param name="empno"></param>
    /// <returns></returns>
    public Member GetMember(BPMConnection conn, string cocode, string empno)
    {
        return OrgSvr.SearchMember(conn, empno).FirstOrDefault(x => x.GetParentOU(conn, OULEVEL).Code.StartsWith(cocode));
    }
    /// <summary>
    /// 取得BPM部門代號
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="empno"></param>
    /// <returns></returns>
    public string GetDeptno(string cocode, string empno)
    {
        return GetOU(cocode, empno).Code.Split('-').LastOrDefault();
    }
    /// <summary>
    /// 取得BPM腳色人員資料
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="roleId"></param>
    /// <returns></returns>
    public MemberCollection GetBPRoleUser(string cocode, string roleId)
    {
        using (var conn = _bpmClientSrv.GetConnection())
        {
            return GetBPRoleUser(conn, cocode, roleId);
        }
    }
    /// <summary>
    /// 取得BPM腳色人員資料
    /// </summary>
    /// <param name="conn"></param>
    /// <param name="cocode"></param>
    /// <param name="roleId"></param>
    /// <returns></returns>
    public MemberCollection GetBPRoleUser(BPMConnection conn, string cocode, string roleId)
    {
        var code = string.Format("{0}-00000", cocode);
        var company = OU.TryGetOUFromCode(conn, code);
        var roleFullName = string.Format("{0}/{1}", company.FullName, roleId);

        return Role.GetMembers(conn, roleFullName);
    }
    /// <summary>
    /// 取得BPM暫存表單的JSON格式資料
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public string GetJsonDraftFormData<T>(HttpContext context)
    {
        var yz = new YZRequest(context);
        var did = yz.GetString("did", string.Empty);

        return GetJsonDraftFormData<T>(did);
    }
    /// <summary>
    /// 取得BPM暫存表單的JSON格式資料
    /// </summary>
    /// <param name="did">表單暫存編號</param>
    /// <returns></returns>
    public string GetJsonDraftFormData<T>(string did)
    {
        var xml = GetXMLDraftFormData(did);
        return ConvertXmlToJson<T>(xml);
    }
    /// <summary>
    /// 取得BPM暫存XML資料格式
    /// </summary>
    /// <param name="did"></param>
    /// <returns></returns>
    public string GetXMLDraftFormData(HttpContext context)
    {
        var yz = new YZRequest(context);
        var did = yz.GetString("did", string.Empty);
        return GetXMLDraftFormData(did);
    }
    /// <summary>
    /// 取得BPM暫存XML資料格式
    /// </summary>
    /// <param name="did"></param>
    /// <returns></returns>
    public string GetXMLDraftFormData(string did)
    {
        if (string.IsNullOrEmpty(did)) return string.Empty;

        var xmlDraftFormData = string.Empty;
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMDBConnString))
        {
            var sql = "select FormData from BPMInstDrafts where DraftID = @did";
            var sqlParams = new { did = did };

            xmlDraftFormData = ee.ExecuteScalar<string>(sql, sqlParams);
        }

        if (string.IsNullOrEmpty(xmlDraftFormData)) return string.Empty;

        return xmlDraftFormData;
    }
    /// <summary>
    /// 將json格式資料強制轉換成強型別物件
    /// </summary>
    /// <typeparam name="T"></typeparam>
    /// <param name="json"></param>
    /// <returns></returns>
    public T GetDraftFromJson<T>(string json)
    {
        if (string.IsNullOrEmpty(json)) return default(T);

        return JsonConvert.DeserializeObject<T>(json);
    }
    /// <summary>
    /// BPM XML字串轉換成JSON格式
    /// </summary>
    /// <typeparam name="T"></typeparam>
    /// <param name="xml"></param>
    /// <returns></returns>
    public string ConvertXmlToJson<T>(string xml)
    {
        if (string.IsNullOrEmpty(xml)) return string.Empty;

        var doc = new XmlDocument();
        doc.LoadXml(xml);

        var pops = typeof(T).GetProperties();
        for (int i = 0; i < pops.Length; i++)
        {
            if (!pops[i].PropertyType.Name.Contains("List")) continue;

            var popName = pops[i].Name;
            var listTag = doc.GetElementsByTagName(popName);

            //當XML格式資料為List格式且只有一筆資料時，則強制將其JSON格式轉換成Array格式
            if (listTag.Count == 1)
            {
                var attribute = doc.CreateAttribute("json", "Array", "http://james.newtonking.com/projects/json");
                attribute.InnerText = "true";
                var node = listTag.Item(0) as XmlElement;
                node.Attributes.Append(attribute);
            }
        }

        var json = JsonConvert.SerializeXmlNode(doc);
        if (json.Contains("FormData"))
        {
            //去掉最外層節點
            json = json.Replace("{\"FormData\":", "");
            json = json.Substring(0, json.Length - 1);
        }

        return json;
    }

    public IEnumerable<T> GetFormData<T>(string tid) where T : class
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            return GetFormData<T>(ee, tid);
        }
    }
    /// <summary>
    /// 取得表單相關資料
    /// </summary>
    /// <typeparam name="T"></typeparam>
    /// <param name="tid">表單流程編號</param>
    /// <returns></returns>
    public IEnumerable<T> GetFormData<T>(IExecutionEngine ee, string tid) where T : class
    {
        if (string.IsNullOrEmpty(tid)) return new List<T>().AsEnumerable();

        var typeName = typeof(T).Name;
        var sql = string.Format("select * from {0} where TaskID = @TaskID", typeName);

        return ee.Query<T>(sql, new { TaskID = tid });
    }
}