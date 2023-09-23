using BPM.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Reflection.Emit;
using System.Text;
using System.Web;
using System.Windows.Forms;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;

/// <summary>
/// FRM056Service 的摘要描述
/// </summary>
public class FRM056Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "056";
    public FRM056Service(IDbService dbSrv)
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
    public string GetAllUsersInStationA(Form056Data formData)
    {
        var nextUsers = "";
        var ccodeValue = formData.APP_EFORM_COMMON.Cocode;
        var ApplyDeptNOVal = formData.APP_EFORM_COMMON.ApplyDeptNO;
        string dclass_str = formData.APP_EFORM_COMMON.Dclass;

        var dclass_int = 0;
        int.TryParse(dclass_str, out dclass_int);

        var bpChainId = "supers-1";
        var HRAssist1 = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "HR_Assist1"); //人事承辦
        var isHR = GetHRDEPT(formData.APP_EFORM_COMMON.ApplyEmpNo);
        var deptno = isHR ? GetDeptNo(formData.APP_EFORM_COMMON.Cocode, HRAssist1) : formData.APP_EFORM_COMMON.ApplyDeptNO;
        var empno = isHR ? HRAssist1 : formData.APP_EFORM_COMMON.ApplyEmpNo;


        if (formData.APP_EFORM_COMMON.Cocode == "H") bpChainId = "supers-3";

        //if (deptno == "00231" || deptno == "00232")
        if (deptno.StartsWith("0023"))
        {
            nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, "supers-1", deptno, empno);
            if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
            return nextUsers;
        }

        nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, deptno, empno);
        if (!ccodeValue.StartsWith("X") && !ccodeValue.StartsWith("T") && !ccodeValue.StartsWith("Z") && !ccodeValue.StartsWith("G"))
        {
            if (dclass_int < 6)
            {
                var directLeader = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, "supers-6", formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
                var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman");

                //直屬主管非集董但簽核歷程有集董，則移除集董
                if (!directLeader.Contains(groupChairman) && nextUsers.Contains(groupChairman))
                {
                    nextUsers = string.Join(";", nextUsers.Split(';').Where(x => x != groupChairman));
                }

            }
        }
        return nextUsers;
    }

    //    public DataTable GetApplyProve()
    //    {

    //        var sql = string.Format(@"
    //                        select d002.deptabbv,d002.deptno,d003.empnamec,d003.empno,d003.ext_no,d003.birthday,d003.birthplace,d003.EMPID,d003.dutyscript,d003.hiredate,d003.quitdate
    //                        from dcd003$master d003
    //inner join dcd002$master d002 on d002.status ='1' and d002.cocode = d003.cocode and d002.deptno = d003.deptno
    //                              where estatus = '1' and quitdate is null 
    //                       order by d003.cocode,d003.deptno,d003.empno
    //        ");
    //        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
    //        {
    //            return ee.ExecuteDataTable(sql);
    //        }
    //    }


    public DataTable GetApplyProve(string cocode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = @" SELECT C.COABBV, E.DEPTNO, D.DEPTABBV, E.EMPNO, E.EMPNAMEC, E.BIRTHDAY, E.BIRTHPLACE, E.EMPID, E.DCLASS, E.DUTYSCRIPT, 
E.GRP_HIREDATE, E.HIREDATE , ROUND((SYSDATE-(TO_DATE(E.HIREDATE,'yyyymmdd')-SLOSRV))/365) AS GRP_WORKYEARS, E.QUITDATE, 
E.PRACTICE_COCODE, E.PRACTICE_DEPTNO 
FROM DCD003$MASTER E 
INNER JOIN DCD001$MASTER C ON E.COCODE=C.COCODE 
INNER JOIN DCD002$MASTER D ON E.COCODE=D.COCODE AND E.DEPTNO=D.DEPTNO 
WHERE E.COCODE=:COCODE AND E.ESTATUS <> '3' 
ORDER BY E.QUITDATE DESC, E.XDATE DESC, E.XTIME DESC


";
            var sqlParams = new
            {
                cocode = cocode
            };
            return ee.ExecuteDataTable(sql, sqlParams);
        }
    }
    public string GetEndServiceDate(string empno)//撈離職日
    {
        var sql = string.Format(@"
                        select d002.deptabbv,d002.deptno,d003.empnamec,d003.empno,d003.ext_no,d003.birthday,d003.birthplace,d003.EMPID,d003.dutyscript,d003.hiredate,d003.quitdate
                        from dcd003$master d003　
                          inner join dcd002$master d002 on d002.status ='1' and d002.cocode = d003.cocode and d002.deptno = d003.deptno　
                              where estatus <> '3' and quitdate is null and empno='{0}'
                       order by d003.cocode,d003.deptno,d003.empno
        ", empno);


        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var result = ee.ExecuteScalar(sql);
            return result.ToString();
        }

    }
    public bool GetHRDEPT(string empno)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = string.Format(@"
                        SELECT empno, empnamec 
                        from dcd003$master d003　
                          WHERE cocode IN ('A') 
                              AND deptno LIKE '0023_'
                       AND empno = '{0}' 
        ", empno);

            return ee.ExecuteDataTable(sql).Rows.Count > 0;
        }
    }

    public DataTable GetALLHR(string empno)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = @" SELECT empno from dcd003$master WHERE cocode = 'A' and deptno like '0023%' and quitdate is NULL";
            var sqlParams = new
            {
                empno = empno
            };
            return ee.ExecuteDataTable(sql, sqlParams);
        }
    }
    public string GetALLHRAsString(string empnoToCompare)
    {
        var dataTable = GetALLHR(empnoToCompare); // 假設 GetALLHR 方法返回一個 DataTable

        foreach (DataRow row in dataTable.Rows)
        {
            string empnoInDataTable = row["empno"].ToString();

            if (empnoInDataTable == empnoToCompare)
            {
                return "Y"; // 如果有相同的，立即返回 'Y'
            }
        }

        return "N";
    }

    //起始籍貫
    public string GetBirthPlace(string empno)
    {
        var sql = string.Format(@"
                        select d003.birthplace from dcd003$master d003 where d003.empno='{0}'
        ", empno);
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var result = ee.ExecuteScalar(sql);
            return result.ToString();
        }
    }


    public string GetEMPID(string empno)
    {
        var sql = string.Format(@"
                    select d003.empid from dcd003$master d003 where d003.empno='{0}'
    ", empno);
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            try
            {
                var result = ee.ExecuteScalar(sql);
                if (result != null)
                {
                    return result.ToString();
                }
                else
                {
                    return string.Empty;
                }
            }
            catch (Exception ex)
            {
                Console.WriteLine("Error executing query: " + ex.Message);
                return string.Empty; // 或者回傳自訂值，視情況而定。
            }
        }
    }

    public DataTable GetCorporation(List<string> cocodes)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString))
        {
            var sql = "select cocode, coabbv from dcd001$master where eip_active = 'Y' order by cocode";
            if (!cocodes.Contains("*")) sql = string.Format("select cocode, coabbv from dcd001$master where eip_active = 'Y' and cocode in ('{0}') order by cocode", string.Join("', '", cocodes));
            return ee.ExecuteDataTable(sql, null);
        }
    }
    public DataTable GetComputers(string cocode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = "select distinct Category, Value, Text, Sort from FRM205_R4 where cocode in (@cocode, '*') order by Sort";
            var sqlParams = new
            {
                cocode = cocode
            };
            return ee.ExecuteDataTable(sql, sqlParams);
        }
    }
    public DataTable GetDeptList(string cocode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = @" SELECT DEPTNO, DEPTNO || DEPTABBV AS DEPTABBV FROM DCD002$MASTER WHERE COCODE=:COCODE AND STATUS='1' ORDER BY DEPTNO";
            var sqlParams = new
            {
                cocode = cocode
            };
            return ee.ExecuteDataTable(sql, sqlParams);
        }
    }

    public string GetDeptNo(string cocode, string empno)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = string.Format(@"select deptno from dcd003$master where cocode=:cocode and empno=:empno");
            var sqlParams = new { cocode = cocode, empno = empno };
            var result = ee.ExecuteScalar(sql, sqlParams);
            return Convert.ToString(ee.ExecuteScalar(sql, sqlParams));
        }
    }

    public DataTable GetResignedPersonnelList(string cocode)//離職
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {

            var sql = @" SELECT C.COABBV, E.DEPTNO, D.DEPTABBV, E.EMPNO, E.EMPNAMEC, E.BIRTHDAY, E.BIRTHPLACE, E.EMPID, E.DCLASS, E.DUTYSCRIPT, 
                        E.GRP_HIREDATE, E.HIREDATE , ROUND((SYSDATE-(TO_DATE(E.HIREDATE,'yyyymmdd')-SLOSRV))/365) AS GRP_WORKYEARS, E.QUITDATE, 
                        E.PRACTICE_COCODE, E.PRACTICE_DEPTNO 
                        FROM DCD003$MASTER E 
                        INNER JOIN DCD001$MASTER C ON E.COCODE=C.COCODE 
                        INNER JOIN DCD002$MASTER D ON E.COCODE=D.COCODE AND E.DEPTNO=D.DEPTNO 
                        WHERE E.COCODE=:COCODE AND E.ESTATUS <> '3' AND E.QUITDATE IS NOT NULL
                        ORDER BY E.QUITDATE DESC, E.XDATE DESC, E.XTIME DESC


";

            var sqlParams = new
            {
                cocode = cocode
            };

            return ee.ExecuteDataTable(sql, sqlParams); ;
        }
    }
    public DataTable GetStartServiceEmpnoList(string cocode)//在職
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = @" SELECT C.COABBV, E.DEPTNO, D.DEPTABBV, E.EMPNO, E.EMPNAMEC, E.BIRTHDAY, E.BIRTHPLACE, E.EMPID, E.DCLASS, E.DUTYSCRIPT, 
                    E.GRP_HIREDATE, E.HIREDATE , ROUND((SYSDATE-(TO_DATE(E.HIREDATE,'yyyymmdd')-SLOSRV))/365) AS GRP_WORKYEARS, E.QUITDATE, 
                    E.PRACTICE_COCODE, E.PRACTICE_DEPTNO 
                    FROM DCD003$MASTER E 
                    INNER JOIN DCD001$MASTER C ON E.COCODE=C.COCODE 
                    INNER JOIN DCD002$MASTER D ON E.COCODE=D.COCODE AND E.DEPTNO=D.DEPTNO 
                    WHERE E.COCODE=:COCODE AND E.ESTATUS <> '3' AND E.QUITDATE IS NULL
                    ORDER BY E.QUITDATE DESC, E.XDATE DESC, E.XTIME DESC


";

            var sqlParams = new
            {
                cocode = cocode
            };

            return ee.ExecuteDataTable(sql, sqlParams); ;
        }
    }
}