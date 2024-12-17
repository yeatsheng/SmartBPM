using BPM.Client;
using Newtonsoft.Json;
using NPOI.SS.Formula.Atp;
using NPOI.SS.Formula.Functions;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Caching;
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
        if (cocode != "T" && cocode != "Z")
        {
            cocode = "A";
        }
        return _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode);
    }
    public IEnumerable<UserInfoModel> GetDirectLeaderInfo(string cocode, string empno)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            TAMService _tamSrv = new TAMService();
            return _tamSrv.GetUserProfiles(ee, cocode, empno);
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
    public IEnumerable<GROUPFOODCHN> GetGroupfoodchn_Extra(string cocode, string empno, string obj_year, string obj_ver)
    {
        var description = obj_year + (obj_ver == "A" ? "H1" : "H2") + "考核";
        using (var ee = GetExecutionEngineByCococde(cocode))
        {
            var sql = @"select a.xlevel, replace(a.suvisor, a.cocode, '') as suvisor, b.empnamec as suname, b.dutyscript from groupfoodchn_extra_v1 a
left join dcd003$master b on a.cocode = b.cocode and replace(a.suvisor, a.cocode, '') = b.empno 
where a.cocode = :cocode and a.empno = :empno and a.description = :description and a.suvisor is not null
order by a.cocode, a.empno, a.xlevel";
            var sqlParams = new
            {
                cocode = cocode,
                empno = empno,
                description = description
            };
            return ee.Query<GROUPFOODCHN>(sql, sqlParams);
        }
    }
    public IEnumerable<FRM057_D1> GetFRM057_D1s(string cocode, string empno, string obj_year, string obj_ver)
    {
        var groupfoodchn = GetGroupfoodchn_Extra(cocode, empno, obj_year, obj_ver);
        var skippedManager = GetFRM057_R1s("SkippedSupervisor");
        return groupfoodchn.Where(w => !skippedManager.Select(s => s.empno).Contains(w.suvisor)).Select(s => new FRM057_D1
        {
            CoCode = cocode,
            Doc_seq = s.xlevel.ToString("000"),
            Signuser = s.suvisor,
            SignuserName = s.suname,
            DutyScript = s.dutyscript
        }).ToList();
    }
    public IEnumerable<FRM057_D2> GetFRM057_D2s(string cocode, string empno, string obj_year, string obj_ver, string formrole)
    {
        var groupfoodchn = GetGroupfoodchn_Extra(cocode, empno, obj_year, obj_ver);
        var skippedManager = GetFRM057_R1s("SkippedSupervisor");
        var scoringItems = GetFRM057_R2(obj_year, obj_ver, formrole);
        var d2s = new List<FRM057_D2>();
        foreach (var supervisor in groupfoodchn.Where(w => !skippedManager.Select(s => s.empno).Contains(w.suvisor)))
        {
            d2s.AddRange(scoringItems.Select(s => new FRM057_D2
            {
                CoCode = cocode,
                Doc_seq = supervisor.xlevel.ToString("000"),
                Item_signuser = supervisor.suvisor,
                Item_no = s.Item_no
            }));
        }
        return d2s;
    }
    public IEnumerable<FRM057_R1> GetFRM057_R1s(string setting)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = @"select * from FRM057_R1 where Setting = @setting";
            var sqlParams = new
            {
                setting = setting
            };
            return ee.Query<FRM057_R1>(sql, sqlParams);
        }
    }
    public IEnumerable<FRM057_R2> GetFRM057_R2(string obj_year, string obj_ver, string form_role)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = @"select * from FRM057_R2 where obj_year = @obj_year and obj_ver = @obj_ver and form_role = @form_role";
            var sqlParams = new
            {
                obj_year = obj_year,
                obj_ver = obj_ver,
                form_role = form_role
            };
            var r2s = ee.Query<FRM057_R2>(sql, sqlParams);
            if (!r2s.Any())
            {
                sql = @"select * from FRM057_R2 where obj_year = '*' and obj_ver = '*' and form_role = @form_role";
                r2s = ee.Query<FRM057_R2>(sql, sqlParams);
            }
            return r2s;
        }
    }
    public bool IsHighRole(string cocode, string empno)
    {
        using (var ee = GetExecutionEngineByCococde(cocode))
        {
            var sql = @"select * from dmb002 where cocode = :cocode and empno = :empno and status = 'N' and form_role is not null ";
            var sqlParams = new
            {
                cocode = cocode,
                empno = empno
            };
            return ee.ExecuteDataTable(sql, sqlParams).Rows.Count > 0;
        }
    }
    public DataTable GetDHR623Rewards(string year, string helf, string cocode, string empno)
    {
        using (var ee = GetExecutionEngineByCococde(cocode))
        {
            var sql = @"select * from frm048_dhr623_rewards where year = :year and helf = :helf and empno = :empno";
            var sqlParams = new
            {
                year = year,
                helf = helf,
                cocode = cocode,
                empno = empno
            };
            return ee.ExecuteDataTable(sql, sqlParams);
        }
    }
    public DataTable GetDHR624AttendRecords(string year, string helf, string cocode, string empno)
    {
        using (var ee = GetExecutionEngineByCococde(cocode))
        {
            var sql = @"select * from frm048_dhr624_attendrecords  where year = :year and helf = :helf and empno = :empno";
            var sqlParams = new
            {
                year = year,
                helf = helf,
                cocode = cocode,
                empno = empno
            };
            return ee.ExecuteDataTable(sql, sqlParams);
        }
    }
}