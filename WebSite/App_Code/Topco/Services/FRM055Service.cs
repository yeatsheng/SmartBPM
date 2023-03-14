using BPM.Client;
using Newtonsoft.Json;
using NPOI.SS.Formula.Atp;
using NPOI.SS.Formula.Functions;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Windows.Forms;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;
using Topco.Utility.Services.Models;

/// <summary>
/// FRM055Service 的摘要描述
/// </summary>
public class FRM055Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly CommonService _commonSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private const string FORM_ID = "055";
    public FRM055Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
        _commonSrv = new CommonService();
        _bpmClientSrv = new BPMClientService();
    }
    public DataTable GetGroupUnderSupervisor(string year, string helf, string supervisor)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = "select * from frm055_r1 where empno = @empno and year = @year and helf = @helf order by groupid";
            var sqlParas = new
            {
                year = year,
                helf = helf,
                empno = supervisor
            };

            return ee.ExecuteDataTable(sql, sqlParas);
        }
    }
    public DataTable GetDeptUnderSupervisoByGroup(string year, string helf, string supervisor, string group)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString))
        {
            var sql = "select cocode, deptno, deptabbv, count(empno) as deptcount from frm055_employees where suvisor = :suvisor and year = :year and helf = :helf ";
            if (group != null && group.Length > 0)
            {
                sql += "and group_id = :group_id ";
            }
            sql += "group by cocode, deptno, deptabbv order by cocode, deptno";
            var sqlParas = new
            {
                year = year,
                helf = helf,
                suvisor = supervisor,
                group_id = group
            };

            return ee.ExecuteDataTable(sql, sqlParas);
        }
    }
    public DataTable GetEmployeesUnderSupervisorByDeptno(string year, string helf, string deptno, string supervisor)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString))
        {
            var sql = @"select a.cocode, a.deptno, a.deptabbv, a.empno, a.empnamec, b.last_sign, b.last_high, b.v_memo2 as v_memo from frm055_employees a inner join dmb005 b on a.cocode = b.cocode and a.empno = b.empno and a.year = b.year and a.helf = b.helf 
where a.year = :year and a.helf = :helf and a.deptno = :deptno and a.suvisor = :suvisor order by a.empno";
            var sqlParas = new
            {
                year = year,
                helf = helf,
                deptno = deptno,
                suvisor = supervisor
            };

            return ee.ExecuteDataTable(sql, sqlParas);
        }
    }
    public DataTable GetLeaderScoreByEmpno(string year, string helf, string empno)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString))
        {
            var sql = @"select a.cocode, a.deptno, a.deptabbv, a.empno, a.empnamec, '' as score, '' as remark, b.cocode, b.deptno, b.deptabbv, b.supervisor, b.suname 
from frm055_employees a inner join frm055_supervisors b on a.suvisor = b.supervisor and a.year = b.year and a.helf = b.helf 
where a.year = :year and a.helf = :helf and a.empno = :empno and a.suvisor not in ('00002', '00003', '02970')";
            var sqlParas = new
            {
                year = year,
                helf = helf,
                empno = empno
            };

            return ee.ExecuteDataTable(sql, sqlParas);
        }
    }
    public string GetEmployeesCountUnderSupervisor(string year, string helf, string supervisor, List<string> groups)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString))
        {
            var sql = @"select count(*) from frm055_employees where suvisor = :suvisor and year = :year and helf = :helf ";
            if (groups.Count > 0)
            {
                sql += "and group_id in ('" + string.Join("','", groups) + "') ";
            }
            var sqlParas = new
            {
                year = year,
                helf = helf,
                suvisor = supervisor
            };

            return Convert.ToString(ee.ExecuteScalar(sql, sqlParas));
        }
    }
}