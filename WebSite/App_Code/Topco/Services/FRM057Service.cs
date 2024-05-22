using BPM.Client;
using Newtonsoft.Json;
using NPOI.SS.Formula.Atp;
using NPOI.SS.Formula.Functions;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI.Design.WebControls;
using System.Windows.Forms;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;
using Topco.Utility.Services.Models;

/// <summary>
/// FRM057Service 的摘要描述
/// </summary>
public class FRM057Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly CommonService _commonSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private const string FORM_ID = "057";
    public FRM057Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
        _commonSrv = new CommonService();
        _bpmClientSrv = new BPMClientService();
    }
    public IExecutionEngine GetExecutionEngineByCococde(string cocode)
    {
        //因T跟Z以外的考核資料都放在A公司TPDB
        if (cocode != "T" && cocode != "Z" )
        {
            cocode = "A";
        }
        return _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode);
    }
    public DataTable GetGroupUnderSupervisor(string cocode, string year, string helf, string supervisor)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = "select * from frm057_r1 where empno = @empno and year = @year and helf = @helf and cocode = @cocode order by sorting";
            var sqlParas = new
            {
                year = year,
                helf = helf,
                empno = supervisor,
                cocode = cocode
            };

            return ee.ExecuteDataTable(sql, sqlParas);
        }
    }
    public DataTable GetDeptUnderSupervisoByGroup(string cocode, string year, string helf, string supervisor, string group)
    {
        using (var ee = GetExecutionEngineByCococde(cocode))
        {
            var sql = "select cocode, deptno, deptabbv, count(empno) as deptcount from frm057_employees where suvisor = :suvisor and year = :year and helf = :helf ";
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
    public DataTable GetEmployeesUnderSupervisorByDeptno(string year, string helf, string cocode, string deptno, string supervisor)
    {
        using (var ee = GetExecutionEngineByCococde(cocode))
        {
            var sql = @"select a.cocode, a.group_id, a.deptno, a.deptabbv, a.empno, a.empnamec, b.last_sign, b.last_high, b.v_memo1 as v_memo, a. suvisor, c.surank, b.v_serino from frm057_employees a 
inner join dmb005 b on a.cocode = b.cocode and a.empno = b.empno and a.year = b.year and a.helf = b.helf 
inner join frm057_dept_group c on a.cocode = c.cocode and a.suvisor = c.supervisor and a.deptno = c.deptno and a.group_id = c.groupid
where a.year = :year and a.helf = :helf and a.cocode = :cocode and a.deptno = :deptno and a.suvisor = :suvisor order by a.empno";
            var sqlParas = new
            {
                year = year,
                helf = helf,
                cocode = cocode,
                deptno = deptno,
                suvisor = supervisor
            };

            return ee.ExecuteDataTable(sql, sqlParas);
        }
    }
    public DataTable GetLeaderScoreByEmpno(string cocode, string year, string helf, string empno)
    {
        using (var ee = GetExecutionEngineByCococde(cocode))
        {
            var sql = @"select a.cocode, a.deptno, a.deptabbv, a.empno, a.empnamec, '' as score, '' as remark, b.cocode, b.deptno, b.deptabbv, b.supervisor, b.suname 
from frm057_employees a inner join frm057_supervisors b on a.suvisor = b.supervisor and a.year = b.year and a.helf = b.helf 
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
    public string GetEmployeesCountUnderSupervisor(string cocode, string year, string helf, string supervisor, List<string> groups)
    {
        using (var ee = GetExecutionEngineByCococde(cocode))
        {
            var sql = @"select count(*) from frm057_employees where suvisor = :suvisor and year = :year and helf = :helf ";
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
    public DataTable GetApproveSettingByEmpNo(string cocode, string year, string helf, string supervisor, string group)
    {
        using (var ee = GetExecutionEngineByCococde(cocode))
        {
            var sql = @"select * from frm057_title_setting where year = :year and helf = :helf and empno = :empno and groupid = :groupid order by rank ";
            var sqlParas = new
            {
                year = year,
                helf = helf,
                empno = supervisor,
                groupid = group
            };

            return ee.ExecuteDataTable(sql, sqlParas);
        }
    }
    public string GetApproveCountByGroupId(string cocode, string year, string helf, string supervisor, string group)
    {
        using (var ee = GetExecutionEngineByCococde(cocode))
        {
            var sql = @"select count(*) as approveCount from frm057_title_setting where year = :year and helf = :helf and empno = :empno and groupid = :groupid";
            var sqlParas = new
            {
                year = year,
                helf = helf,
                empno = supervisor,
                groupid = group
            };
            var approveCount = Convert.ToString(ee.ExecuteScalar(sql, sqlParas));
            if (approveCount == null || approveCount.Length == 0) approveCount = "5";

            return approveCount;
        }
    }
    public DataTable GetScoreByEmpNo(string cocode, string year, string helf, string empno, string target, string surank)
    {
        using (var ee = GetExecutionEngineByCococde(cocode))
        {
            var sqls = new List<string>();
            var target_value = Convert.ToInt16(target);
            for (int i = 1; i <= target_value; i++)
            {
                sqls.Add(@"select " + surank + " as surank, " + i + " as rank, highmgr" + i.ToString("00") + " as score, h_memo" + i + " as remark, last_high from dmb005 where year = :year and helf = :helf and empno = :empno ");
            }
            var sql = string.Join("union all ", sqls);
            var sqlParas = new
            {
                year = year,
                helf = helf,
                empno = empno,
                surank = surank
            };


            return ee.ExecuteDataTable(sql, sqlParas);
        }
    }
    public DataTable GetRemarkByEmpNo(string cocode, string year, string helf, string empno, string target, string groupid, string surank, string suvisor)
    {
        using (var ee = GetExecutionEngineByCococde(cocode))
        {
            var sqls = new List<string>();
            var target_value = Convert.ToInt16(target);
            sqls.Add(@"select " + surank + " as surank, 0 as rank, cast('直屬主管' as nvarchar2(10)) as jobtitle, signuser01 as score, v_memo1 as remark, last_high from dmb005 where year = :year and helf = :helf and empno = :empno ");
            for (int i = 1; i <= target_value; i++)
            {
                sqls.Add(@"select " + surank + " as surank, " + i + " as rank, (select jobtitle from frm057_title_setting where rank = '" + i + "' and groupid = :groupid and empno = :suvisor and year = :year and helf = :helf) as jobtitle, highmgr" + i.ToString("00") + " as score, h_memo" + i + " as remark, last_high from dmb005 where year = :year and helf = :helf and empno = :empno ");
            }
            var sql = string.Join("union all ", sqls);
            var sqlParas = new
            {
                year = year,
                helf = helf,
                empno = empno,
                surank = surank,
                groupid = groupid,
                suvisor = suvisor
            };


            return ee.ExecuteDataTable(sql, sqlParas);
        }
    }
    public DataTable GetSupervisorInfo(string cocode, string year, string helf, string supervisor)
    {
        using (var ee = GetExecutionEngineByCococde(cocode))
        {
            var sql = @"select * from frm057_supervisors where year = :year and helf = :helf and supervisor = :supervisor";
            var sqlParas = new
            {
                year = year,
                helf = helf,
                supervisor = supervisor
            };

            return ee.ExecuteDataTable(sql, sqlParas);
        }
    }
    public bool GetPreviewAuthByEmpno(string year, string helf, string empno)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMDBConnString))
        {
            var sql = @"select * from topco.dbo.evaluation_undertaker where empno = @empno and status = 'Y'";
            var sqlParas = new
            {
                year = year,
                helf = helf,
                empno = empno
            };

            return ee.ExecuteDataTable(sql, sqlParas).Rows.Count > 0;
        }
    }
    public DataTable GetScoringItems(string year, string helf, string formRole)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = @"select * from FRM057_R2 where obj_year = @obj_year and obj_ver = @obj_ver and form_role = @form_role";
            var sqlParas = new
            {
                obj_year = year,
                obj_ver = helf,
                form_role = formRole
            };

            var dt = ee.ExecuteDataTable(sql, sqlParas);
            if (dt.Rows.Count == 0)
            {
                sql = @"select * from FRM057_R2 where obj_year = '*' and obj_ver = '*' and form_role = @form_role";
                dt = ee.ExecuteDataTable(sql, sqlParas);
            }
            return dt;
        }
    }
}