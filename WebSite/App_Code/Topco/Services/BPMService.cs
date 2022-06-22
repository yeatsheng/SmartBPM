using BPM.Client;
using System.Linq;
using Topco.Utility.Services;

/// <summary>
/// BPMService 的摘要描述
/// </summary>
public class BPMService
{
    private const string OULEVEL = "部門";
    private readonly IBPMClientService _bpmClientSrv;

    public BPMService()
    {
        _bpmClientSrv = new BPMClientService();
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
}