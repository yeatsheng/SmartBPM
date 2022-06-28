using BPM.Client;
using Newtonsoft.Json;
using System.Linq;
using System.Web;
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
        _dbSrv= new DbService();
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
    public string GetJsonDraftFormData(HttpContext context)
    {
        var yz = new YZRequest(context);
        var did = yz.GetString("did", string.Empty);

        return GetJsonDraftFormData(did);
    }
    /// <summary>
    /// 取得BPM暫存表單的JSON格式資料
    /// </summary>
    /// <param name="did">表單暫存編號</param>
    /// <returns></returns>
    public string GetJsonDraftFormData(string did)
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

        var doc = new System.Xml.XmlDocument();
        doc.LoadXml(xmlDraftFormData);

        return JsonConvert.SerializeXmlNode(doc); 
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

        //去掉最外層節點
        json = json.Replace("{\"FormData\":", "");
        json = json.Substring(0, json.Length - 1);

        return JsonConvert.DeserializeObject<T>(json);
    }
}