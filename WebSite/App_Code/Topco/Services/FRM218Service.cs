using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;

/// <summary>
/// FRM218Service 的摘要描述
/// </summary>
public class FRM218Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "218";

    public FRM218Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }
    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationA(Form218Data formData)
    {
        var bpChainId = "supers-6";
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    /// <summary>
    /// 取得相關會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationB(Form218Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }

    /// <summary>
    /// 取得人員資料
    /// </summary>
    /// <returns>人員資料</returns>
    public DataTable GetEmp(string cocode)
    {
        var sql = string.Format(@"
    SELECT empno, empnamec 
    FROM dcd003$master
    WHERE cocode = '{0}'
        AND estatus <> '3' 
        AND (quitdate IS NULL OR quitdate >= TO_CHAR(LAST_DAY(ADD_MONTHS(SYSDATE, -2)) + 1, 'yyyyMMdd'))
    ORDER BY empno
", cocode);

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            return ee.ExecuteDataTable(sql);
        }
    }
    /// <summary>
    /// 取得部門資料
    /// </summary>
    /// <returns>部門資料</returns>
    public DataTable GetDept(string cocode)
    {
        var sql = string.Format(@"
    select deptno,deptabbv from dcd002$master
    WHERE cocode = '{0}' AND status='1'
    ORDER BY deptno
", cocode);


        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            return ee.ExecuteDataTable(sql);
        }
    }

    //綁定系統種類
    public DataTable GetMailType(IExecutionEngine ee)
    {
        var sql = string.Format(@"
                        SELECT TYPEID, TYPETEXT FROM FRM218_R1
WHERE (GETDATE() BETWEEN STARTDATE AND ENDDATE) OR (ENDDATE IS NULL AND GETDATE() > STARTDATE)
ORDER BY SORTNO
");

        return ee.ExecuteDataTable(sql);

    }



    //檢查申請人員是否有使用下載和匯入功能權限
    public bool GetCreatEmp(string cocode, string empno, string DEPTNO)
    {

        var result = false;
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                                   SELECT XStatus FROM FRM218_R3 
                               WHERE (COCODE = '{0}' AND EMPNO = '{1}') OR (COCODE = '{0}' AND DEPTNO = '{2}' AND NULLIF(EMPNO, '') IS NULL)
        ", cocode, empno, DEPTNO);

            var dt = ee.ExecuteDataTable(sql);
            if (dt.Rows.Count > 0)
            {
                result = true;
            }
        }
        return result;
    }

    /// <summary>
    /// 取得排除部門的選項資料
    /// </summary>
    /// <returns></returns>
    public DataTable GetExcludeDeptData(string cocode)
    {
        var sql = string.Format(@"
    SELECT m1.deptno, m1.deptabbv, m2.empno, m2.empnamec
    FROM dcd002 m1
    JOIN dcd003 m2 ON m1.deptno = m2.deptno
    WHERE m1.cocode = '{0}' 
      AND m1.status = '1'
      AND m2.cocode = '{0}' 
      AND (m2.estatus <> '3' 
           OR (m2.estatus = '3' AND m2.hiredate >= TO_CHAR(LAST_DAY(ADD_MONTHS(SYSDATE, -1)), 'yyyyMMdd'))
          )
      AND (m2.quitdate IS NULL OR m2.quitdate >= TO_CHAR(LAST_DAY(ADD_MONTHS(SYSDATE, -2)) + 1, 'yyyyMMdd'))

    ORDER BY m1.deptno, m2.empno
    ", cocode);

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString,cocode))
        {
            return ee.ExecuteDataTable(sql);
        }
    }



    //    public DataTable GetExcludeDeptData(string cocode)
    //    {
    //        var sql = string.Format(@"
    //    SELECT m1.deptno, m1.deptabbv, m2.empno, m2.empnamec
    //FROM dcd002$master m1
    //JOIN dcd003$master m2 ON m1.deptno = m2.deptno
    //WHERE m1.cocode = '{0}' AND m1.status = '1'
    //    AND m2.cocode = '{0}' AND m2.estatus <> '3' 
    //    AND (m2.quitdate IS NULL OR m2.quitdate >= TO_CHAR(LAST_DAY(ADD_MONTHS(SYSDATE, -2)) + 1, 'yyyyMMdd'))
    //    ORDER BY m1.deptno
    //", cocode);

    //        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
    //        {
    //            return ee.ExecuteDataTable(sql);
    //        }
    //    }
    /// <summary>
    /// 取得排除部門的選項資料
    /// </summary>
    /// <returns></returns>
    public DataTable GetExcludeDeptDataTEST()
    {
        var sql = @"
            select m1.cocode,m1.coabbv,m2.deptno,m2.deptabbv,m1.coabbv ||'(' || m1.cocode||')' || m2.deptabbv || '('||m2.deptno||')' as text
            from dcd001$master m1
            inner join dcd002$master m2 on m1.cocode = m2.cocode 
            where m1.eip_active = 'Y' and m2.status = '1' and m2.pdeptno is not null
            order by m2.cocode,m2.deptno
        ";
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            return ee.ExecuteDataTable(sql);
        }
    }

    public string GetRemitEmpName(string empno, string cocode)//撈姓名
    {
        //        var sql = string.Format(@"
        //    SELECT empnamec
        //    FROM d003
        //    WHERE estatus <> '3' 
        //        AND (quitdate IS NULL OR TO_DATE(quitdate, 'YYYYMMDD') >= ADD_MONTHS(SYSDATE, -2))
        //        AND empno = '{0}' 
        //        AND cocode = '{1}'
        //", empno, cocode);


        var sql = string.Format(@"
        SELECT m2.empnamec
        FROM dcd002 m1
        JOIN dcd003 m2 ON m1.deptno = m2.deptno
        WHERE m1.status = '1' 
          AND m1.cocode = '{0}'
          AND m2.cocode = '{0}'
          AND m2.empno = '{1}'
          AND (m2.estatus <> '3' 
               OR (m2.estatus = '3' AND m2.hiredate >= TO_CHAR(LAST_DAY(ADD_MONTHS(SYSDATE, -1)), 'yyyyMMdd'))
              )
          AND (m2.quitdate IS NULL OR m2.quitdate >= TO_CHAR(LAST_DAY(ADD_MONTHS(SYSDATE, -2)) + 1, 'yyyyMMdd'))
    ", cocode, empno);

        //using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        //using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {
            //var result = ee.ExecuteScalar(sql);
            //return result.ToString();
            try
            {
                var result = ee.ExecuteScalar(sql);
                if (result != null)
                {
                    return result.ToString();
                }
                else
                {
                    // 输出调试信息或记录日志，以便检查为什么结果为 null
                    Console.WriteLine("Result is null");
                    return null; // 或者返回适当的默认值
                }
            }
            catch (Exception ex)
            {
                // 输出异常信息，以便调试
                //Console.WriteLine($"Exception: {ex.Message}");
                return null; // 或者返回适当的默认值
            }

        }

    }
    public string GetRemitDept(string deptno, string cocode)
    {
        var sql = string.Format(@"
        SELECT m1.deptabbv
        FROM dcd002 m1
        JOIN dcd003 m2 ON m1.deptno = m2.deptno
        WHERE m1.status = '1' 
          AND m1.deptno = '{0}' 
          AND m1.cocode = '{1}'
          AND m2.cocode = '{1}' 
          AND (m2.estatus <> '3' 
               OR (m2.estatus = '3' AND m2.hiredate >= TO_CHAR(LAST_DAY(ADD_MONTHS(SYSDATE, -1)), 'yyyyMMdd'))
              )
          AND (m2.quitdate IS NULL OR m2.quitdate >= TO_CHAR(LAST_DAY(ADD_MONTHS(SYSDATE, -2)) + 1, 'yyyyMMdd'))
    ", deptno, cocode);

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {
            var result = ee.ExecuteScalar(sql);

            // 檢查查詢結果是否為 null
            if (result != null)
            {
                return result.ToString();
            }
            else
            {
                // 查詢沒有返回結果，這裡返回空字符串
                return "";
            }
        }
    }

    //public string GetRemitDept(string deptno, string cocode)
    //{
    //    var sql = string.Format(@"
    //                select deptabbv
    //                from dcd002
    //                where status='1' and deptno='{0}' and cocode='{1}'
    //            ", deptno, cocode);

    //    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
    //    {
    //        var result = ee.ExecuteScalar(sql);

    //        // 检查查询结果是否为null
    //        if (result != null)
    //        {
    //            return result.ToString();
    //        }
    //        else
    //        {
    //            // 查询没有返回结果，可以返回一个默认值或者抛出异常，具体根据业务需求而定
    //            // 这里示范返回空字符串
    //            return "";
    //        }
    //    }
    //}

}