using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Text;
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
    //判斷申請人是否為國際管理部同仁
    /// <summary>
    /// 判斷申請人是否為國際管理部同仁
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="empno"></param>
    /// <returns></returns>
    public static bool IsEligibleEmpNo(string cocode, string empno)
    {
        DataTable dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {
            try
            {
                var sqlParams = new { CoCode = cocode, EmpNo = empno };
                string sql = string.Format(@"select cocode, empno, empnamec, location, quitdate, estatus 
                             from dcd003 
                             where cocode=:CoCode and empno=:EmpNo and empno not like 'T%' and empno not like 'A%' 
                             and estatus <> '3' and (quitdate='' or quitdate is null)");
                dt = ee.ExecuteDataTable(sql, sqlParams);

                if (dt != null && dt.Rows.Count > 0)
                {
                    return true;
                }
            }
            catch (Exception EX)
            {
                throw new Exception(EX.Message);
            }
            return false;
        }
    }


    /// <summary>
    /// 取得主要公司別清單
    /// </summary>
    /// <param name="empno"></param>
    /// <returns></returns>
    public static string GetParentCocode(string empno)
    {
        if (!string.IsNullOrEmpty(empno))
        {
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
            {
                var sqlParams = new { EmpNo = empno };
                string sql = string.Format(@"select cocode from groupmember where empno =:EmpNo");
                return ee.ExecuteScalar(sql, sqlParams) as string;
            }
        }
        return null;
    }

    /// <summary>
    /// 依deptno抓部門主管dcd002.leader
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="deptno"></param>
    /// <returns></returns>
    public static string GetLeaderByDeptno(string cocode, string deptno)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sqlParams = new { CoCode = cocode, DeptNo = deptno };
            string sql = string.Format(@"select leader from dcd002$master where cocode=:CoCode and deptno=:DeptNo");
            object value = ee.ExecuteScalar(sql, sqlParams);
            return value == null || value is DBNull ? string.Empty : value.ToString();
        }

    }
    /// <summary>
    /// 取得申請人服務公司別
    /// </summary>
    /// <param name="Cocode"></param>
    /// <param name="EmpNo"></param>
    /// <returns></returns>
    public static DataTable GetServiceCoCode(string Cocode,string EmpNo)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sqlParams = new { CoCode = Cocode, EmpNo = EmpNo };
            string sql = string.Format(@"SELECT practice_cocode FROM dcd003$master WHERE cocode=:CoCode AND empno=:EmpNo");
            var dt = ee.ExecuteDataTable(sql, sqlParams);
            return dt;
        }
    }
}