using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using Oracle.ManagedDataAccess.Client;

/// <summary>
/// FRM014Service 的摘要描述
/// </summary>
public class FRM014Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "014";

    public FRM014Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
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
        if (cocode == "H")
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
        else if (cocode == "X" || cocode == "J23" || cocode == "J23")
        {
            string HR_Assist = _procSrv.GetBPRoleUser(cocode, "HR_Assist2");
            sql = string.Format(@"
            select distinct cocode, empno, empnamec, empno || ' ' || empnamec as empno_empnamec, empnamee 
            from dcd003$master 
            where cocode = '{0}'  
            and quitdate is null
            and empno = '{1}'", cocode, empno);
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

            sql = string.Format(@"
            select distinct cocode, empno, empnamec, empno || ' ' || empnamec as empno_empnamec, empnamee 
            from (select cocode, empno, empnamec, empnamee from dcd003$master 
where cocode='A' and quitdate is null and estatus <> '3' 
and deptno in ('00230','00231','00232','00233') and empno not in '{0}'
  union
select cocode, empno, empnamec, empnamee from dcd003$master where cocode = 'A' and empno = '{1}' and quitdate is null and estatus <> '3')
order by empno
", empno, OOODOHRAssist);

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

            // 檢查是否符合指定公司別
            if (new[] { "M", "H", "K", "P", "L", "R" }.Contains(cocode))
            {
                // 使用指定的部門號碼進行查詢
                var deptnos = new[] { "06100", "06200", "06300", "06400", "06500", "06600" };

                foreach (var deptno in deptnos)
                {
                    sqla = @"
                select :DeptNo deptno, b.coabbv as deptabbv, 
                       :DeptNo || ' ' || b.coabbv as CombinedField, 
                       b.coabbv as deptnamec 
                from dcd002$master a 
                inner join dcd001$master b on a.cocode = b.cocode 
                where a.cocode = :CoCode and rownum = 1";

                    var sqlParams = new { DeptNo = deptno, CoCode = cocode };
                    Console.WriteLine("Executing SQL: " + sqla); // 輸出查詢語句以檢查
                    DataTable tempDt = ee.ExecuteDataTable(sqla, sqlParams);
                    dt.Merge(tempDt);
                }
            }
            else
            {
                // 如果不符合指定公司別，使用常規查詢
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
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.UMDBConnString))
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

    //public DataTable GetR1TYPE(string cocode)//科系
    //{
    //    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
    //    {
    //        var sql = string.Format(@"
    //                            select MajorName from FRM014_R1 where CoCode  = '{0}' and Status ='A' order by OrderSq
    //    ", cocode);

    //        return ee.ExecuteDataTable(sql);

    //    }

    //}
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

    //095


    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationA(Form014Data formData)
    {
        var bpChainId = "";

        //var bpChainId = "supers-0";
        var gotoEList = new List<string>
        {
            _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "CEO"),
            _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman"),
            _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman")
        };

        //var Grade = formData.APP_EFORM_COMMON.Dclass;
        var valGrade = formData.FRM014.DutyScript;
        var Grade = valGrade.Substring(0, 2);
        int gradeValue;
        if (int.TryParse(Grade, out gradeValue) && gradeValue >= 6)
        {
            bpChainId = "supers-0";//董事長
        }
        else {
            bpChainId = "supers-3";//總經理
        }
        if (formData.APP_EFORM_COMMON.Cocode.Equals("A01") || formData.APP_EFORM_COMMON.Cocode.Equals("J18")) {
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
                bpChainId = "supers-3";//總經理
            }
        }
        if (formData.APP_EFORM_COMMON.Cocode.Equals("J07") || formData.APP_EFORM_COMMON.Cocode.Equals("J17"))
        {
            bpChainId = "supers-0";
        }
        if (formData.APP_EFORM_COMMON.Cocode.Equals("J23")) {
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
        var valGrade = formData.FRM014.DutyScript;
        var Grade = valGrade.Substring(0, 2);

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
                bpChainId = "supers-3";//總經理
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

        var signUsers = new List<string>();

        // 如果nextUsers中包含這三個簽核人員，就把他們加到signUsers中
        if (nextUsers.Contains(ceo)) signUsers.Add(ceo);
        if (nextUsers.Contains(chairman)) signUsers.Add(chairman);
        if (nextUsers.Contains(groupChairman)) signUsers.Add(groupChairman);
        //預設公司別內部職等大於6職等+董事長
        if (gradeValue >= 5)
        {
            if (!signUsers.Contains(chairman))
            {
                signUsers.Add(chairman);
            }
        }
        //湛能科技(X)、上海崇誠(T)、蘇州崇越(Z)、新加坡(G)=>1. 集董不簽核(A-031.19.76)20240430 賴董於20240417代理集團董事長一職
        if (formData.APP_EFORM_COMMON.Cocode.Equals("X") || formData.APP_EFORM_COMMON.Cocode.Equals("T") || formData.APP_EFORM_COMMON.Cocode.Equals("Z") || formData.APP_EFORM_COMMON.Cocode.Equals("G")) {
            signUsers.Remove(groupChairman);
        }
        // 在J10公司且生活職等大於等於5的情況下，將董事長加入簽核列表
        if (formData.APP_EFORM_COMMON.Cocode.Equals("J10") && gradeValue >= 5)
        {
            if (!signUsers.Contains(chairman))
            {
                signUsers.Add(chairman);
            }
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
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;

        return nextUser;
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
    /// 取得姓名(工號)資料
    /// </summary>
    /// <param name="cocode">公司別</param>
    /// <param name="empno">工號</param>
    /// <returns></returns>
    public DataTable BindEmployee(string cocode, string empno = "")
    {
        var str = !string.IsNullOrEmpty(empno) ? " AND E.EMPNO=:EMPNO " : " ";
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = string.Format(@"SELECT E.COCODE,E.EMPNO,E.EMPNAMEC,E.EMPNAMEC||'('||E.EMPNO||')' EMPLOYEE, E.DEPTNO, D.DEPTABBV, E.LEADER, E.DUTYSCRIPT, E.DCLASS, 
                                    E.JOB_TYPE FROM DCD003$MASTER E, DCD002$MASTER D 
                                    WHERE E.COCODE=D.COCODE AND E.DEPTNO=D.DEPTNO 
                                    AND E.DEPTNO NOT LIKE '*%' AND E.QUITDATE IS NULL AND E.ESTATUS <> '3' AND 
                                    E.EMPNO NOT IN ('00002','00003') 
                                    AND E.EMPNO NOT LIKE '?%' AND E.EMPNO NOT LIKE '*%' AND E.EMPNO NOT LIKE '#%' 
                                    AND E.EMPNO NOT LIKE '!%' AND E.EMPNO NOT LIKE '*%' 
                                    AND E.COCODE=:COCODE" + str + "ORDER BY E.DEPTNO, E.EMPNO");
            var sqlParams = new { COCODE = cocode, EMPNO = empno };
            return ee.ExecuteDataTable(sql, sqlParams);
        }
    }


}