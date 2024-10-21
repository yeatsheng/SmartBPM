using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Extends;

/// <summary>
/// SelectCoSignService 的摘要描述
/// </summary>
public class SelectCoSignService
{
    private readonly IDbService _dbSrv;

    public SelectCoSignService()
    {
        _dbSrv = new DbService();
    }
    public SelectCoSignService(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
    }

    public DataTable GetCoSigns(string cocode)
    {
        return GetCoSigns(cocode, null).ToDataTable();
    }

    public IEnumerable<CoSignEmpModel> GetCoSigns(string cocode, List<string> empnos)
    {
        var result = new List<CoSignEmpModel>();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var data = ee.Query<CoSignEmpModel>(GetCoSignSQL(cocode, empnos));

            if (empnos == null) return data;

            foreach (var empno in empnos)
            {
                var matchEmpno = data.FirstOrDefault(x => x.empno == empno);
                if(matchEmpno == null) continue;
                result.Add(matchEmpno);
            }
        }

        return result;
    }

    private string GetCoSignSQL(string cocode, List<string> filterEmpnos = null)
    {
        var settings = GetSettingData(cocode);
        var excludeEmpnos = settings.Where(x=> !string.IsNullOrEmpty(x.EmpNoExclude)).Select(x => string.Format("'{0}'", x.EmpNoExclude)).ToList();
        var includeEmpnos = settings.Where(x => !string.IsNullOrEmpty(x.EmpNoInclude)).Select(x => string.Format("'{0}'", x.EmpNoInclude)).ToList();
        var excludeSQL = excludeEmpnos.Any() ? string.Format("where empno not in ({0})", string.Join(",", excludeEmpnos)) : "where 1=1";
        var includeSQL = includeEmpnos.Any() ? string.Format("where empno in ({0})", string.Join(",", includeEmpnos)) : "where 1<>1";

        var baseSql = @"
            select distinct empno,empnamec,empnamee
            from dcd003$master a
            inner join dcd001$master b on a.cocode=b.cocode
            where a.cocode not in ('C') and b.eip_active='Y' and a.quitdate is null and a.estatus in ('1','2')
        ";

        if (filterEmpnos != null && filterEmpnos.Any())
        {
            baseSql += string.Format(" and Instr('{0}',empno) > 0 ", string.Join(",", filterEmpnos));
        }

        var sql = string.Format(@"
            select *
            from (
                with base as (
                    {0}
                )
                select * from base e {1}
                union 
                select * from base c {2}
            ) t
        ", baseSql, excludeSQL, includeSQL);

        return sql;
    }

    private IEnumerable<CoSignSettingModel> GetSettingData(string cocode)
    {
        var sql = @"
            select EmpNoExclude,EmpNoInclude 
            from APP_COSIGN
            where (StartDateTime is null or StartDateTime <= convert(datetime,convert(varchar,GETDATE(),112)))
             and (StopDateTime is null or StopDateTime >= convert(datetime,convert(varchar,GETDATE(),112)))
             and ISNULL(cocode,@cocode) = @cocode
        ";
        var sqlParams = new { cocode = cocode };

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.SYSDBConnString))
        {
            return ee.Query<CoSignSettingModel>(sql, sqlParams);
        }
    }
}