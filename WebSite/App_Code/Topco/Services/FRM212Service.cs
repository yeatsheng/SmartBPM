using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;

/// <summary>
/// FRM212Service 的摘要描述
/// </summary>
public class FRM212Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "212";
    public FRM212Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }
    /// <summary>
    /// 取得核決層級的簽核資訊
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="empno"></param>
    /// <param name="deptno"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationC(string cocode,string empno,string deptno)
    {
        var bpChainId = "supers-3";
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, cocode, bpChainId, deptno, empno);
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    public DataTable GetEmp(string cocode)
    {
        var sql = string.Format(@"select a.cocode, a.empno, a.empnamec, b.deptno, b.deptabbv, a.dutyscript, 
        a.ct_sdate, a.ct_edate,
        a.leader, a.empno || ' ' || a.empnamec as co_empno_namec
        from dcd003 a
        left join dcd002 b on a.cocode=b.cocode and a.deptno=b.deptno
        where a.estatus<>'3' and (a.quitdate is null or a.quitdate='')
        and a.cocode=:cocode
        order by a.empno");
        var sqlParams = new { cocode = cocode};
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {

            return ee.ExecuteDataTable(sql, sqlParams);
        }
    }
    public string GetLeader(string cocode,string empno,string deptno)
    {
        var result = new List<string>();
        var employeeleader = _procSrv.GetLeaderFromEmployee(cocode,empno);
        var leader = _procSrv.GetLeader(cocode, deptno);
        result.Add(employeeleader); 
        result.Add(leader);
        var Leaders = string.Join(";", result.ToArray());
        return Leaders;
    }
}