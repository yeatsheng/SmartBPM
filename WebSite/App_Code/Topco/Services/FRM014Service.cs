using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using Oracle.ManagedDataAccess.Client;
using Topco.Utility.Services;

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




}