using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;

/// <summary>
/// BizDCD 的摘要描述
/// </summary>
public class BizDCD : IBizDCD
{
    private static readonly IDbService _dbSrv = new DbService();

    public bool GetTT_CocodeScope(string cocode)
    {
        var reader = new AppSettingsReader();
        var TT_CocodeScope = (string)reader.GetValue("TT_CocodeScope", typeof(string));
        var TT_CocodeScopeList = TT_CocodeScope.Split(',');

        if (string.IsNullOrEmpty(cocode) || string.IsNullOrEmpty(TT_CocodeScope))
        {
            return false;
        }

        return TT_CocodeScopeList.Contains(cocode);
    }

    public static bool Is00G00Emp(string empno)
    {
        var sql = @"
                select count(*) as total
                from
                ( 
                  select empno,empnamec,deptno,hiredate from dcd003 where cocode='A' and quitdate is null
                  and deptno in ( 
                    select deptno from dcd002 where cocode='A' and pdeptno='00G00' 
                    union 
                    select deptno from dcd002 where cocode='A' and pdeptno in (select deptno from dcd002 where cocode='A' and pdeptno='00G00')
                  ) 
                  union 
                  select empno,empnamec,deptno,hiredate from dcd003 where cocode='A' and quitdate is null and deptno='00234' and PRACTICE_COCODE in ('J07','J10','J17') 
                  union 
                  select empno,empnamec,deptno,hiredate from dcd003 where cocode='A' and quitdate is null and deptno='00G00' 
                ) M 
                where empno=:empno
                order by deptno, empno
            ";
        var sqlParams = new
        {
            empno = empno
        };
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.UMDBConnString))
        {
            var total = ee.ExecuteScalar(sql, sqlParams);
            var result = false;
            var count = 0;

            if (total != null && int.TryParse(total.ToString(), out count))
            {
                return count > 0;
            }

            return false;
        }
    }
}