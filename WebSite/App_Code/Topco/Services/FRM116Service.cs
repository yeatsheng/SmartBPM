using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;


/// <summary>
/// FRM116Service 的摘要描述
/// </summary>
public class FRM116Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    public FRM116Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _logSrv = new LogService();
        _procSrv = new ProcessService();
    }

    /// <summary>
    /// 取得離職同仁及行政承辦資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationA(Form116Data formData)
    {
        var Assest = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Assest"); //行政承辦
        var nextUsers = formData.FRM116.QuitUser + ";" + Assest;
        return nextUsers;
    }
    /// <summary>
    /// 取得Finish行政承辦資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationFinish(Form116Data formData)
    {
        var Assest = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Assest"); //行政承辦

        //task10659移除離職同仁QuitUser
        var nextUsers = Assest;
        return nextUsers;
    }
    /// <summary>
    /// 取得會簽交接人資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationC(Form116Data formData)
    {
        var nextUser = string.Join(";", formData.FRM116_D1.Select(u => u.Receriver).Distinct());

        if (string.IsNullOrEmpty(nextUser)) return string.Empty;

        return nextUser;
    }
    /// <summary>
    /// 取得預設MIS硬體指派人資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationD(Form116Data formData)
    {
        var nextUsers = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Computer_Admin");

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    /// <summary>
    /// 加入下一個MIS硬體指派人資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationD_Plus(Form116Data formData)
    {
        string[] DestinationUserD = null;
        string[] PointSendUser = null;
        var nextUsers = formData.FRM116.DestinationUserD;

        if (!string.IsNullOrEmpty(formData.FRM116.DestinationUserD))
        {
            DestinationUserD = formData.FRM116.DestinationUserD.Split(';');
        }
        if (!string.IsNullOrEmpty(formData.FRM116.PointSendUser))
        {
            PointSendUser = formData.FRM116.PointSendUser.Split(';');
        }
        if (DestinationUserD != null && PointSendUser != null && DestinationUserD.Last() != PointSendUser.Last())
        {
            nextUsers = string.Join(";", DestinationUserD.Concat(new[] { PointSendUser.Last() }));
        }
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }

    /// <summary>
    /// 取得離職同仁資料
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetcQuitUser()
    {
        DataTable dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = string.Format(@"select distinct a.cocode, a.empno, a.empnamec,a.empnamee, b.g_deptno, b.deptno, b.deptabbv,quitdate,empno || ' ' || empnamec as acText, a.leader
                                        from dcd003$master a,dcd002$master b
                                        where a.cocode=b.cocode and a.deptno = b.deptno and a.estatus<>'3' and a.cocode 
                                        in (Select c.cocode from dcd001$master c where c.eip_active = 'Y' and c.cocode not in ('C','I'))
                                        order by empno
                                        ");
            dt = ee.ExecuteDataTable(sql);
        }

        return dt;
    }

       
    /// <summary>
    /// 取得交接人指派人員 資料
    /// </summary>
    /// <param></param>
    /// <returns></returns>
    public DataTable GetPointSendUser()
    {
        DataTable dt = new DataTable();

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = string.Format(@"select distinct a.cocode, a.empno, a.empnamec,a.empnamee, b.g_deptno, b.deptno, b.deptabbv,quitdate,empno || ' ' || empnamec as acText
                                    from dcd003$master a,dcd002$master b
                                    where a.cocode=b.cocode and a.deptno = b.deptno and a.estatus<>'3' and a.cocode 
                                    in (Select c.cocode from dcd001$master c where c.eip_active = 'Y' and c.cocode not in ('C','I'))
                                    and quitdate is null
                                    order by empno
                                    ");
            dt = ee.ExecuteDataTable(sql);
        }

        return dt;
    }
    /// <summary>
    /// 取得資產資料
    /// </summary>
    /// <param></param>
    /// <returns></returns>
    public DataTable GetAssets(string empnamec, string empno)
    {
        DataTable dt = new DataTable();
        DataTable dtUM = new DataTable();
        DataTable dtTT = new DataTable();
        DataTable dtListed = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"select CoCode from TOPCO_BPM.dbo.APP_COCODE_SETTINGS where IsOnTT=1");
            dtListed = ee.ExecuteDataTable(sql);
        }
        if (!(String.IsNullOrEmpty(empno)))
        {
            if (dtListed.Rows.Count > 0)
            {
                dtUM = GetGreenData(dtListed, empnamec, empno);
                if (dtUM.Rows.Count > 0)
                {
                    dt.Merge(dtUM);
                }
            }
            if (dtListed.Rows.Count > 0)
            {
                dtTT = GetTTData(dtListed, empno);
                if (dtTT.Rows.Count > 0)
                {
                    dt.Merge(dtTT);
                }
            }
        }
        return dt;
    }
    /// <summary>
    /// 取得離職主管資料
    /// </summary>
    /// <param></param>
    /// <returns></returns>
    public DataTable GetLeader(string cocode, string empno)
    {
        DataTable dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sqlParams = new { cocode = cocode, empno = empno };
            var sql = string.Format(@"select distinct empno,empnamec from DCD003$Master
                     where cocode= :cocode and empno in( select leader from DCD003$Master where cocode= :cocode and empno= :empno)");
            dt = ee.ExecuteDataTable(sql, sqlParams);
        }
        return dt;
    }
    /// <summary>
    /// 取得綠色ERP資產資料
    /// </summary>
    /// <param></param>
    /// <returns></returns>
    public DataTable GetGreenData(DataTable dtTemp, string empnamec, string empno)
    {
        DataTable dt = new DataTable();
        DataTable dtUM = new DataTable();
        try
        {
            string[] cocode = new string[] { "A", "J07", "S", "L" };
            for (int i = 0; i < cocode.Length; i++)
            {
                try
                {
                    using (var umdbee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode[i]))
                    {
                        var sqlParams = new { empno = empno };
                        var SQLCoCodeTemp = "";
                        if (dtTemp.Rows.Count > 0)
                        {
                            SQLCoCodeTemp = "AND NOT (a.cocode IN(" + string.Join(",", dtTemp.AsEnumerable()
                                       .Select(row => "'" + row["CoCode"].ToString() + "'")) + ")  AND a.asno NOT LIKE 'S%')";
                        }
                        var sqlTemp = dtTemp.Rows.Count > 0 ? " AND a.asno LIKE 'S%' " : "";
                        var sql = string.Format(@"SELECT a.cocode, a.asno, a.keepuser, a.keepdeptno, a.storage, a.astype, a.gltype, a.glsort, a.memo, a.spec2, 
                                    case when  nvl(d.asdesc, '^') != '^' then a.asdesc || '::' || d.asdesc else a.asdesc end asdesc, 
                                    b.deptabbv keepdeptnon, c.empnamec keepusern, d.asno_seq, 
                                    d.asdesc c_asdesc, d.spec1 AS c_spec1, TO_CHAR(d.qty) c_qty, d.unit c_unit, '' as Receriver,'' as ReceriverName,e.COABBV 
                                    FROM ( 
                                    SELECT cocode, asno, asdesc, keepuser, keepdeptno, STORAGE, astype, 
                                    gltype, glsort, memo, spec2 
                                    FROM dfx011 
                                    WHERE cocode in ( select cocode from dcd003 where empno = :empno  ) 
                                    AND asstatus = '0' 
                                    AND 
                                    (  
                                    keepuser = :empno 
                                    OR (memo LIKE '%"" + memo + ""%' OR memo2 LIKE '%{1}%') 
                                    )
                                    UNION 
                                    SELECT cocode, asno, asdesc, keepuser, keepdeptno, STORAGE, astype, 
                                    gltype, glsort, memo, spec2 
                                    FROM dfx011 
                                    WHERE cocode = 'A'  
                                    AND asstatus = '0' 
                                    AND 
                                    (   
                                    keepuser = :empno  
                                    OR (memo LIKE '%"" + memo + ""%' OR memo2 LIKE '%{1}%') 
                                    )       
                                    UNION 
                                    SELECT a.cocode, a.asno, asdesc || '-' || memo as asdesc, c.empno as keepuser, '' as keepdeptno, 
                                    a.storage,'' astype,'' gltype,'' glsort, memo,'' spec2 
                                    FROM dfx075 a 
                                    LEFT JOIN dcd003 c on a.cocode = c.cocode and a.empno = c.empno 
                                    WHERE a.asstatus = 0 
                                    AND a.empno = :empno 
                                    ) a, 
                                    dcd002 b,
                                    dcd003 c,
                                    dfx012 d , dcd001 e
                                    WHERE a.cocode = b.cocode(+)
                                    AND a.keepdeptno = b.deptno(+)
                                    AND a.cocode = c.cocode(+)
                                    AND a.keepuser = c.empno(+)
                                    AND a.cocode = d.cocode(+)
                                    AND a.asno = d.asno(+)
                                    AND (d.stop_date(+) IS NULL)
                                    AND e.cocode = a.cocode 
                                    {0}
                                    ORDER BY a.STORAGE, a.glsort, a.asno, a.asno, d.asno_seq", SQLCoCodeTemp, empnamec);
                        dtUM.Clear();
                        dtUM = umdbee.ExecuteDataTable(sql, sqlParams);

                        if (dtUM.Rows.Count > 0)
                        {
                            dt.Merge(dtUM);
                        }
                    }
                }
                catch (Exception ex)
                {
                    _logSrv.Log(LogLevel.Warning, ex, string.Format("資產交接單發單查詢綠色ERP資料失敗,{0}", ex.ToString()));
                }
            }

        }
        catch (Exception ex)
        {
            _logSrv.Log(LogLevel.Warning, ex, string.Format("資產交接單發單查詢綠色ERP資料失敗,{0}", ex.ToString()));
        }
        return dt;
    }
    /// <summary>
    /// 取得TT資產資料
    /// </summary>
    /// <param></param>
    /// <returns></returns>
    public DataTable GetTTData(DataTable dtTemp, string empno)
    {
        DataTable dt = new DataTable();
        DataTable dtTT = new DataTable();
        try
        {
            using (var t01prodee = _dbSrv.CreateExecutionEngine("T01ConnString"))
            {
                var Params = new { empno = empno };
                for (int i = 0; i < dtTemp.Rows.Count; i++)
                {
                    var sqlTemp = "";
                    dtTT.Clear();
                    var cocodeTemp = dtTemp.Rows[i]["CoCode"].ToString();
                    if (cocodeTemp == "L" || cocodeTemp == "H")
                    {
                        cocodeTemp += "XX";
                    }
                    sqlTemp += string.Format(@" select substr(a.faj24,1,3) cocode, a.faj02 asno, a.faj19 keepuser, substr(a.faj20,4,5) keepdeptno, d.faf02 storage, '' astype, 
                                               '' gltype, '' glsort, '' memo, '' spec2, a.faj06 asdesc, b.gem02 keepdeptnon, c.gen02 keepusern, '' asno_seq, 
                                                '' c_asdesc, '' c_spec1, TO_CHAR(0) c_qty, a.faj18 c_unit, '' as Receriver, '' as ReceriverName, e.azp02 COABBV  
                                               from {0}.faj_file a 
                                               left join {0}.gem_file b on a.faj20 = b.gem01 
                                               left join {0}.gen_file c on a.faj19 = c.gen01 
                                               left join {0}.faf_file d on a.faj21 = d.faf01 
                                               left join {0}.gem_file f on a.faj24 = f.gem01 
                                               left join DS.azp_file e on substr(a.faj24,1,3) = e.azp01 
                                               where ((a.faj02 like 'A%' and ta_faj01 is null) or a.faj02 like 'B%' or a.faj02 like 'C%' or a.faj02 like 'E%') 
                                               AND NOT EXISTS( SELECT fbg00 FROM {0}.fbg_file, {0}.fbh_file WHERE fbg01 = fbh01 AND fbg00='1' AND fbh03 = a.faj02 AND fbgpost='Y') 
                                               AND NOT EXISTS( SELECT fbe01 FROM {0}.fbe_file, {0}.fbf_file WHERE fbe01 = fbf01 AND fbf03 = a.faj02 AND fbepost='Y') 
                                               and a.faj19 = :empno 
                                               order by a.faj02", cocodeTemp);

                    try
                    {
                        if (cocodeTemp.Contains("H"))
                        {
                            using (var t02prodee = _dbSrv.CreateExecutionEngine("T02ConnString"))
                            {
                                dtTT = t02prodee.ExecuteDataTable(sqlTemp, Params);
                            }
                        }
                        else
                        {
                            dtTT = t01prodee.ExecuteDataTable(sqlTemp, Params);
                        }
                    }
                    catch (Exception ex)
                    {
                        _logSrv.Log(LogLevel.Warning, ex, string.Format("資產交接單發單查詢TT資料失敗,{0}", ex.ToString()));
                    }
                    if (dtTT.Rows.Count > 0)
                    {
                        dt.Merge(dtTT);
                    }
                }
            }
        }
        catch (Exception ex)
        {
            _logSrv.Log(LogLevel.Warning, ex, string.Format("資產交接單發單查詢TT資料失敗,{0}", ex.ToString()));
        }
        return dt;
    }
    /// <summary>
    /// 取得MIS硬體指派人資料
    /// </summary>
    /// <param></param>
    /// <returns></returns>

    public IEnumerable<FRM116_Computer> GetMis(Form116Data formData)
    {
        var result = new List<FRM116_Computer>().AsEnumerable();
        string[] TempArray = new string[0];
        string[] MisArray = null;
        var Computer_Admin = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Computer_Admin");
        var Computer = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Computer");

        if (!string.IsNullOrEmpty(Computer_Admin))
        {
            TempArray = TempArray.Concat(Computer_Admin.Split(';')).ToArray();
        }
        if (!string.IsNullOrEmpty(Computer))
        {
            TempArray = TempArray.Concat(Computer.Split(';')).ToArray();
        }
        if (TempArray != null && TempArray.Length > 0)
        {
            MisArray = TempArray.Distinct().ToArray();
            string userTemp = string.Join(",", MisArray.Select(s => String.Format("'{0}'", s)));

            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
            {
                var sqlParams = new { cocode = formData.APP_EFORM_COMMON.Cocode };
                var sql = string.Format(@"select empno,empnamec from dcd003$master where empno in({0}) and cocode=:cocode", userTemp);
                result = ee.Query<FRM116_Computer>(sql, sqlParams);
            }
        }
        return result;
    }

    public string GetLeaveDate(string cocode, string empno)
    {
        string LeaveDate = "";
        var Params = new { cocode = cocode, empno = empno };
       
        string sqlMain = @" SELECT TOP 1 CONVERT(NVARCHAR,LeaveDate,111) AS LeaveDate FROM [TOPCO_EFORM].[dbo].[FRM141]
                        WHERE Status <> 'DELETED' AND (YEAR(LeaveDate) >= YEAR(GETDATE())
                        OR (LeaveDate BETWEEN DATEADD(MM,-1,DATEADD(YY,DATEDIFF(YY,0,GETDATE()),0)) AND DATEADD(DAY,-1,DATEADD(YY,DATEDIFF(YY,0,GETDATE()),0))))
                        AND Cocode=@Cocode AND QuitEmpno=@Empno ORDER BY LeaveDate DESC ";
        
        string sqlOther = @" SELECT TOP 1 LeaveDate FROM
                    (SELECT CONVERT(NVARCHAR,StopDate,111) AS LeaveDate FROM [TOPCO_EFORM].[dbo].[FRM026]
                    WHERE (Status <> 'DELETED' AND  Status <> 'TEMPORARY') AND Action <> 'REJECT' AND (YEAR(StopDate) >= YEAR(GETDATE())
                    OR (StopDate BETWEEN DATEADD(MM,-1,DATEADD(YY,DATEDIFF(YY,0,GETDATE()),0)) AND DATEADD(DAY,-1,DATEADD(YY,DATEDIFF(YY,0,GETDATE()),0))))
                    AND Cocode=@Cocode AND QuitEmpno=@Empno
                    UNION
                    SELECT CONVERT(NVARCHAR,NetStopDate,111) AS LeaveDate FROM [TOPCO_EFORM].[dbo].[FRM042]
                    WHERE (Status <> 'DELETED' AND Status <> 'TEMPORARY') AND Action <> 'REJECT' AND (YEAR(NetStopDate) >= YEAR(GETDATE())
                    OR (NetStopDate BETWEEN DATEADD(MM,-1,DATEADD(YY,DATEDIFF(YY,0,GETDATE()),0)) AND DATEADD(DAY,-1,DATEADD(YY,DATEDIFF(YY,0,GETDATE()),0))))
                    AND Cocode=@Cocode AND LeaveEmpno=@Empno) M
                    ORDER BY LeaveDate DESC ";
        
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var MainResult = new List<FRM116_LeaveDate>().AsEnumerable();
            var OtherResult = new List<FRM116_LeaveDate>().AsEnumerable();
            MainResult = ee.Query<FRM116_LeaveDate>(sqlMain, Params);
            if (MainResult.Count() >0)
            {
                LeaveDate = MainResult.FirstOrDefault().LeaveDate;
                return LeaveDate;
            }
            OtherResult = ee.Query<FRM116_LeaveDate>(sqlOther, Params);
            if (OtherResult.Count() > 0)
            {
                LeaveDate = OtherResult.FirstOrDefault().LeaveDate;
                return LeaveDate;
            }
        }
        return LeaveDate;
    }
}