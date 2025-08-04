using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using Oracle.ManagedDataAccess.Client;
using Topco.Utility.Services;
using System.Net;
using System.Text;
using System.Text.RegularExpressions;
using System.IO;
using Newtonsoft.Json;
using System.Diagnostics;
using Newtonsoft.Json.Linq;

/// <summary>
/// FRM014Service 的摘要描述
/// </summary>
public class FRM014Service
{
    private readonly IDbService _dbSrv;
    private readonly ILogService _logSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "014";

    public FRM014Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _logSrv = new LogService();
        _procSrv = new ProcessService();
    }

    //public DataTable GetDeptData(string cocode)//需求部門
    //{
    //    DataTable dt = new DataTable();
    //    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
    //    {
    //        var sqlParams = new { CoCode = cocode };
    //        var sql = string.Format(@"
    //                      select a.cocode, a.deptno, a.deptabbv, a.leader, b.EMPNAMEC as leaderName, a.c_deptno, a.g_deptno,
    //                              (case when a.cocode in ('T', 'Z', 'M', 'H', 'K', 'P', 'L') then to_char(a.cocode || '0000')
    //                                  when substr(a.g_deptno, 1, 2) = '00' then 'A0000'
    //                                  else nvl(to_char(c.deptno), '') end) || ' ' ||
    //                              (case when a.cocode in ('T', 'Z', 'M', 'H', 'K', 'P', 'L', 'J07') then to_char(d.coabbv)
    //                                  when substr(a.g_deptno, 1, 2) = '00' then '幕僚'
    //                                  else nvl(to_char(c.deptabbv), '') end) || ' ' || a.deptno || ' ' || a.deptabbv as newFiled,
    //                              (case when a.cocode in ('T', 'Z', 'M', 'H', 'K', 'P', 'L') then to_char(a.cocode || '0000')
    //                                  when substr(a.g_deptno, 1, 2) = '00' then 'A0000'
    //                                  else nvl(to_char(c.deptno), '') end) as GroupNo,
    //                              (case when a.cocode in ('T', 'Z', 'M', 'H', 'K', 'P', 'L', 'J07') then to_char(d.coabbv)
    //                                  when substr(a.g_deptno, 1, 2) = '00' then '幕僚'
    //                                  else nvl(to_char(c.deptabbv), '') end) as GroupName
    //                     from dcd002$master a
    //                     inner join dcd003$master b on a.cocode = b.cocode and a.leader = b.EMPNO
    //                     inner join dcd001$master d on a.cocode = d.cocode 
    //                     left join 
    //                     (
    //                        select deptno, deptabbv from dcd002$master
    //                        where dept_level  = '1' and status = '1' and cocode = :CoCode
    //                     ) c on substr(c.deptno, 1, 2) = substr(a.g_deptno, 1, 2)
    //                     where a.cocode = :CoCode and a.status = '1' and a.deptno <> '00000'   
    //                     order by a.g_deptno");
    //        dt = ee.ExecuteDataTable(sql, sqlParams);
    //    }

    //    return dt;
    //}



    //public DataTable GetDeptData(string cocode)
    //{
    //    DataTable dt = new DataTable();
    //    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
    //    {
    //        var sqlParams = new { CoCode = cocode };
    //        var sqla = @"
    //        select deptno, deptabbv, 
    //               deptno || ' ' || deptabbv as CombinedField
    //        from dcd002$master
    //        where cocode = :CoCode and status = '1'
    //        order by deptno";
    //        dt = ee.ExecuteDataTable(sqla, sqlParams);
    //    }
    //    return dt;
    //}


    /// <summary>
    /// 取得招募人員
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns> 
    public DataTable GetOD(string cocode, string empno)
    {
        string sql = "";
        if (cocode == "H" || cocode == "H01")
        {
            string HR_Assist = _procSrv.GetBPRoleUser(cocode, "HR_Assist2");
            string H_HRAssist = _procSrv.GetBPRoleUser("H", "HR_Assist2");
            string HRList = "'" + H_HRAssist + "'";
            if (DateTime.Compare(DateTime.Now, Convert.ToDateTime("2021/09/01")) >= 0)
            {
                HRList = "'" + H_HRAssist + "','02050'";
            }

            sql = string.Format(@"
            select distinct cocode, empno, empnamec, empno || ' ' || empnamec as empno_empnamec, empnamee 
            from dcd003$master 
            where cocode = 'A' 
            and quitdate is null 
            and estatus <> '3' 
            and empno in ({0}) 
            order by empno", HRList);
        }
        else if (cocode == "X" || cocode == "J23" || cocode == "J21")
        {
            string HR_Assist = _procSrv.GetBPRoleUser(cocode, "HR_Assist2");
            sql = string.Format(@"
            select distinct cocode, empno, empnamec, empno || ' ' || empnamec as empno_empnamec, empnamee 
            from dcd003$master 
            where cocode = '{0}'  
            and quitdate is null
            and empno = '{1}'", cocode, HR_Assist);
        }
        else if (cocode == "J25")
        {
            string HR_Assist = _procSrv.GetBPRoleUser(cocode, "HR_Assist2");
            sql = string.Format(@"
            select distinct cocode, empno, empnamec, empno || ' ' || empnamec as empno_empnamec, empnamee 
            from dcd003$master 
            where cocode = '{0}'  
            and quitdate is null
            and empno = '{1}' or empno = '{2}'", cocode, empno, HR_Assist);

        }
        else
        {
            string OOODOHRAssist = _procSrv.GetBPRoleUser("A", "000D0_HRAssist");
            string HR_Assist = _procSrv.GetBPRoleUser(cocode, "HR_Assist2");
            string H_HRAssist = _procSrv.GetBPRoleUser("H", "HR_Assist2");
            string HRList = "'" + H_HRAssist + "'";
            if (DateTime.Compare(DateTime.Now, Convert.ToDateTime("2021/09/01")) >= 0)
            {
                HRList = "'" + H_HRAssist + "','02050'";
            }

            // 動態取得 DeptNo
            string deptnoSql = "SELECT DeptNo FROM FRM014_R4 WHERE State ='Y' AND Cocode ='*' AND DeptType ='HR'";
            List<string> deptNos = new List<string>();
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
            {
                var deptNoTable = ee.ExecuteDataTable(deptnoSql);
                foreach (DataRow row in deptNoTable.Rows)
                {
                    deptNos.Add("'" + row["DeptNo"].ToString() + "'");
                }
            }

            // 組合部門條件字串
            string deptNoCondition = string.Join(",", deptNos);
            sql = string.Format(@"
        SELECT DISTINCT cocode, empno, empnamec, empno || ' ' || empnamec AS empno_empnamec, empnamee 
        FROM (
            SELECT cocode, empno, empnamec, empnamee 
            FROM dcd003$master 
            WHERE cocode = 'A' AND quitdate IS NULL AND estatus <> '3' 
            AND deptno IN ({0}) 
            --AND empno NOT IN ({1})
AND empno NOT IN ({3})
            UNION
            SELECT cocode, empno, empnamec, empnamee 
            FROM dcd003$master 
            WHERE cocode = 'A' AND empno = '{2}' AND quitdate IS NULL AND estatus <> '3'
        )
        ORDER BY empno",
        deptNoCondition, empno, OOODOHRAssist, HRList);

            //            sql = string.Format(@"
            //            select distinct cocode, empno, empnamec, empno || ' ' || empnamec as empno_empnamec, empnamee 
            //            from (select cocode, empno, empnamec, empnamee from dcd003$master 
            //where cocode='A' and quitdate is null and estatus <> '3' 
            //--and deptno in ('00230','00231','00232','00233') 
            //and deptno in ('00230','00231','00232','00233') 
            //and empno not in '{0}'
            //  union
            //select cocode, empno, empnamec, empnamee from dcd003$master where cocode = 'A' and empno = '{1}' and quitdate is null and estatus <> '3')
            //order by empno
            //", empno, OOODOHRAssist);

        }

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            return ee.ExecuteDataTable(sql);
        }
    }


    /// <summary>
    /// 取得需求部門資訊
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns> 
    public DataTable GetDeptData(string cocode)
    {
        DataTable dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            string sqla;
            Dictionary<string, string> deptnoMapping = new Dictionary<string, string>
            {
                { "M", "06100" },
                { "H", "06200" },
                { "K", "06300" },
                { "P", "06400" },
                { "L", "06500" },
                { "R", "06600" }
            };

            if (deptnoMapping.ContainsKey(cocode))
            {
                string deptno = deptnoMapping[cocode];

                sqla = @"
            select :DeptNo deptno, b.coabbv as deptabbv, 
                   :DeptNo || ' ' || b.coabbv as CombinedField, 
                   b.coabbv as deptnamec 
            from dcd002$master a 
            inner join dcd001$master b on a.cocode = b.cocode 
            where a.cocode = :CoCode and rownum = 1";

                var sqlParams = new { DeptNo = deptno, CoCode = cocode };
                Console.WriteLine("Executing SQL: " + sqla); // 檢查 SQL 查詢語句
                dt = ee.ExecuteDataTable(sqla, sqlParams);
            }
            else
            {
                sqla = @"
            select deptno, deptabbv, 
                   deptno || ' ' || deptabbv as CombinedField
            from dcd002$master
            where cocode = :CoCode and status = '1'
            order by deptno";
                dt = ee.ExecuteDataTable(sqla, new { CoCode = cocode });
            }
        }

        return dt;
    }


    //public DataTable GetDeptData(string cocode)
    //{
    //    DataTable dt = new DataTable();
    //    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
    //    {
    //        string sqla;

    //        // 檢查是否符合指定公司別
    //        if (new[] { "M", "H", "K", "P", "L", "R" }.Contains(cocode))
    //        {
    //            // 使用指定的部門號碼進行查詢
    //            var deptnos = new[] { "06100", "06200", "06300", "06400", "06500", "06600" };

    //            foreach (var deptno in deptnos)
    //            {
    //                sqla = @"
    //            select :DeptNo deptno, b.coabbv as deptabbv, 
    //                   :DeptNo || ' ' || b.coabbv as CombinedField, 
    //                   b.coabbv as deptnamec 
    //            from dcd002$master a 
    //            inner join dcd001$master b on a.cocode = b.cocode 
    //            where a.cocode = :CoCode and rownum = 1";

    //                var sqlParams = new { DeptNo = deptno, CoCode = cocode };
    //                Console.WriteLine("Executing SQL: " + sqla); // 輸出查詢語句以檢查
    //                DataTable tempDt = ee.ExecuteDataTable(sqla, sqlParams);
    //                dt.Merge(tempDt);
    //            }
    //        }
    //        else
    //        {
    //            // 如果不符合指定公司別，使用常規查詢
    //            sqla = @"
    //            select deptno, deptabbv, 
    //                   deptno || ' ' || deptabbv as CombinedField
    //            from dcd002$master
    //            where cocode = :CoCode and status = '1'
    //            order by deptno";
    //            dt = ee.ExecuteDataTable(sqla, new { CoCode = cocode });
    //        }
    //    }

    //    return dt;
    //}


    //取得內部職稱資料清單:公司別(T、Z)SQL
    public DataTable GetR2TYPE(string cocode)//改成取得A、B..
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                                select* from FRM014_R2 where cocode = '{0}'
        ", cocode);

            return ee.ExecuteDataTable(sql);

        }

    }
    //取得內部職稱資料清單:公司別非(T、Z)SQL
    public DataTable GetUseJobTypeToDutytype(string cocode,string duty_type)
    {
        //using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.UMDBConnString))
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {
            var sql = string.Format(@"
                        select dutyno,rank || '-' || dutyname as dutyname ,decode(duty_type,'1','A','2','B','3','C','4','D','5','E','') as duty_type,rank,duty_step 
 from dcd004 
 where cocode='{0}' and ducode='O' and isactive='1' 
 and decode(duty_type,'1','A','2','B','3','C','4','D','5','E','')='{1}' 
order by duty_type,dutyno 

", cocode, duty_type);

            return ee.ExecuteDataTable(sql);

        }

    }

    public DataTable GetR3TYPE(string cocode)//取得電腦技能
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                                select ComputerSkill from FRM014_R3 where cocode = '{0}'
        ", cocode);

            return ee.ExecuteDataTable(sql);

        }

    }
    //取得內部職稱
    public DataTable GetDutyScript(string cocode, string duty_type)
    {
        var sql = @"
        SELECT dutyno,
               rank || '-' || dutyname AS dutyname,
               DECODE(duty_type, '1', 'A', '2', 'B', '3', 'C', '4', 'D', '5', 'E', '') AS duty_type,
               rank,
               duty_step
        FROM dcd004
        WHERE cocode = :cocode
          AND ducode = 'O'
          AND isactive = '1'
          AND DECODE(duty_type, '1', 'A', '2', 'B', '3', 'C', '4', 'D', '5', 'E', '') = :duty_type
        ORDER BY duty_type, dutyno";

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.UMDBConnString))
        {
            var sqlParams = new[]
            {
            new OracleParameter("cocode", OracleDbType.Varchar2) { Value = cocode },
            new OracleParameter("duty_type", OracleDbType.Varchar2) { Value = duty_type }
        };

            return ee.ExecuteDataTable(sql, sqlParams);
        }
    }

    public DataTable GetR1TYPE(string Cocode)
    {
        var sql = string.Format(@"
                        SELECT MajorNo,MajorName FROM FRM014_R1
                    WHERE CoCode  = '{0}' AND Status ='A' order by OrderSq
", Cocode);


        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            return ee.ExecuteDataTable(sql);
        }
    }

    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationA(Form014Data formData)
    {
        var bpChainId = "";
        var supers0NO6 = "00006";

        //var bpChainId = "supers-0";
        var gotoEList = new List<string>
        {
            _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "CEO"),
            _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman"),
            _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"),
            supers0NO6
        };


        //var Grade = formData.APP_EFORM_COMMON.Dclass;
        //var valGrade = formData.FRM014.DutyScript;
        // 檢查 DutyScript 是否為 NULL，並給預設值
        //var valGrade = formData.FRM014.DutyScript;
        //var Grade = valGrade.Substring(0, 2);


        // 初始化 Grade 為預設值 "06"（即 6）
        var Grade = "01";

        // 確保 DutyScript 不為 null 或空字串且長度足夠進行 Substring
        if (!string.IsNullOrEmpty(formData.FRM014.DutyScript) && formData.FRM014.DutyScript.Length >= 2)
        {
            Grade = formData.FRM014.DutyScript.Substring(0, 2);
        }

        int gradeValue;
        if (int.TryParse(Grade, out gradeValue) && gradeValue >= 6)
        {
            bpChainId = "supers-0";//董事長
        }
        else
        {
            bpChainId = "supers-3";//總經理
        }
        if (formData.APP_EFORM_COMMON.Cocode.Equals("A01") || formData.APP_EFORM_COMMON.Cocode.Equals("J18"))
        {
            //(A01和J18公司組織異動(發文編號:A11004002)，授權簽核至陳杰成總經理)
            bpChainId = "supers-3";//總經理
        }
        if (formData.APP_EFORM_COMMON.Cocode.Equals("J10"))
        {
            if (int.TryParse(Grade, out gradeValue) && gradeValue >= 6)
            {
                bpChainId = "supers-0";//董事長
            }
            else
            {
                //J10.029.25.00054:調整核決權限：安永生活(J10)內部職等小於6職等，現行核決權限為總經理層級，調整為執行長層級
                bpChainId = "supers-1";//執行長級
            }
        }
        if (formData.APP_EFORM_COMMON.Cocode.Equals("J07") || formData.APP_EFORM_COMMON.Cocode.Equals("J17") || formData.APP_EFORM_COMMON.Cocode.Equals("X") || formData.APP_EFORM_COMMON.Cocode.Equals("T") || formData.APP_EFORM_COMMON.Cocode.Equals("Z") || formData.APP_EFORM_COMMON.Cocode.Equals("G"))
        {
            bpChainId = "supers-0";
        }
        if (formData.APP_EFORM_COMMON.Cocode.Equals("J23"))
        {
            if (int.TryParse(Grade, out gradeValue) && gradeValue >= 5)
            {
                bpChainId = "supers-0";//董事長
            }
            else
            {
                bpChainId = "supers-1";//執行長級
            }
        }


        ////表單公司別非敏盛且公告種類為例行性公告或簽呈類公告簽核至協理(supers-5)
        //if (formData.APP_EFORM_COMMON.Cocode != "M"
        //    && new List<string> { "01", "02" }.Any(x => formData.FRM094.AnnounceRangeClassValue == x)) bpChainId = "supers-5";

        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;

        if (gotoEList.Any(x => nextUsers.Contains(x)))
        {
            nextUsers = string.Join(";", nextUsers.Split(';').Where(u => !string.IsNullOrEmpty(u) && !gotoEList.Contains(u)));
        }

        return nextUsers;
    }



    /// <summary>
    /// 取得所有高階主管簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="LoginUser"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationE(Form014Data formData)
    {
        var bpChainId = "";
        //var Grade = formData.APP_EFORM_COMMON.Dclass;
        //var valGrade = formData.FRM014.DutyScript;
        //var Grade = valGrade.Substring(0, 2);
        // 初始化 Grade 為預設值 "06"（即 6）
        var Grade = "01";
        var currentUser = formData.APP_EFORM_COMMON.ApplyEmpNo;
        var bpchainnextuser = "";
        var nextUsersList = new List<string>();
        var masterChairman = _procSrv.GetBPRoleUser("A", "Chairman"); //崇越董事長


        // 確保 DutyScript 不為 null 或空字串且長度足夠進行 Substring
        if (!string.IsNullOrEmpty(formData.FRM014.DutyScript) && formData.FRM014.DutyScript.Length >= 2)
        {
            Grade = formData.FRM014.DutyScript.Substring(0, 2);
        }
        int gradeValue;
        if (int.TryParse(Grade, out gradeValue) && gradeValue >= 6)
        {
            bpChainId = "supers-0";//董事長
        }
        else
        {
            bpChainId = "supers-3";//總經理
        }
        if (formData.APP_EFORM_COMMON.Cocode.Equals("A01") || formData.APP_EFORM_COMMON.Cocode.Equals("J18"))
        {
            //(A01和J18公司組織異動(發文編號:A11004002)，授權簽核至陳杰成總經理)
            bpChainId = "supers-3";//總經理
        }
        //湛能科技(X)、上海崇誠(T)、蘇州崇越(Z)、新加坡(G)新進人員沒有職等可判斷
        if (formData.APP_EFORM_COMMON.Cocode.Equals("X") || formData.APP_EFORM_COMMON.Cocode.Equals("T") || formData.APP_EFORM_COMMON.Cocode.Equals("Z") || formData.APP_EFORM_COMMON.Cocode.Equals("G"))
        {

            bpChainId = "supers-0";//董事長

        }


        if (formData.APP_EFORM_COMMON.Cocode.Equals("J10"))
        {
            if (int.TryParse(Grade, out gradeValue) && gradeValue >= 6)
            {
                bpChainId = "supers-0";//董事長
            }
            else
            {
                //J10.029.25.00054:調整核決權限：安永生活(J10)內部職等小於6職等，現行核決權限為總經理層級，調整為執行長層級(並且移除集董)
                bpChainId = "supers-1";//執行長級
            }
        }
        if (formData.APP_EFORM_COMMON.Cocode.Equals("J07") || formData.APP_EFORM_COMMON.Cocode.Equals("J17"))
        {
            bpChainId = "supers-0";
        }
        if (formData.APP_EFORM_COMMON.Cocode.Equals("J23"))
        {
            if (int.TryParse(Grade, out gradeValue) && gradeValue >= 5)
            {
                bpChainId = "supers-0";//董事長
            }
            else
            {
                bpChainId = "supers-1";//執行長級
            }
        }
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;

        var ceo = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "CEO");
        var chairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman");
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman");
        var supers0NO6 = "00006";

        var signUsers = new List<string>();

        // 如果nextUsers中包含這三個簽核人員，就把他們加到signUsers中
        if (nextUsers.Contains(ceo)) signUsers.Add(ceo);
        if (nextUsers.Contains(supers0NO6)) signUsers.Add(supers0NO6);
        if (nextUsers.Contains(chairman)) signUsers.Add(chairman);
        if (nextUsers.Contains(groupChairman)) signUsers.Add(groupChairman);
        //預設公司別內部職等大於6職等+董事長
        if (gradeValue >= 6)
        {
            if (!signUsers.Contains(chairman))
            {
                signUsers.Add(chairman);
            }
        }
        //湛能科技(X)、上海崇誠(T)、蘇州崇越(Z)、新加坡(G)=>1. 集董不簽核(A-031.19.76)20240430 賴董於20240417代理集團董事長一職
        if (formData.APP_EFORM_COMMON.Cocode.Equals("X") || formData.APP_EFORM_COMMON.Cocode.Equals("T") || formData.APP_EFORM_COMMON.Cocode.Equals("Z") || formData.APP_EFORM_COMMON.Cocode.Equals("G"))
        {

            if (signUsers.Contains(groupChairman))
            {
                signUsers.Remove(groupChairman);
            }

        }
        // 在J10公司且生活職等大於等於6的情況下，將董事長加入簽核列表
        if (formData.APP_EFORM_COMMON.Cocode.Equals("J10") && gradeValue >= 6)
        {
            //下一位簽核主管為生活董事長且生活董事長不等於集董時，將一位簽核主管改為集董
            // 如果 signUsers 中包含 chairman，則將其移除
            if (signUsers.Contains(chairman))
            {
                signUsers.Remove(chairman);
            }

            // 確保 GroupChairman 存在於 signUsers 中
            if (!signUsers.Contains(groupChairman))
            {
                signUsers.Add(groupChairman);
            }
            //if (!signUsers.Contains(chairman))
            //{
            //    signUsers.Add(chairman);
            //}
        }
        
        //生技、樂活(J07、J17)+董事長
        if (formData.APP_EFORM_COMMON.Cocode.Equals("J07") || formData.APP_EFORM_COMMON.Cocode.Equals("J17"))
        {
            if (!signUsers.Contains(chairman))
            {
                signUsers.Add(chairman);
            }
        }
        //光宇工程(J23)+董事長
        if (formData.APP_EFORM_COMMON.Cocode.Equals("J23") && gradeValue >= 5)
        {
            if (!signUsers.Contains(chairman))
            {
                signUsers.Add(chairman);
            }
        }



        // 排除重複的簽核人員，並返回結果
        var nextUser = string.Join(";", signUsers.Distinct());

        //var nextUser = string.Join(";", signUsers);

        


        if (int.TryParse(Grade, out gradeValue) && gradeValue <= 5)
        {
            nextUsers = nextUser;
        }
        else
        {
            //加入策略長室判斷( gradeValue >= 6)TASK9148
            List<string> foodchainuserlist = nextUser.Split(';').ToList();
            //策略長室流程，先帶入申請人和階層主管原本簽核人的第一位
            bpchainnextuser = foodchainuserlist[0];
            nextUser = _procSrv.ChangeToGChairman(formData.APP_EFORM_COMMON.Cocode, formData.APP_EFORM_COMMON.ApplyEmpNo, currentUser, bpchainnextuser, masterChairman, groupChairman);
            nextUsersList.Add(nextUser);
            for (var i = 0; i < foodchainuserlist.Count(); i++)
            {
                //原本簽核人非最後一位簽核人，假設有ABC三個簽核人，就是要跑AB、再跑BC，一個是現在簽核人currentuser，另一個是下一位簽核人bpchainnextuser
                if (!i.Equals(foodchainuserlist.Count() - 1))
                {
                    currentUser = foodchainuserlist[i];
                    bpchainnextuser = foodchainuserlist[i + 1];
                }
                //原本簽核人為最後一位簽核人
                else
                {
                    currentUser = foodchainuserlist[i];
                    bpchainnextuser = "";
                }
                //將上述的值帶入跑策略長室流程
                //這裡有問題is00G00Emp回傳FALSE就會把nextUser清掉
                nextUser = _procSrv.ChangeToGChairman(formData.APP_EFORM_COMMON.Cocode, formData.APP_EFORM_COMMON.ApplyEmpNo, currentUser, bpchainnextuser, masterChairman, groupChairman);
                //跑完後有下一位簽核人就加入
                if (!string.IsNullOrEmpty(nextUser))
                {
                    nextUsersList.Add(nextUser);
                }
            }

            //然後將簽核人list做重複過濾
            nextUsersList = nextUsersList.Distinct().ToList();
            //再將列表做重新排序，公司董事長一定要在最後一個
            if (nextUsersList.Contains(chairman))
            {
                nextUsersList.RemoveAll(x => x == chairman);
                nextUsersList.Add(chairman);
            }

            //然後將簽核人list做重複過濾
            nextUsersList = nextUsersList.Distinct().ToList();
            //再將列表做重新排序，集董一定要在最後一個
            if (nextUsersList.Contains(groupChairman))
            {
                nextUsersList.RemoveAll(x => x == groupChairman);
                nextUsersList.Add(groupChairman);
            }
            //再將過濾完的簽核人list加上分號並組成字串，就是階層主管簽核人的資料
            nextUsers = string.Join(";", nextUsersList.ToArray());
        }




        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;

    }


    //public string GetAllUsersInStationE(Form014Data formData)
    //{
    //    var bpChainId = "";
    //    //var Grade = formData.APP_EFORM_COMMON.Dclass;
    //    //var valGrade = formData.FRM014.DutyScript;
    //    //var Grade = valGrade.Substring(0, 2);
    //    // 初始化 Grade 為預設值 "06"（即 6）
    //    var Grade = "01";

    //    // 確保 DutyScript 不為 null 或空字串且長度足夠進行 Substring
    //    if (!string.IsNullOrEmpty(formData.FRM014.DutyScript) && formData.FRM014.DutyScript.Length >= 2)
    //    {
    //        Grade = formData.FRM014.DutyScript.Substring(0, 2);
    //    }
    //    int gradeValue;
    //    if (int.TryParse(Grade, out gradeValue) && gradeValue >= 6)
    //    {
    //        bpChainId = "supers-0";//董事長
    //    }
    //    else
    //    {
    //        bpChainId = "supers-3";//總經理
    //    }
    //    if (formData.APP_EFORM_COMMON.Cocode.Equals("A01") || formData.APP_EFORM_COMMON.Cocode.Equals("J18"))
    //    {
    //        //(A01和J18公司組織異動(發文編號:A11004002)，授權簽核至陳杰成總經理)
    //        bpChainId = "supers-3";//總經理
    //    }
    //    //湛能科技(X)、上海崇誠(T)、蘇州崇越(Z)、新加坡(G)新進人員沒有職等可判斷
    //    if (formData.APP_EFORM_COMMON.Cocode.Equals("X") || formData.APP_EFORM_COMMON.Cocode.Equals("T") || formData.APP_EFORM_COMMON.Cocode.Equals("Z") || formData.APP_EFORM_COMMON.Cocode.Equals("G"))
    //    {

    //        bpChainId = "supers-0";//董事長

    //    }


    //    if (formData.APP_EFORM_COMMON.Cocode.Equals("J10"))
    //    {
    //        if (int.TryParse(Grade, out gradeValue) && gradeValue >= 6)
    //        {
    //            bpChainId = "supers-0";//董事長
    //        }
    //        else
    //        {
    //            bpChainId = "supers-3";//總經理
    //        }
    //    }
    //    if (formData.APP_EFORM_COMMON.Cocode.Equals("J07") || formData.APP_EFORM_COMMON.Cocode.Equals("J17"))
    //    {
    //        bpChainId = "supers-0";
    //    }
    //    if (formData.APP_EFORM_COMMON.Cocode.Equals("J23"))
    //    {
    //        if (int.TryParse(Grade, out gradeValue) && gradeValue >= 5)
    //        {
    //            bpChainId = "supers-0";//董事長
    //        }
    //        else
    //        {
    //            bpChainId = "supers-1";//執行長級
    //        }
    //    }
    //    var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
    //    if (string.IsNullOrEmpty(nextUsers)) return string.Empty;

    //    var ceo = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "CEO");
    //    var chairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman");
    //    var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman");

    //    var signUsers = new List<string>();

    //    // 如果nextUsers中包含這三個簽核人員，就把他們加到signUsers中
    //    if (nextUsers.Contains(ceo)) signUsers.Add(ceo);
    //    if (nextUsers.Contains(chairman)) signUsers.Add(chairman);
    //    if (nextUsers.Contains(groupChairman)) signUsers.Add(groupChairman);
    //    //預設公司別內部職等大於6職等+董事長
    //    if (gradeValue >= 6)
    //    {
    //        if (!signUsers.Contains(chairman))
    //        {
    //            signUsers.Add(chairman);
    //        }
    //    }
    //    //湛能科技(X)、上海崇誠(T)、蘇州崇越(Z)、新加坡(G)=>1. 集董不簽核(A-031.19.76)20240430 賴董於20240417代理集團董事長一職
    //    if (formData.APP_EFORM_COMMON.Cocode.Equals("X") || formData.APP_EFORM_COMMON.Cocode.Equals("T") || formData.APP_EFORM_COMMON.Cocode.Equals("Z") || formData.APP_EFORM_COMMON.Cocode.Equals("G"))
    //    {

    //        if (signUsers.Contains(groupChairman))
    //        {
    //            signUsers.Remove(groupChairman);
    //        }

    //    }
    //    // 在J10公司且生活職等大於等於5的情況下，將董事長加入簽核列表
    //    if (formData.APP_EFORM_COMMON.Cocode.Equals("J10") && gradeValue >= 5)
    //    {
    //        //下一位簽核主管為生活董事長且生活董事長不等於集董時，將一位簽核主管改為集董
    //        // 如果 signUsers 中包含 chairman，則將其移除
    //        if (signUsers.Contains(chairman))
    //        {
    //            signUsers.Remove(chairman);
    //        }

    //        // 確保 GroupChairman 存在於 signUsers 中
    //        if (!signUsers.Contains(groupChairman))
    //        {
    //            signUsers.Add(groupChairman);
    //        }
    //        //if (!signUsers.Contains(chairman))
    //        //{
    //        //    signUsers.Add(chairman);
    //        //}
    //    }
    //    //生技、樂活(J07、J17)+董事長
    //    if (formData.APP_EFORM_COMMON.Cocode.Equals("J07") || formData.APP_EFORM_COMMON.Cocode.Equals("J17"))
    //    {
    //        if (!signUsers.Contains(chairman))
    //        {
    //            signUsers.Add(chairman);
    //        }
    //    }
    //    //光宇工程(J23)+董事長
    //    if (formData.APP_EFORM_COMMON.Cocode.Equals("J23") && gradeValue >= 5)
    //    {
    //        if (!signUsers.Contains(chairman))
    //        {
    //            signUsers.Add(chairman);
    //        }
    //    }
    //    // 排除重複的簽核人員，並返回結果
    //    var nextUser = string.Join(";", signUsers.Distinct());
    //    //var nextUser = string.Join(";", signUsers);
    //    if (string.IsNullOrEmpty(nextUser)) return string.Empty;

    //    return nextUser;

    //}

    /// <summary>
    /// 檢查申請人直屬主管是否為集董
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    public bool CheckSupervisorGC(Form014Data formData, UserInfoModel loginUser)
    {
        var result = true;
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董
        var bpChainId = "supers-0";
        var foodchainuserleader = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
        List<string> foodchainuserleaderlist = foodchainuserleader.Split(';').ToList();

        if (foodchainuserleaderlist[0].Contains(groupChairman))
        {
            result = false;
        }
        return result;
    }

    /// <summary>
    /// 取得集董前一個簽核人
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    public string ReportToPreSigner(Form014Data formData, UserInfoModel loginUser)
    {
        var reporttopresigner = "";
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董
        //List<string> stationASigners = GetAllUsersInStationE(formData, loginUser).Split(';').ToList(); //高階主管簽核人員資料
        List<string> stationASigners = GetAllUsersInStationE(formData).Split(';').ToList(); //高階主管簽核人員資料
        for (var i = 0; i < stationASigners.Count; i++)
        {
            if (stationASigners[i].Equals(groupChairman) && !i.Equals(0))
                reporttopresigner = stationASigners[i - 1];
        }
        return reporttopresigner;
    }

    /// <summary>
    /// 取得所有會簽人員資料
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="LoginUser"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns>
    public string GetAllUsersInStationD(Form014Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN);

        if (string.IsNullOrEmpty(nextUser)) return string.Empty;

        return nextUser;
    }
    /// <summary>
    /// 取得招募人員分機
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="empno"></param>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public string GetExtNo(string empno, string cocode)
    {
        var sql = string.Format(@"
                    select d003.ext_no from dcd003$master d003 where d003.empno='{0}' and cocode='{1}'
", empno, cocode);

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var result = ee.ExecuteScalar(sql);
            return result != null ? result.ToString() : "";
        }
    }

    /// <summary>
    /// 寫入JPS的DRC010職缺維護檔
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="LoginUser"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns>
    public string SetDataStationFinish(Form014Data formData)
    {
        var cocodeVal = formData.APP_EFORM_COMMON.Cocode;

        DateTime now = DateTime.Now;
        // 定義 DateTime 變數
        DateTime parsedDate;
        var ctSDate = "";
        var ctEDate = "";

        if (DateTime.TryParse(formData.FRM014.CT_SDate, out parsedDate))
        {
            ctSDate = parsedDate.ToString("yyyyMMdd");
        }
        else
        {
             ctSDate = "00000000";
        }
        if (DateTime.TryParse(formData.FRM014.CT_EDate, out parsedDate))
        {
            ctEDate = parsedDate.ToString("yyyyMMdd");
        }
        else
        {
            ctEDate = "00000000";
        }

        // 執行資料庫操作，寫入drc010表格
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString)) // 設定為JPS的資料庫連線
        {
            try
            {
                ee.BeginTransaction();

                // 取得applyempid
                //var applyEmpId = Convert.ToInt32(ee.ExecuteScalar("SELECT MAX(applyempid) FROM drc010"));

                // 取得applyempid並加1
                var applyEmpId = Convert.ToInt32(ee.ExecuteScalar("SELECT MAX(applyempid) FROM drc010")) + 1;
                var Status = "N";

                // 取得g_deptno
                var gDeptNo = ee.ExecuteScalar(string.Format("SELECT g_deptno FROM dcd002$master WHERE cocode='{0}' AND deptno='{1}'",
                                                             formData.APP_EFORM_COMMON.Cocode, formData.APP_EFORM_COMMON.ApplyDeptNO));

                //組合招募部門,單號(FormInstID)-職務類別(DutyNo)+需求部門代碼(DeptNo)
                var RECRUITDEPT = formData.APP_EFORM_COMMON.FormInstID + '-' + formData.FRM014.DutyNo + formData.FRM014.DeptNo;
                //組合職務代碼,對外職務名稱(ExtDutyScript)-公司別(CoCode)-單號(FormInstID)-內部職稱(JobType)+需求部門代碼(DeptNo)EX. A-A.014.24.58-E00195 
                //var newDUTYNO = formData.FRM014.ExtDutyScript + '-' + formData.APP_EFORM_COMMON.Cocode + '-' + formData.APP_EFORM_COMMON.FormInstID + '-' + formData.FRM014.JobType + formData.FRM014.DeptNo;

                //組合代碼在finish關卡單獨寫回一次並寫到主表
                var newDUTYNO = formData.FRM014.JobCode;

                //招募職稱 DutyScript(內部職稱) 可能需要去除 "06-"
                var newDutyScript = "";
                // 確保 formData.FRM014.DutyScript 不為 null 或空值
                if (!string.IsNullOrEmpty(formData.FRM014.DutyScript))
                {
                    // 找到 "-" 的索引位置
                    int dashIndex = formData.FRM014.DutyScript.IndexOf('-');
                    // 如果 "-" 存在於字串中，則截取 "-" 後的文字
                    if (dashIndex >= 0)
                    {
                        formData.FRM014.DutyScript = formData.FRM014.DutyScript.Substring(dashIndex + 1);
                        newDutyScript = formData.FRM014.DutyScript;
                    }
                }

                // 檢查是否已存在相同的 RECRUITDEPT
                var existingDutyNo = ee.ExecuteScalar(string.Format(@"
                    SELECT DUTYNO 
                    FROM drc010 
                    WHERE RECRUITDEPT = '{0}'
                ", RECRUITDEPT));

                if (existingDutyNo != null)
                {
                    // 如果存在相同的 RECRUITDEPT，更新 DUTYNO 欄位
                    ee.Execute(string.Format(@"
                        UPDATE drc010 
                        SET DUTYNO = '{0}'
                        WHERE RECRUITDEPT = '{1}'
                    ", newDUTYNO, RECRUITDEPT));
                }
                else 
                {

                    // 插入drc010
                    ee.Execute(string.Format(@"INSERT INTO drc010 
                (COCODE, FORMINSTID, APPLYEMPID, APPLYEMPNO, APPLYEMP, APPLYDEPTNO, APPLYDEPT, APPLYDATE, JOBTYPE, DEPTNO, 
                DEPTNAMEC, DUTYSCRIPT, NEEDQTY, LEAVEEMP, ITEM1, JOBADDRESS, AGE, SEX, EMPTYPE, ITEM2, EXPERIENCE, ABILITY, 
                WORKDATE, EDUCATION, MAJORNO1, MAJORNO2, MAJORNO3, MAJORNAME1, MAJORNAME2, MAJORNAME3, ENGLISH, JAPANESE, OTHER, 
                COMPUTESKILL, ITEM3, DEFECTIVEITEM1, DEFECTIVEITEM2, DEFECTIVEITEM3, DEFECTIVEITEM4, DEFECTIVEITEM5, DEFECTIVEITEM6, 
                JOBSCRIPT, TRANSDATE, TRANSTIME, XUSER, XDATE, XTIME, G_DEPTNO, R_DEPTNO, RECRUITDEPT, RECRUITDUTY, EXTDUTYNO, 
                EXTDUTYSCRIPT, CT_SDATE, CT_EDATE, EDUCATIONNAME, DUTYNO, LICENSES, MASTERLEADER, HRRECRUIT, ANNOUNCEDATE, STATUS)
                VALUES 
                ('{0}', '{1}', {2}, '{3}', '{4}', '{5}', '{6}', '{7}', '{8}', '{9}', 
                '{10}', '{11}', {12}, '{13}', '{14}', '{15}', '{16}', '{17}', '{18}', '{19}', '{20}', '{21}', 
                '{22}', '{23}', '{24}', '{25}', '{26}', '{27}', '{28}', '{29}', '{30}', '{31}', '{32}', 
                '{33}', '{34}', '{35}', '{36}', '{37}', '{38}', '{39}', '{40}', 
                '{41}', '{42}', '{43}', '{44}', '{45}', '{46}', '{47}', '{48}', '{49}', '{50}', '{51}', 
                '{52}', '{53}', '{54}', '{55}', '{56}', '{57}', '{58}', '{59}', '{60}', '{61}')
                ",
                        formData.APP_EFORM_COMMON.Cocode,
                        formData.APP_EFORM_COMMON.FormInstID,
                        applyEmpId,
                        formData.APP_EFORM_COMMON.ApplyEmpNo,
                        formData.APP_EFORM_COMMON.ApplyEmpName,
                        formData.APP_EFORM_COMMON.ApplyDeptNO,
                        formData.APP_EFORM_COMMON.ApplyDeptName,
                        formData.APP_EFORM_COMMON.ApplyDate.ToString("yyyyMMdd"),
                        formData.FRM014.JobType,
                        formData.FRM014.DeptNo,


                        formData.FRM014.DeptName,
                        formData.FRM014.DutyScript,
                        formData.FRM014.NeedQty,
                        formData.FRM014.LeaveEmpName,
                        formData.FRM014.Item1,
                        formData.FRM014.JobAddress,
                        formData.FRM014.AgeS,
                        formData.FRM014.Sex,
                        formData.FRM014.EmpType,
                        formData.FRM014.Item2,
                        formData.FRM014.Experience,
                        formData.FRM014.Ability,


                        formData.FRM014.WorkDate,
                        formData.FRM014.Education,
                        formData.FRM014.MajorNo1,
                        formData.FRM014.MajorNo2,
                        formData.FRM014.MajorNo3,
                        formData.FRM014.MajorName1,
                        formData.FRM014.MajorName2,
                        formData.FRM014.MajorName3,
                        formData.FRM014.EnglishID,
                        formData.FRM014.JapaneseID,
                        formData.FRM014.Others,


                        formData.FRM014.ComputeSkill,
                        formData.FRM014.Item3,
                        formData.FRM014.DefectiveItem1,
                        formData.FRM014.DefectiveItem2,
                        formData.FRM014.DefectiveItem3,
                        formData.FRM014.DefectiveItem4,
                        formData.FRM014.DefectiveItem5,
                        formData.FRM014.DefectiveItem6,


                        formData.FRM014.JobScript,
                        now.ToString("yyyyMMdd"),
                        now.ToString("HH:mm:ss"),
                        formData.APP_EFORM_COMMON.ApplyEmpNo,
                        now.ToString("yyyyMMdd"),
                        now.ToString("HH:mm:ss"),
                        gDeptNo,
                        formData.FRM014.RDeptNo,
                        RECRUITDEPT, //招募部門
                        formData.FRM014.ExtDutyScript,//TASK9498 DRC010的RECRUITDUTY跟EXTDUTYSCRIPT都寫入ExtDutyScript  //newDutyScript,//招募職稱
                        formData.FRM014.ExtDutyNo,


                        formData.FRM014.ExtDutyScript,//對外職務名稱 //newDUTYNO,//職務代碼
                        //formData.FRM014.CT_SDate, 
                        //formData.FRM014.CT_EDate,
                        ctSDate,
                        ctEDate,
                        formData.FRM014.EducationName,
                        newDUTYNO,//formData.FRM014.DutyNo,//職務代碼
                        formData.FRM014.Certificate, //Licenses
                        formData.APP_EFORM_COMMON.ApplyEmpNo, //主試官抓申請人移除MasterLeader
                        formData.FRM014.ODEmpNo,//formData.FRM014.HRRecruit,//招募人員
                        formData.FRM014.AnnounceDate,//職缺公告日期
                        //formData.FRM014.Status
                        Status
                    ));
                }

                ee.Commit();
                return "true";
            }
            catch (Exception ex)
            {
                ee.Rollback();
                _logSrv.Log(LogLevel.Warning, ex, string.Format("歸檔資料異動處置失敗, {0}, {1}", formData.APP_EFORM_COMMON.FormInstID, ex.ToString()));
                return string.Empty;
            }
        }
    }

    public DataTable FRM014R6(string cocode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            // 安全檢查，避免 null 參數
            var safeCocode = cocode ?? "";
            var sql = string.Format(@"
                                select* from FRM014_R6 where cocode = '{0}' and State ='Y'
        ", safeCocode);

            return ee.ExecuteDataTable(sql);

        }

    }

    /// <summary>
    /// 呼叫好聘網api
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="LoginUser"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns>
    public string PostAPI(Form014Data formData)
    {
        // 詳細的調試日誌
        _logSrv.Log(LogLevel.Information, "=== PostAPI 開始執行 ===");
        
        // 參數檢查，避免 null 參數錯誤
        if (formData == null)
        {
            _logSrv.Log(LogLevel.Warning, "PostAPI: formData 為 null");
            return "表單數據為空";
        }
        
        if (formData.FRM014 == null)
        {
            _logSrv.Log(LogLevel.Warning, "PostAPI: formData.FRM014 為 null");
            return "FRM014 數據為空";
        }
        
        if (formData.APP_EFORM_COMMON == null)
        {
            _logSrv.Log(LogLevel.Warning, "PostAPI: formData.APP_EFORM_COMMON 為 null");
            return "APP_EFORM_COMMON 數據為空";
        }
        
        // 記錄關鍵欄位的值
        _logSrv.Log(LogLevel.Information, string.Format("關鍵欄位檢查:"));
        _logSrv.Log(LogLevel.Information, string.Format("  Cocode: '{0}'", formData.APP_EFORM_COMMON.Cocode ?? "NULL"));
        _logSrv.Log(LogLevel.Information, string.Format("  FormInstID: '{0}'", formData.APP_EFORM_COMMON.FormInstID ?? "NULL"));
        _logSrv.Log(LogLevel.Information, string.Format("  ApplyEmpNo: '{0}'", formData.APP_EFORM_COMMON.ApplyEmpNo ?? "NULL"));
        _logSrv.Log(LogLevel.Information, string.Format("  ApplyDeptNO: '{0}'", formData.APP_EFORM_COMMON.ApplyDeptNO ?? "NULL"));
        _logSrv.Log(LogLevel.Information, string.Format("  JobScript: '{0}'", formData.FRM014.JobScript ?? "NULL"));
        _logSrv.Log(LogLevel.Information, string.Format("  ExtDutyScript: '{0}'", formData.FRM014.ExtDutyScript ?? "NULL"));
        _logSrv.Log(LogLevel.Information, string.Format("  NeedQty: '{0}'", formData.FRM014.NeedQty ?? "NULL"));
        _logSrv.Log(LogLevel.Information, string.Format("  ODEmpNo: '{0}'", formData.FRM014.ODEmpNo ?? "NULL"));
        _logSrv.Log(LogLevel.Information, string.Format("  DeptNo: '{0}'", formData.FRM014.DeptNo ?? "NULL"));
        _logSrv.Log(LogLevel.Information, string.Format("  JobType: '{0}'", formData.FRM014.JobType ?? "NULL"));
       
        //欄位調整中20250212OK - 加入 null 檢查
        var val2 = formData.FRM014.JobScript ?? "";
        var cocodeVal = formData.APP_EFORM_COMMON.Cocode ?? "";
        var deptno = formData.APP_EFORM_COMMON.ApplyDeptNO ?? "";
        var Creator = formData.APP_EFORM_COMMON.ApplyEmpNo ?? "";
        var requiredSpecialities = (formData.FRM014.OtherScript ?? "").Replace("\r\n", "")
    .Replace("\n", "")
    .Replace("\r", "");
        var testengkish = formData.FRM014.EnglishID;

        //FRM014_R6中有出現的公司代號才允許拋好聘
        var r6Status = FRM014R6(cocodeVal);
        if (r6Status == null || r6Status.Rows.Count == 0)
        {
            return "true"; //直接跳出
        }

        int empType;
        int.TryParse(formData.FRM014.EmpType, out empType);
        var employeeClassification = (empType == 2) ? "partTime" : "fullTime";//員工類型
        
        var employmentType = (empType == 2) ? "temporary" : "permanent";//聘僱形式
        //string jobDescription = formData.FRM014.JobScript ?? "";
        string jobDescription = (formData.FRM014.JobScript ?? "")
    .Replace("\r\n", "")
    .Replace("\n", "")
    .Replace("\r", "");


        string jobTitle = formData.FRM014.ExtDutyScript ?? "";
        string jobScript = formData.FRM014.JobScript ?? "";
        //string toWorkDay = formData.FRM014.WorkDateName ?? "";
        string toWorkDay = ""; //好聘為日期格式=>經人事確認傳空白 
        string hiringDepartment = formData.APP_EFORM_COMMON.Cocode ?? "";
        // 將代碼補滿 3 碼（右補 X），然後加上五個 0
        hiringDepartment = hiringDepartment.PadRight(3, 'X') + (formData.FRM014.DeptNo ?? "");

        //string hiringDepartment = formData.FRM014.DeptName ?? "";

        //var hiringDepartment = "";
        //if (formData.APP_EFORM_COMMON.Cocode == "A")
        //{
        //    hiringDepartment = "AXX" + "00000";
        //}
        //else {
        //    hiringDepartment = formData.APP_EFORM_COMMON.Cocode + "00000";
        //}

        //string hiringDepartment = formData.FRM014.CoCode + formData.FRM014.DeptNo;
        //string hiringDepartment = "DEP1"; //人事確認所有部門都要匯入好聘, 由廠商協助匯

        //改需求部門 Frm014.DeptNo 的部門主管dcd002.leader
        string hiringManager = GetLeader(formData.APP_EFORM_COMMON.Cocode ?? "", formData.FRM014.DeptNo ?? "") ?? "";
        //string hiringManager = GetLeader(formData.APP_EFORM_COMMON.Cocode, formData.APP_EFORM_COMMON.ApplyDeptNO);
        //string hiringManager = formData.APP_EFORM_COMMON.ApplyEmpNo ?? "";
        //string hiringManager = "tschto1"; 
        string Examiners = hiringManager ?? "";


        string recruiter = formData.FRM014.ODEmpNo ?? "";
        //string recruiter = "tscrto1";

        //string territory = formData.APP_EFORM_COMMON.Cocode ?? "";
        //string territory = "TE01"; //招聘區域(部門) ，選單未設定,預設值填公司(例:安永生技/全越...)
        //string territory = GetCocodeTerritory(formData.APP_EFORM_COMMON.Cocode);//不抓cocode中文，直接抓cocode未達三碼加上xx+00000
        string territory = formData.APP_EFORM_COMMON.Cocode ?? "";
        // 將代碼補滿 3 碼（右補 X），然後加上五個 0
        territory = territory.PadRight(3, 'X') + "00000";




        //string workLocation = formData.FRM014.JobAddress ?? "";
        string workLocation = "台北市內湖區";//"DEP1"; //選單未設定,預設值: 台北
        string externalJobTitle = formData.FRM014.ExtDutyScript ?? "";

        // 將 requiredHeadcount 動態帶入 JSON，加入安全檢查
        int requiredHeadcount;
        if (!int.TryParse(formData.FRM014.NeedQty, out requiredHeadcount))
        {
            requiredHeadcount = 1; // 預設值
        }

        var UID = formData.APP_EFORM_COMMON.FormInstID ?? "";
        var otherInformation = "年齡：" + (formData.FRM014.AgeS ?? "不限") + "~" + (formData.FRM014.AgeE ?? "不限") + ", 性別：" + GetSexDescription(formData.FRM014.Sex ?? "");
        //var otherInformation = "年齡：" + formData.FRM014.AgeS + "~" + formData.FRM014.AgeE + ",性別：" + formData.FRM014.Sex;
        //var externalJobCategories = formData.FRM014.JobType;
        var externalJobCategories = GetexternalJobCategories(formData.FRM014.JobType ?? "");
        var internalJobCategories = GetinternalJobCategories(formData.FRM014.JobType ?? "");
        //var requiredCertificates = formData.FRM014.Certificate ?? "";
        var rawCertificate = formData.FRM014.Certificate ?? "";
        var formattedCertificate = rawCertificate
            .Replace(" ", "\\n")
            .Replace("\r\n", "\\n")
            .Replace("\n", "\\n");

        var requiredCertificates = formattedCertificate;

        var requiredComputerSkills = (formData.FRM014.ComputeSkill ?? "").Replace("\r\n", "")
    .Replace("\n", "")
    .Replace("\r", "");

        //var requiredComputerSkills = formData.FRM014.ComputeSkill ?? "";
        //var requiredComputerSkills = GetrequiredComputerSkills(formData.FRM014.ComputeSkill);
        var requiredDegrees = GetrequiredDegrees(formData.FRM014.Education ?? "");

        var requiredMajors = "null";
        
        // 取得 MajorNo1 的必修專業
        var majorNo1 = GetrequiredMajors(formData.FRM014.MajorNo1 ?? "");
        // 取得 MajorNo2 的必修專業
        var majorNo2 = GetrequiredMajors(formData.FRM014.MajorNo2 ?? "");
        var majorNo3 = GetrequiredMajors(formData.FRM014.MajorNo3 ?? "");
        // 合併 MajorNo1 和 MajorNo2，並過濾掉空值
        var majorList = new List<string>();
        if (!string.IsNullOrEmpty(majorNo1)) majorList.Add(majorNo1);
        if (!string.IsNullOrEmpty(majorNo2)) majorList.Add(majorNo2);
        if (!string.IsNullOrEmpty(majorNo3)) majorList.Add(majorNo3);
        // 確保 JSON 陣列格式
        requiredMajors = majorList.Count > 0
            ? "[\"" + string.Join("\",\"", majorList) + "\"]"
            : "null";

        //var getMajors = GetrequiredMajors(formData.FRM014.MajorNo1);
        //// 檢查是否為空，並確保它是 JSON 陣列格式
        //if (string.IsNullOrEmpty(getMajors))
        //{
        //    requiredMajors = "null";  // 保持 null，表示該欄位沒有值
        //}
        //else
        //{
        //    requiredMajors = "[\"" + getMajors + "\"]";  // 確保它是 JSON 陣列格式
        //}

        var EnglishIDVal = "";
        var englishID = formData.FRM014.EnglishID ?? "";
        if (englishID == "3")//略懂
        {
            EnglishIDVal = "belowAverage";
        }
        else if (englishID == "2")//中等
        {
            EnglishIDVal = "average";
        }
        else if (englishID == "1")//精通
        {
            EnglishIDVal = "excellent";
        }
        else {
            EnglishIDVal = "no";
        }

        var JapaneseIDVal = "";
        var japaneseID = formData.FRM014.JapaneseID ?? "";
        if (japaneseID == "3")//略懂
        {
            JapaneseIDVal = "belowAverage";
        }
        else if (japaneseID == "2")//中等
        {
            JapaneseIDVal = "average";
        }
        else if (japaneseID == "1")//精通
        {
            JapaneseIDVal = "excellent";
        }
        else
        {
            JapaneseIDVal = "no";
        }

        // 強制使用 TLS 1.2（數值 3072 代表 TLS 1.2）
        System.Net.ServicePointManager.SecurityProtocol = (System.Net.SecurityProtocolType)3072;

        string url = "";
        var cocodeDept = cocodeVal + deptno;
        string currentUrl = HttpContext.Current.Request.Url.ToString().ToLower();
        if (currentUrl.Contains("portal.topco-global.com/bpm"))
        {
            //var url = "";
            // 正式區網址
            //url = "https://app.talentonline.io/tsc/talent-server/extension/requisitions";
            
            if (cocodeVal == "J18" || cocodeVal == "A01" || cocodeVal == "J18" || cocodeDept == "AXX00G50")
            {
                url = "https://app.talentonline.io/xports/talent-server/extension/requisitions";
            }
            else if (cocodeVal == "J10" || cocodeVal == "J17" || cocodeVal == "J07")
            {
                url = "https://app.talentonline.io/anyo/talent-server/extension/requisitions";
            }
            else if (cocodeVal == "H" || cocodeVal == "HXX" || cocodeVal == "P" || cocodeVal == "PXX" || cocodeVal == "J23" || cocodeVal == "J24" || cocodeVal == "J27")
            {
                url = "https://app.talentonline.io/eco/talent-server/extension/requisitions";
            }
            else {
                url = "https://app.talentonline.io/tsc/talent-server/extension/requisitions";
            }

        }
        else
        {
            // 測試區網址
            url = "https://uatapp.talentonline.io/tsc/talent-server/extension/requisitions";

        //    ////測試
        //    //if (cocodeVal == "J18" || cocodeVal == "A01" || cocodeVal == "J18" || cocodeDept == "AXX00G50")
        //    //{
        //    //    url = "https://uatapp.talentonline.io/tsc/talent-server/extension/requisitions";
        //    //}
        //    //else if (cocodeVal == "J10" || cocodeVal == "J17" || cocodeVal == "J07")
        //    //{
        //    //    url = "https://uatapp.talentonline.io/tsc/talent-server/extension/requisitions";
        //    //}
        //    //else if (cocodeVal == "H" || cocodeVal == "HXX" || cocodeVal == "P" || cocodeVal == "PXX" || cocodeVal == "J23" || cocodeVal == "J24" || cocodeVal == "J27")
        //    //{
        //    //    url = "https://uatapp.talentonline.io/tsc/talent-server/extension/requisitions";
        //    //}
        //    //else
        //    //{
        //    //    url = "https://uatapp.talentonline.io/tsc/talent-server/extension/requisitions";
        //    //}

        }


        // 使用 StringBuilder 建立 JSON
        StringBuilder jsonBuilder = new StringBuilder();
        jsonBuilder.Append("{");
        jsonBuilder.AppendFormat(@"""Creator"": [""{0}""],", Creator);
        jsonBuilder.AppendFormat(@"""externalJobCategories"": [""{0}""],", externalJobCategories);
        jsonBuilder.Append(@"""identityTypes"": null,");
        jsonBuilder.AppendFormat(@"""internalJobCategories"": [""{0}""],", internalJobCategories);
        //jsonBuilder.Append(@"""internalJobCategories"": [""tech""],");
        jsonBuilder.Append(@"""partTimeForms"": null,");
        jsonBuilder.AppendFormat(@"""requiredCertificates"": [""{0}""],", requiredCertificates);
        //jsonBuilder.Append(@"""requiredCertificates"": null,");
        jsonBuilder.AppendFormat(@"""requiredComputerSkills"": [""{0}""],", requiredComputerSkills);
        //jsonBuilder.Append(@"""requiredComputerSkills"": [""12001003025"", ""12001003053"", ""12001004032""],");
        jsonBuilder.AppendFormat(@"""requiredDegrees"": [""{0}""],", requiredDegrees);
        //jsonBuilder.Append(@"""requiredDegrees"": [""bachelor"", ""master""],");
        jsonBuilder.Append(@"""requiredDrivingLicenses"": null,");
        //jsonBuilder.Append(@"""requiredLanguageSkills"": [{");
        //jsonBuilder.Append(@"""language"": ""en"", ""listeningProficiency"": ""average"", ""speakingProficiency"": ""average"", ""readingProficiency"": ""average"", ""writingProficiency"": ""average""");
        //jsonBuilder.Append("}],");

        // 加入 requiredLanguageSkills（包含英文與日文）
        jsonBuilder.Append(@"""requiredLanguageSkills"": [");
        jsonBuilder.AppendFormat(@"{{
    ""language"": ""en"",
    ""listeningProficiency"": ""{0}"",
    ""speakingProficiency"": ""{0}"",
    ""readingProficiency"": ""{0}"",
    ""writingProficiency"": ""{0}""
}},", EnglishIDVal);

        jsonBuilder.AppendFormat(@"{{
    ""language"": ""ja"",
    ""listeningProficiency"": ""{0}"",
    ""speakingProficiency"": ""{0}"",
    ""readingProficiency"": ""{0}"",
    ""writingProficiency"": ""{0}""
}}", JapaneseIDVal);

        jsonBuilder.Append("],");  // 收尾逗號注意你的結構


        // 修改 JSON 格式，確保 `null` 不會變成 `"null"`
        if (requiredMajors == "null")
        {
            jsonBuilder.Append(@"""requiredMajors"": null,");
        }
        else
        {
            jsonBuilder.AppendFormat(@"""requiredMajors"": {0},", requiredMajors);
        }
        //jsonBuilder.AppendFormat(@"""requiredMajors"": ""{0}"",", requiredMajors);
        //jsonBuilder.Append(@"""requiredMajors"": null,");


        // 確保它是 JSON 陣列格式
        if (string.IsNullOrEmpty(requiredSpecialities))
        {
            jsonBuilder.Append(@"""requiredSpecialities"": [],");  // 空陣列
        }
        else
        {
            jsonBuilder.AppendFormat(@"""requiredSpecialities"": [""{0}""],", requiredSpecialities);
        }
        //jsonBuilder.AppendFormat(@"""requiredSpecialities"": ""{0}"",", requiredSpecialities);
        //jsonBuilder.Append(@"""requiredSpecialities"": [""11009005005""],");
        jsonBuilder.Append(@"""workShifts"": [""dayShift""],");
        jsonBuilder.Append(@"""businessTrips"": null,");
        jsonBuilder.Append(@"""confidential"": null,");
        jsonBuilder.Append(@"""contractTerm"": null,");
        jsonBuilder.AppendFormat(@"""employeeClassification"": ""{0}"",", employeeClassification);
        jsonBuilder.AppendFormat(@"""employmentType"": ""{0}"",", employmentType);
        //jsonBuilder.Append(@"""employmentType"": ""permanent"",");
        jsonBuilder.Append(@"""estimatedGrade"": null,");
        jsonBuilder.Append(@"""expatriate"": null,");
        jsonBuilder.AppendFormat(@"""jobDescription"": ""{0}"",", jobDescription);
        jsonBuilder.Append(@"""jobPosition"": null,");
        jsonBuilder.AppendFormat(@"""jobTitle"": ""{0}"",", jobTitle);
        //jsonBuilder.AppendFormat(@"""jobScript"": ""{0}"",", jobScript);
        jsonBuilder.Append(@"""otherRequirements"": null,");
        jsonBuilder.Append(@"""remoteWork"": null,");
        jsonBuilder.Append(@"""remoteWorkDescription"": null,");
        jsonBuilder.AppendFormat(@"""requiredHeadcount"": {0},", requiredHeadcount);
        jsonBuilder.Append(@"""requiredWorkExperienceLowerBound"": null,");
        jsonBuilder.Append(@"""requiredWorkExperienceUpperBound"": null,");
        jsonBuilder.Append(@"""salaryCurrency"": ""twd"",");
        jsonBuilder.Append(@"""salaryLowerBound"": 32000.0,");
        jsonBuilder.Append(@"""salaryType"": ""monthly"",");
        jsonBuilder.Append(@"""salaryUpperBound"": null,");
        jsonBuilder.Append(@"""shift"": null,");
        jsonBuilder.AppendFormat(@"""toWorkDay"": ""{0}"",", toWorkDay);
        jsonBuilder.Append(@"""topManagement"": null,");
        jsonBuilder.Append(@"""travelFrequency"": null,");
        jsonBuilder.Append(@"""vacationPolicy"": ""companyPolicy"",");
        jsonBuilder.Append(@"""workTime"": ""08:00~17:30"",");
        jsonBuilder.AppendFormat(@"""hiringDepartment"": ""{0}"",", hiringDepartment);
        jsonBuilder.AppendFormat(@"""hiringManager"": ""{0}"",", hiringManager);
        jsonBuilder.AppendFormat(@"""Examiners"": ""{0}"",", Examiners);
        jsonBuilder.AppendFormat(@"""recruiter"": ""{0}"",", recruiter);
        jsonBuilder.AppendFormat(@"""territory"": ""{0}"",", territory);
        jsonBuilder.AppendFormat(@"""workLocation"": ""{0}"",", workLocation);
        jsonBuilder.AppendFormat(@"""externalJobTitle"": ""{0}"",", externalJobTitle);
        //jsonBuilder.Append(@"""jobContacts"": [""tscadmin""],");
        jsonBuilder.AppendFormat(@"""jobContacts"": [""{0}""],", recruiter);
        jsonBuilder.Append(@"""predefinedProcesses"": [{");
        jsonBuilder.Append(@"""title"": ""主管面談"", ""examinations"": [{");
        //jsonBuilder.Append(@"""type"": ""videoInterview"", ""subject"": ""基礎面談"", ""duration"": 30,"); //20250609改type
        jsonBuilder.Append(@"""type"": ""onSiteInterview"", ""subject"": ""基礎面談"", ""duration"": 30,");
        jsonBuilder.Append(@"""examinerGuide"": ""請先自我介紹，再開始面談候選人."",");
        jsonBuilder.Append(@"""candidateGuide"": ""請準備一分鐘自我介紹.""");
        jsonBuilder.Append("}]},");
        jsonBuilder.Append(@"{""title"": ""適性測驗"", ""examinations"": [{");
        jsonBuilder.Append(@"""type"": ""onlineExam"", ""subject"": ""cpas"", ""duration"": 10, ");
        jsonBuilder.Append(@"""candidateGuide"": ""請於10分鐘內迅速以直覺完成所有題目，不可缺題。""");
        jsonBuilder.Append("}]}],");
        jsonBuilder.Append(@"""postingChannels"": [{""code"": ""careerSite""}, {""code"": ""jobBank104"", ""setting"": { ""subscribeToMatchingLetters"": false }}],");
        jsonBuilder.AppendFormat(@"""UID"": ""{0}"",", UID);
        jsonBuilder.AppendFormat(@"""otherInformation"": ""{0}""", otherInformation);
        jsonBuilder.Append("}");

        string json = jsonBuilder.ToString();
        var stopwatch = new Stopwatch(); // 計時器，用來計算 API 回應時間
        stopwatch.Start();

        try
        {
            HttpWebRequest request = (HttpWebRequest)WebRequest.Create(url);
            request.Method = "POST";
            request.ContentType = "application/json";
            request.PreAuthenticate = true;

            // 加入基本認證 Header
            string credentials = Convert.ToBase64String(Encoding.ASCII.GetBytes("tscadmin:tscadmin"));
            request.Headers["Authorization"] = "Basic " + credentials;

            // 轉換 JSON 為位元組
            byte[] byteArray = Encoding.UTF8.GetBytes(json);
            request.ContentLength = byteArray.Length;

            // 寫入資料到請求串流
            using (Stream dataStream = request.GetRequestStream())
            {
                dataStream.Write(byteArray, 0, byteArray.Length);
            }

            // 取得回應
            using (HttpWebResponse response = (HttpWebResponse)request.GetResponse())
            {
                stopwatch.Stop(); // 停止計時
                int responseTimeMs = (int)stopwatch.ElapsedMilliseconds;
                string responseStatus = ((int)response.StatusCode).ToString();

                using (Stream respStream = response.GetResponseStream())
                using (StreamReader reader = new StreamReader(respStream))
                {
                    string responseFromServer = reader.ReadToEnd();
                    Console.WriteLine("API 回應：" + responseFromServer);

                    // 預設錯誤訊息為空
                    string erroralertMessage = "";
                    bool isError = false;

                    try
                    {
                        var jsonResponse = JObject.Parse(responseFromServer);

                        if (jsonResponse["status"] != null)
                        {
                            responseStatus = jsonResponse["status"].ToString();
                        }

                        if (jsonResponse["message"] != null)
                        {
                            erroralertMessage = jsonResponse["message"].ToString();
                        }

                        if (responseStatus != "200")
                        {
                            isError = true;
                        }

                    }
                    catch
                    {
                        // JSON 無法解析，可依需求決定要不要設 error
                    }

                    // 儲存 Log
                    //SaveApiTransaction(UID, url, json, responseStatus, responseFromServer, responseTimeMs, erroralertMessage);

                    if (isError)
                    {
                        // 儲存 API 交易記錄
                        SaveApiTransaction(UID, url, json, responseStatus, responseFromServer, responseTimeMs, erroralertMessage);
                        return erroralertMessage;
                    }
                    else {

                        // 儲存 API 交易記錄
                        SaveApiTransaction(UID, url, json, responseStatus, responseFromServer, responseTimeMs, null);
                    }
                }
            }
        }
        catch (WebException ex)
        {
            stopwatch.Stop(); // 停止計時
            int responseTimeMs = (int)stopwatch.ElapsedMilliseconds;
            string errorText = "";

            if (ex.Response != null)
            {
                using (var stream = ex.Response.GetResponseStream())
                using (var reader = new StreamReader(stream))
                {
                    errorText = reader.ReadToEnd();
                    Console.WriteLine("錯誤詳細：" + errorText);
                }
            }

            Console.WriteLine("發生錯誤: " + ex.Message);

            // 儲存 API 交易記錄（錯誤情況）
            SaveApiTransaction(UID, url, json, "500", errorText, responseTimeMs, ex.Message);

            return ex.Message;
        }

        return "true";
    }

    /// <summary>
    /// 從資料庫重新載入表單數據
    /// </summary>
    /// <param name="formInstID">表單實例ID 或申請編號</param>
    /// <returns>完整的表單數據</returns>
    public Form014Data ReloadFormDataFromDatabase(string formInstID)
    {
        try
        {
            if (string.IsNullOrEmpty(formInstID))
            {
                _logSrv.Log(LogLevel.Warning, "ReloadFormDataFromDatabase: formInstID 為空");
                return null;
            }

            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
            {
                DataTable frm014Data = null;
                
                // 智能查詢：根據輸入類型調整查詢順序
                string[] querySqls;
                
                // 如果輸入的是純數字，需要找到對應的申請編號
                if (Regex.IsMatch(formInstID, @"^\d+$"))
                {
                    _logSrv.Log(LogLevel.Information, string.Format("檢測到數字 ID: {0}，嘗試查找對應的申請編號", formInstID));
                    
                    // 數字 ID：嘗試多種方式找到對應的申請編號
                    querySqls = new string[]
                    {
                        // 可能數字 ID 就是某些表的 FormInstID (但通常不是 FRM014)
                        string.Format("SELECT * FROM FRM014 WHERE FormInstID = '{0}'", formInstID),
                        
                        // 嘗試通過 APP_EFORM_COMMON 表的數字 ID 找到對應的 FRM014
                        string.Format(@"
                            SELECT f.* FROM FRM014 f 
                            INNER JOIN APP_EFORM_COMMON a ON f.FormInstID = a.ApplyNo 
                            WHERE a.FormInstID = '{0}'", formInstID),
                            
                        // 嘗試直接在 APP_EFORM_COMMON 中查找，然後關聯到 FRM014
                        string.Format(@"
                            SELECT f.* FROM FRM014 f 
                            WHERE f.FormInstID IN (
                                SELECT a.ApplyNo FROM APP_EFORM_COMMON a WHERE a.FormInstID = '{0}'
                            )", formInstID),
                            
                        // 嘗試通過序號欄位查找
                        string.Format("SELECT * FROM FRM014 WHERE FRM014_R7 LIKE '%{0}%'", formInstID),
                        
                        // 萬用查詢：任何包含該數字的記錄
                        string.Format(@"
                            SELECT * FROM FRM014 
                            WHERE FormInstID LIKE '%{0}%' 
                            OR FRM014_R7 LIKE '%{0}%'", formInstID)
                    };
                }
                else
                {
                    // 申請編號：優先查詢申請編號相關欄位
                    querySqls = new string[]
                    {
                        string.Format("SELECT * FROM FRM014 WHERE FormInstID = '{0}'", formInstID),
                        string.Format("SELECT * FROM FRM014 WHERE FRM014_R7 = '{0}'", formInstID),
                        string.Format("SELECT f.* FROM FRM014 f INNER JOIN APP_EFORM_COMMON a ON f.FormInstID = a.FormInstID WHERE a.ApplyNo = '{0}'", formInstID),
                        string.Format("SELECT * FROM FRM014 WHERE FRM014_R7 LIKE '%{0}%'", formInstID)
                    };
                }
                
                _logSrv.Log(LogLevel.Information, string.Format("開始智能查詢 FormInstID: {0}", formInstID));
                
                foreach (var sql in querySqls)
                {
                    try
                    {
                        _logSrv.Log(LogLevel.Information, string.Format("執行查詢: {0}", sql));
                        frm014Data = ee.ExecuteDataTable(sql);
                        if (frm014Data.Rows.Count > 0)
                        {
                            _logSrv.Log(LogLevel.Information, string.Format("成功找到記錄，使用查詢: {0}", sql));
                            break;
                        }
                    }
                    catch (Exception ex)
                    {
                        _logSrv.Log(LogLevel.Warning, string.Format("查詢失敗: {0}, 錯誤: {1}", sql, ex.Message));
                    }
                }
                
                // 保留原有的備用查詢邏輯
                if (frm014Data.Rows.Count == 0)
                {
                    _logSrv.Log(LogLevel.Information, "智能查詢未找到記錄，嘗試額外的查詢方式");
                    
                    var alternativeSqls = new string[]
                    {
                        string.Format("SELECT * FROM APP_EFORM_COMMON WHERE ApplyNo = '{0}'", formInstID)
                    };
                    
                    foreach (var sql in alternativeSqls)
                    {
                        try
                        {
                            _logSrv.Log(LogLevel.Information, string.Format("執行查詢: {0}", sql));
                            frm014Data = ee.ExecuteDataTable(sql);
                            if (frm014Data.Rows.Count > 0)
                            {
                                _logSrv.Log(LogLevel.Information, string.Format("成功找到記錄，使用查詢: {0}", sql));
                                break;
                            }
                        }
                        catch (Exception ex)
                        {
                            _logSrv.Log(LogLevel.Warning, string.Format("查詢失敗: {0}, 錯誤: {1}", sql, ex.Message));
                        }
                    }
                }
                
                if (frm014Data.Rows.Count == 0)
                {
                    _logSrv.Log(LogLevel.Warning, string.Format("所有查詢方式都無法找到記錄: {0}", formInstID));
                    return null;
                }

                // 獲取實際的 FormInstID（可能從 frm014Data 中取得）
                string actualFormInstID = formInstID;
                if (frm014Data.Rows.Count > 0)
                {
                    var actualFormInstIdFromDB = GetStringValue(frm014Data.Rows[0], "FormInstID");
                    if (!string.IsNullOrEmpty(actualFormInstIdFromDB))
                    {
                        actualFormInstID = actualFormInstIdFromDB;
                        _logSrv.Log(LogLevel.Information, string.Format("從資料庫取得實際 FormInstID: {0}", actualFormInstID));
                    }
                }
                
                // 從 APP_EFORM_COMMON 表載入數據
                var commonSql = string.Format(@"
                    SELECT * FROM APP_EFORM_COMMON WHERE FormInstID = '{0}'", actualFormInstID);
                var commonData = ee.ExecuteDataTable(commonSql);
                
                // 如果用實際 FormInstID 找不到，再嘗試用原始輸入值查詢
                if (commonData.Rows.Count == 0 && actualFormInstID != formInstID)
                {
                    commonSql = string.Format(@"
                        SELECT * FROM APP_EFORM_COMMON WHERE FormInstID = '{0}' OR ApplyNo = '{0}'", formInstID);
                    commonData = ee.ExecuteDataTable(commonSql);
                }

                // 建構 Form014Data 物件
                var formData = new Form014Data();
                formData.FRM014 = new FRM014();
                formData.APP_EFORM_COMMON = new APP_EFORM_COMMON();

                // 填充 FRM014 數據
                if (frm014Data.Rows.Count > 0)
                {
                    var row = frm014Data.Rows[0];
                    formData.FRM014.FormInstID = GetStringValue(row, "FormInstID");
                    formData.FRM014.CoCode = GetStringValue(row, "CoCode");
                    formData.FRM014.JobScript = GetStringValue(row, "JobScript");
                    formData.FRM014.ExtDutyScript = GetStringValue(row, "ExtDutyScript");
                    formData.FRM014.NeedQty = GetStringValue(row, "NeedQty");
                    formData.FRM014.JobType = GetStringValue(row, "JobType");
                    formData.FRM014.DeptNo = GetStringValue(row, "DeptNo");
                    formData.FRM014.ODEmpNo = GetStringValue(row, "ODEmpNo");
                    formData.FRM014.AgeS = GetStringValue(row, "AgeS");
                    formData.FRM014.AgeE = GetStringValue(row, "AgeE");
                    formData.FRM014.Sex = GetStringValue(row, "Sex");
                    formData.FRM014.EmpType = GetStringValue(row, "EmpType");
                    formData.FRM014.JobAddress = GetStringValue(row, "JobAddress");
                    formData.FRM014.Education = GetStringValue(row, "Education");
                    formData.FRM014.MajorNo1 = GetStringValue(row, "MajorNo1");
                    formData.FRM014.MajorNo2 = GetStringValue(row, "MajorNo2");
                    formData.FRM014.MajorNo3 = GetStringValue(row, "MajorNo3");
                    formData.FRM014.EnglishID = GetStringValue(row, "EnglishID");
                    formData.FRM014.JapaneseID = GetStringValue(row, "JapaneseID");
                    formData.FRM014.Certificate = GetStringValue(row, "Certificate");
                    formData.FRM014.ComputeSkill = GetStringValue(row, "ComputeSkill");
                    formData.FRM014.OtherScript = GetStringValue(row, "OtherScript");
                    
                    _logSrv.Log(LogLevel.Information, string.Format("成功載入 FRM014 數據 - JobScript: '{0}', JobType: '{1}'", 
                        formData.FRM014.JobScript ?? "NULL", 
                        formData.FRM014.JobType ?? "NULL"));
                }

                // 填充 APP_EFORM_COMMON 數據
                if (commonData.Rows.Count > 0)
                {
                    var row = commonData.Rows[0];
                    formData.APP_EFORM_COMMON.FormInstID = GetStringValue(row, "FormInstID");
                    formData.APP_EFORM_COMMON.Cocode = GetStringValue(row, "Cocode");
                    formData.APP_EFORM_COMMON.ApplyEmpNo = GetStringValue(row, "ApplyEmpNo");
                    formData.APP_EFORM_COMMON.ApplyDeptNO = GetStringValue(row, "ApplyDeptNO");
                    
                    _logSrv.Log(LogLevel.Information, "成功載入 APP_EFORM_COMMON 數據");
                }
                else
                {
                    // 如果沒有 APP_EFORM_COMMON 數據，使用 FRM014 中的基本資訊
                    formData.APP_EFORM_COMMON.FormInstID = actualFormInstID;
                    formData.APP_EFORM_COMMON.Cocode = formData.FRM014.CoCode;
                    _logSrv.Log(LogLevel.Information, "APP_EFORM_COMMON 數據不存在，使用 FRM014 中的基本資訊");
                }

                _logSrv.Log(LogLevel.Information, string.Format("✅ 重新載入表單數據完成 - Cocode: '{0}', FormInstID: '{1}', 輸入值: '{2}'", 
                    formData.APP_EFORM_COMMON.Cocode ?? "NULL", 
                    formData.APP_EFORM_COMMON.FormInstID ?? "NULL",
                    formInstID));

                return formData;
            }
        }
        catch (Exception ex)
        {
            _logSrv.Log(LogLevel.Warning, ex, "ReloadFormDataFromDatabase 發生錯誤");
            return null;
        }
    }

    /// <summary>
    /// 安全地從 DataRow 獲取字串值
    /// </summary>
    /// <param name="row">數據行</param>
    /// <param name="columnName">欄位名稱</param>
    /// <returns>字串值</returns>
    private string GetStringValue(DataRow row, string columnName)
    {
        try
        {
            if (row.Table.Columns.Contains(columnName) && row[columnName] != DBNull.Value)
            {
                return row[columnName].ToString();
            }
        }
        catch (Exception ex)
        {
            _logSrv.Log(LogLevel.Warning, string.Format("GetStringValue 錯誤 - 欄位: {0}, 錯誤: {1}", columnName, ex.Message));
        }
        return "";
    }

    /// <summary>
    /// 獲取 API 交易記錄狀態
    /// </summary>
    /// <param name="formInstID">表單實例ID</param>
    /// <returns>API 狀態描述</returns>
    public string GetAPITransactionStatus(string formInstID)
    {
        try
        {
            // 參數檢查
            if (string.IsNullOrEmpty(formInstID))
            {
                return "表單ID為空，無法查詢 API 狀態";
            }

            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
            {
                // 先檢查表是否存在
                var checkTableSql = "SELECT COUNT(*) FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'APITransactionLog'";
                var tableExists = Convert.ToInt32(ee.ExecuteScalar(checkTableSql));
                
                if (tableExists == 0)
                {
                    return "API 交易記錄表不存在，無法查詢狀態";
                }

                var sql = string.Format(@"
                    SELECT TOP 1 
                        ResponseStatus, 
                        ErrorMessage, 
                        RequestTime,
                        ResponseTime
                    FROM APITransactionLog 
                    WHERE UID = '{0}' 
                    ORDER BY RequestTime DESC", formInstID != null ? formInstID : "");

                var result = ee.ExecuteDataTable(sql);

                if (result.Rows.Count == 0)
                {
                    return "無 API 呼叫記錄";
                }

                var row = result.Rows[0];
                var status = row["ResponseStatus"] != null ? row["ResponseStatus"].ToString() : "";
                var errorMsg = row["ErrorMessage"] != null ? row["ErrorMessage"].ToString() : "";
                var requestTime = row["RequestTime"] != null ? row["RequestTime"].ToString() : "";
                var responseTime = row["ResponseTime"] != null ? row["ResponseTime"].ToString() : "";

                if (status == "200")
                {
                    return string.Format("API 呼叫成功（最後呼叫時間：{0}，回應時間：{1}ms）", 
                        requestTime != null ? requestTime : "未知", 
                        responseTime != null ? responseTime : "未知");
                }
                else
                {
                    return string.Format("API 呼叫失敗（狀態：{0}，錯誤：{1}，時間：{2}）", 
                        status != null ? status : "未知", 
                        errorMsg != null ? errorMsg : "無錯誤訊息", 
                        requestTime != null ? requestTime : "未知");
                }
            }
        }
        catch (Exception ex)
        {
            _logSrv.Log(LogLevel.Warning, ex, "GetAPITransactionStatus 發生錯誤");
            return "查詢 API 狀態時發生錯誤：" + ex.Message;
        }
    }

    /// <summary>
    /// 手動重新呼叫 PostAPI（提供額外的重試邏輯）
    /// </summary>
    /// <param name="formData">表單數據</param>
    /// <param name="retryReason">重試原因</param>
    /// <returns>呼叫結果</returns>
    public string RetryPostAPI(Form014Data formData, string retryReason = "手動重試")
    {
        try
        {
            // 獲取表單ID，確保不為 null
            var formInstID = (formData != null && formData.FRM014 != null) 
                ? (formData.FRM014.FormInstID != null ? formData.FRM014.FormInstID : "未知") : "未知";
            
            // 記錄重試原因
            _logSrv.Log(LogLevel.Information, string.Format("重新呼叫 PostAPI，表單ID：{0}，原因：{1}", 
                formInstID, retryReason != null ? retryReason : "未知"));

            // 呼叫原本的 PostAPI 方法
            var result = PostAPI(formData);

            // 額外的重試日誌
            if (result == "true")
            {
                _logSrv.Log(LogLevel.Information, string.Format("重新呼叫 PostAPI 成功，表單ID：{0}", formInstID));
            }
            else
            {
                _logSrv.Log(LogLevel.Warning, string.Format("重新呼叫 PostAPI 失敗，表單ID：{0}，錯誤：{1}", 
                    formInstID, result != null ? result : "未知錯誤"));
            }

            return result;
        }
        catch (Exception ex)
        {
            var errorMsg = "重新呼叫 PostAPI 時發生例外：" + ex.Message;
            _logSrv.Log(LogLevel.Warning, ex, errorMsg);
            return errorMsg;
        }
    }

    public class RequisitionPayload
    {
        public string[] externalJobCategories { get; set; }
        public string[] identityTypes { get; set; }
        public string[] internalJobCategories { get; set; }
        public object partTimeForms { get; set; }
        public object requiredCertificates { get; set; }
        public string[] requiredComputerSkills { get; set; }
        public string[] requiredDegrees { get; set; }
        public object requiredDrivingLicenses { get; set; }
        public object[] requiredLanguageSkills { get; set; }
        public object requiredMajors { get; set; }
        public string[] requiredSpecialities { get; set; }
        public string[] workShifts { get; set; }
        public object businessTrips { get; set; }
        public object confidential { get; set; }
        public object contractTerm { get; set; }
        public string employeeClassification { get; set; }
        public string employmentType { get; set; }
        public string estimatedGrade { get; set; }
        public object expatriate { get; set; }
        public string jobDescription { get; set; }
        public string jobPosition { get; set; }
        public string jobTitle { get; set; }
        public string jobScript { get; set; } // 將 jobScript 作為屬性
        public string otherRequirements { get; set; }
        public string remoteWork { get; set; }
        public object remoteWorkDescription { get; set; }
        public int requiredHeadcount { get; set; }
        public object requiredWorkExperienceLowerBound { get; set; }
        public object requiredWorkExperienceUpperBound { get; set; }
        public string salaryCurrency { get; set; }
        public double salaryLowerBound { get; set; }
        public string salaryType { get; set; }
        public double salaryUpperBound { get; set; }
        public bool shift { get; set; }
        public string toWorkDay { get; set; }
        public object topManagement { get; set; }
        public object travelFrequency { get; set; }
        public string vacationPolicy { get; set; }
        public string workTime { get; set; }
        public string hiringDepartment { get; set; }
        public string hiringManager { get; set; }
        public string Examiners { get; set; }
        public string recruiter { get; set; }
        public string territory { get; set; }
        public string workLocation { get; set; }
        public string externalJobTitle { get; set; }
        public string[] jobContacts { get; set; }
        public object[] predefinedProcesses { get; set; }
        public object[] postingChannels { get; set; }
        public int UID { get; set; }
        public string otherInformation { get; set; }
    }

    public void SaveApiTransaction(string formInstID, string requestUrl, string requestBody,
                               string responseStatus, string responseBody, int responseTimeMs,
                               string errorMessage)
    {
        // 只在 responseBody 不為空且包含 "error" 字串時，才進行後續操作
        if (!string.IsNullOrEmpty(responseBody) && responseBody.Contains("error"))
        {
            try
            {
                var jsonResponse = JObject.Parse(responseBody);

                // 使用傳統方式檢查 null 並擷取 status 和 message 的值
                if (jsonResponse["status"] != null)
                {
                    responseStatus = jsonResponse["status"].ToString();
                }

                if (jsonResponse["message"] != null)
                {
                    errorMessage = jsonResponse["message"].ToString();
                }
            }
            catch (Exception ex)
            {
                // 若解析過程中有錯誤，可以選擇記錄錯誤或使用預設值
                responseStatus = "Error parsing JSON";
                errorMessage = "Invalid JSON format";
            }



        }

        string sql = @"
    INSERT INTO FRM014_R7 
    (FormInstID, RequestURL, RequestBody, ResponseStatus, ResponseBody, ResponseTimeMs, CallTimestamp, ErrorMessage) 
    VALUES 
    (@FormInstID, @RequestURL, @RequestBody, @ResponseStatus, @ResponseBody, @ResponseTimeMs, GETDATE(), CONVERT(nvarchar(max), @ErrorMessage))
    ";

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParams = new
            {
                FormInstID = formInstID,
                RequestURL = requestUrl,
                RequestBody = requestBody,
                ResponseStatus = responseStatus,
                ResponseBody = responseBody,
                ResponseTimeMs = responseTimeMs,
                ErrorMessage = errorMessage ?? (object)DBNull.Value
            };

            ee.Execute(sql, sqlParams);
        }



    }


    //    public void SaveApiTransaction(string formInstID, string requestUrl, string requestBody,
    //                               string responseStatus, string responseBody, int responseTimeMs,
    //                               string errorMessage)
    //    {

    //        string sql = @"
    //INSERT INTO FRM014_R7 
    //(FormInstID, RequestURL, RequestBody, ResponseStatus, ResponseBody, ResponseTimeMs, CallTimestamp, ErrorMessage) 
    //VALUES 
    //(@FormInstID, @RequestURL, @RequestBody, @ResponseStatus, @ResponseBody, @ResponseTimeMs, GETDATE(), CONVERT(nvarchar(max), @ErrorMessage))
    //";
    //        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
    //        {
    //            var sqlParams = new
    //            {
    //                FormInstID = formInstID,
    //                RequestURL = requestUrl,
    //                RequestBody = requestBody,
    //                ResponseStatus = responseStatus,
    //                ResponseBody = responseBody,
    //                ResponseTimeMs = responseTimeMs,
    //                ErrorMessage = errorMessage ?? (object)DBNull.Value
    //            };

    //            ee.Execute(sql, sqlParams);
    //        }

    //    }



    /// <summary>
    /// 取得性別資料
    /// </summary>
    /// <returns></returns>
    public string GetSexDescription(string sex)
    {
        switch (sex)
        {
            case "0": return "男";
            case "1": return "女";
            case "2": return "不拘";
            default: return "未知";
        }
    }

    /// <summary>
    /// 取得公司別資料
    /// </summary>
    /// <returns></returns>
    public string GetCocodeTerritory(string cocode)
    {
        var str = !string.IsNullOrEmpty(cocode) ? " AND COCODE=:COCODE " : "";
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = string.Format("SELECT COABBV FROM DCD001$MASTER WHERE EIP_ACTIVE='Y' {0}", str);
            var sqlParams = new { COCODE = cocode };

            object result = ee.ExecuteScalar(sql, sqlParams);
            return result != null ? result.ToString() : null;
        }
    }
    /// <summary>
    /// 取得對外職務類別
    /// </summary>
    /// <param name="JobType"></param>
    /// <returns></returns>
    public string GetexternalJobCategories(string JobType)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"SELECT GoodHireID  FROM FRM014_R5 WHERE LocalType = 'JOBTYPE' AND GoodHireType = 'externalJobCategories' AND LocalID = @JobType");
            var sqlParams = new { JobType = JobType };
            var result = ee.ExecuteScalar(sql, sqlParams);
            if (result == null)
            {
                sql = string.Format(@"SELECT GoodHireID FROM FRM014_R5 WHERE LocalType = 'JOBTYPE' AND GoodHireType = 'externalJobCategories' AND LocalID = @JobType");
                result = ee.ExecuteScalar(sql, sqlParams);
            }
            return result != null ? result.ToString() : string.Empty;
        }
    }
    /// <summary>
    /// 取得對內職務類別
    /// </summary>
    /// <param name="JobType"></param>
    /// <returns></returns>
    public string GetinternalJobCategories(string JobType)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString)) //internalJobCategory
        {
            var sql = string.Format(@"SELECT GoodHireID  FROM FRM014_R5 WHERE LocalType = 'JOBTYPE' AND GoodHireType = 'internalJobCategories' AND LocalID = @JobType");
            var sqlParams = new { JobType = JobType };
            var result = ee.ExecuteScalar(sql, sqlParams);
            if (result == null)
            {
                sql = string.Format(@"SELECT GoodHireID FROM FRM014_R5 WHERE LocalType = 'JOBTYPE' AND GoodHireType = 'externalJobCategories' AND LocalID = @JobType");
                result = ee.ExecuteScalar(sql, sqlParams);
            }
            return result != null ? result.ToString() : string.Empty;
        }
    }
    /// <summary>
    /// 取得電腦技能要求
    /// </summary>
    /// <param name="COMPUTESKILL"></param>
    /// <returns></returns>
    public string GetrequiredComputerSkills(string COMPUTESKILL)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"SELECT GoodHireID  FROM FRM014_R5 WHERE LocalType = 'COMPUTESKILL' AND LocalID = @COMPUTESKILL");
            var sqlParams = new { COMPUTESKILL = COMPUTESKILL };
            var result = ee.ExecuteScalar(sql, sqlParams);
            if (result == null)
            {
                sql = string.Format(@"SELECT GoodHireID  FROM FRM014_R5 WHERE LocalType = 'COMPUTESKILL' AND LocalID = @COMPUTESKILL");
                result = ee.ExecuteScalar(sql, sqlParams);
            }
            return result != null ? result.ToString() : string.Empty;
        }
    }

    /// <summary>
    /// 取得科系要求
    /// </summary>
    /// <param name="Major"></param>
    /// <returns></returns>
    public string GetrequiredMajors(string Major)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"SELECT LocalName  FROM FRM014_R5 WHERE LocalType = 'Major' AND LocalID = @Major");
            var sqlParams = new { Major = Major };
            var result = ee.ExecuteScalar(sql, sqlParams);
            if (result == null)
            {
                sql = string.Format(@"SELECT LocalName  FROM FRM014_R5 WHERE LocalType = 'Major' AND LocalID = @Major");
                result = ee.ExecuteScalar(sql, sqlParams);
            }
            return result != null ? result.ToString() : string.Empty;
        }
    }

    /// <summary>
    /// 取得學歷要求
    /// </summary>
    /// <param name="Education"></param>
    /// <returns></returns>
    public string GetrequiredDegrees(string Education)
    {
        if (string.IsNullOrWhiteSpace(Education))
            return string.Empty;

        // 建立學歷對應表
        Dictionary<string, string> educationMapping = new Dictionary<string, string>
    {
        { "1", "juniorCollege" },
        { "2", "bachelor" },
        { "3", "master" },
        { "4", "doctorate" },
        { "6", "bachelor" },
        { "7", "highSchool" }
    };

        // 解析 Education 參數並轉換為對應的學歷名稱
        var degrees = Education.Split(',')
                               .Select(e => e.Trim())
                               .Where(e => educationMapping.ContainsKey(e))
                               .Select(e => educationMapping[e])
                               .Distinct()
                               .ToList();

        return string.Join(", ", degrees);
    }
    /// <summary>
    /// 寫入API回應內容到R表
    /// </summary>
    /// <param name="Major"></param>
    /// <returns></returns>
    public string updateResponseFromServer(string VAL1, string val2,string val3)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {

            return "";
        }
    }

    /// <summary>
    /// 取得部門主管
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns> 
    public string GetLeader(string cocode, string deptno)
    {
        var sql = "select leader from DCD002$Master where cocode= :cocode and deptno= :deptno";
        var sqlParams = new
        {
            cocode = cocode,
            deptno = deptno,
        };
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var result = ee.ExecuteScalar(sql, sqlParams);

            return Convert.ToString(result);
        }
    }

    /// <summary>
    /// 取得證照要求
    /// </summary>
    /// <param name="Certificates"></param>
    /// <returns></returns>
    //public string GetrequiredCertificates()
    //{
    //    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
    //    {
    //        var sql = string.Format(@"SELECT GoodHireID  FROM FRM014_R5 WHERE LocalType = 'Certificates'");

    //    }
    //}

}