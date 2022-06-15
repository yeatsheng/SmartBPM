using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Topco.DAL.Services.DB;

namespace Topco.Process
{
    public class BizDCD
    {
        private static readonly IDbService _dbSrv = new DbAPService();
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

                if (total != null && int.TryParse(total.ToString(),out var count))
                {
                    return count > 0;
                }

                return false;
            }
        }
    }
}
