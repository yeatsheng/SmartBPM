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
    private const string FORM_ID = "116";
    public FRM116Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _logSrv = new LogService();
        _procSrv = new ProcessService();    
    }
   
    /// <summary>
    /// 取得離職同仁及行政承辦的簽核資訊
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
    /// 取得會簽交接人的簽核資訊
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
    /// 取得階層主管的簽核資訊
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
    public string GetAllUsersInStationD_Plus(Form116Data formData)
    {
        List<string> UserA = new List<string>();
        List<string> UserTemp = new List<string>();
        if (!string.IsNullOrEmpty(formData.FRM116.DestinationUserD))
        {
            UserA = formData.FRM116.DestinationUserD.Split(';').ToList();
        }
        var Users = "";
        if (!string.IsNullOrEmpty(formData.FRM116.PointSendUser)) {
            var PointSendUser=formData.FRM116.PointSendUser.Split(';');
            Users = PointSendUser[PointSendUser.Length - 1];
        }
       
        if (!string.IsNullOrEmpty(Users) && UserA[UserA.Count-1]!= Users)
        {
            UserA.Add(Users);
        }
        UserTemp = UserA.ToList();
        var nextUsers = string.Join(";", UserTemp.ToArray());

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    public string SetDataStationFinish(Form116Data formData)
    {
        return string.Empty;
        //DateTime now = DateTime.Now;
        //using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, formData.APP_EFORM_COMMON.Cocode))
        //{
        //    try
        //    {
        //        ee.BeginTransaction();
        //        var datasql = string.Format(@"select * from FRM175 where FORMINSTID = '{0}'",formData.APP_EFORM_COMMON.FormInstID);
        //        var data = ee.ExecuteScalar(datasql);
        //        var dataNum = Convert.ToInt32(data);
        //        if (dataNum == 0)
        //        {
        //            var sql = string.Format(@"insert into FRM175 (COCODE ,FORMINSTID, EVALCATE, SUPPLIERNAME, XDATE, XTIME, ASPX_NAME) 
        //                            values (:CoCode,:FormInstID,:EvalCate,:SupplierName,:XDate,:XTime,:ASPX_NAME)");
        //            var sqlParams = new { CoCode = formData.APP_EFORM_COMMON.Cocode, FormInstID= formData.APP_EFORM_COMMON.FormInstID, EvalCate = formData.FRM116.EvalCate,
        //                SupplierName=formData.FRM116.SupplierName, XDate = now.ToString("yyyyMMdd"), XTime = now.ToString("HH:mm:ss"),
        //                ASPX_NAME= "/yzsoft/forms/Read.aspx?tid="+formData.APP_EFORM_COMMON.TaskID
        //            };
        //            ee.Execute(sql, sqlParams);
        //            ee.Commit();
        //        }
                
        //        return "true";
        //    }
        //    catch (Exception ex)
        //    {
        //        ee.Rollback();
        //        _logSrv.Log(LogLevel.Warning, ex, string.Format("歸檔資料異動處置失敗,{0},{1}", formData.APP_EFORM_COMMON.FormInstID, ex.ToString()));
        //        return string.Empty;
        //    }
        //}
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
            var sql = string.Format(@"select distinct a.cocode, a.empno, a.empnamec,a.empnamee, b.g_deptno, b.deptno, b.deptabbv,a.quitdate,a.empno || ' ' || a.empnamec as acText,a.leader as QuitUserLeader,c.empnamec as QuitUserLeaderName
                                    from dcd003$master a,dcd002$master b,dcd003$master c
                                    where a.cocode=b.cocode and a.deptno = b.deptno and a.estatus<>'3' and a.leader=c.empno and a.cocode 
                                    in (Select c.cocode from dcd001$master c where c.eip_active = 'Y' and c.cocode not in ('C','I'))
                                    order by empno");
            dt = ee.ExecuteDataTable(sql);
        }

        return dt;
    }

    /// <summary>
    /// 取得分案指定人員 資料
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

    public DataTable GetAssets(string cocode, string empno)
    {
        DataTable dt = new DataTable();
        DataTable dtUM = new DataTable();
        DataTable dtTT = new DataTable();
        DataTable dtTemp = new DataTable();
        if (!(String.IsNullOrEmpty(cocode) || String.IsNullOrEmpty(empno)))
        {
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
            {

                var sqlParams = new { cocode = cocode };
                var sql = string.Format(@"select 1 from TOPCO_BPM.dbo.APP_COCODE_SETTINGS where IsOnTT=1 and CoCode=@cocode");
                dtTemp = ee.ExecuteDataTable(sql, sqlParams);
                if (dtTemp.Rows.Count > 0)
                {
                    using (var t01prodee = _dbSrv.CreateExecutionEngine("TTConnString"))
                    {
                        var cocodeTemp = cocode;
                        if (cocode == "L" || cocode == "H")
                        {
                            cocodeTemp += "XX";
                        }
                        var Params = new { empno = empno };
                        var sqlTemp = string.Format(@" select substr(a.faj24,1,3) cocode, a.faj02 asno, a.faj19 keepuser, substr(a.faj20,4,5) keepdeptno, d.faf02 storage, '' astype, 
                                               '' gltype, '' glsort, '' memo, '' spec2, a.faj06 asdesc, b.gem02 keepdeptnon, c.gen02 keepusern, '' asno_seq, 
                                                '' c_asdesc, '' c_spec1, 0 c_qty, a.faj18 c_unit, '' as Receriver, '' as ReceriverName, e.azp02 COABBV  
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
                        dtTT = t01prodee.ExecuteDataTable(sqlTemp, Params);
                    }
                }
            }
        }
        if (!(String.IsNullOrEmpty(empno)))
        {
            using (var umdbee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
            {
                var sqlParams = new { empno = empno };
                var sqlTemp = dtTemp.Rows.Count > 0 ? " AND a.asno LIKE 'S%' " : "";
               // var sqlTemp = " AND a.asno LIKE 'S%' ";
                var sql = string.Format(@"SELECT a.cocode, a.asno, a.keepuser, a.keepdeptno, a.storage, a.astype, a.gltype, a.glsort, a.memo, a.spec2, 
                                    case when  nvl(d.asdesc, '^') != '^' then a.asdesc || '::' || d.asdesc else a.asdesc end asdesc, 
                                    b.deptabbv keepdeptnon, c.empnamec keepusern, d.asno_seq, 
                                    d.asdesc c_asdesc, d.spec1 AS c_spec1, d.qty c_qty, d.unit c_unit, '' as Receriver,'' as ReceriverName,e.COABBV 
                                    FROM ( 
                                    SELECT cocode, asno, asdesc, keepuser, keepdeptno, STORAGE, astype, 
                                    gltype, glsort, memo, spec2 
                                    FROM dfx011 
                                    WHERE cocode in ( select cocode from dcd003 where empno = :empno  ) 
                                    AND asstatus = '0' 
                                    AND 
                                    (  
                                    keepuser = :empno 
                                    OR (memo LIKE '%"" + memo + ""%' OR memo2 LIKE '%:empno%') 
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
                                    OR (memo LIKE '%"" + memo + ""%' OR memo2 LIKE '%:empno %') 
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
                                    ORDER BY a.STORAGE, a.glsort, a.asno, a.asno, d.asno_seq", sqlTemp);
                dtUM = umdbee.ExecuteDataTable(sql, sqlParams);
            }
        }
       
        if (dtUM.Rows.Count > 0)
        {
            dt.Merge(dtUM);
        }
        if (dtTT.Rows.Count > 0)
        {
            dt.Merge(dtTT);
        }
        //formData.FRM116.iseMail = "N";
        //DataRow[] iseMail = dt.Select("Asdesc LIKE '%@%'");
        //if (iseMail.Length > 0)
        //{
        //    formData.FRM116.iseMail = "Y";
        //}
        return dt;
    }
    public DataTable GetMis(Form116Data formData)
    {
        DataTable dt = new DataTable();
        var Computer_Admin = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Computer_Admin");
        var Computer = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Computer");
        List<string> UserA = new List<string>();
        List<string> UserB = new List<string>();
        
        if (!string.IsNullOrEmpty(Computer_Admin))
        {
            UserA = Computer_Admin.Split(';').ToList();
        }
        

        if (!string.IsNullOrEmpty(Computer))
        {
            UserB = Computer.Split(';').ToList();
        }
        
        UserA.AddRange(UserB);
        if(UserA.Count > 0)
        {
            var userTemp = "";
            for (int i = 0; i < UserA.Count; i++)
            {
                if (userTemp != "")
                {
                    userTemp += ",";
                }
                userTemp += "'" + UserA[i] + "'";
            }
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
            {
                var sqlParams = new { cocode= formData.APP_EFORM_COMMON.Cocode };
                var sql = string.Format(@"select empno,empnamec from dcd003$master where empno in({0}) and cocode=:cocode", userTemp);
                dt = ee.ExecuteDataTable(sql, sqlParams);
            }
        }
        
        return dt;

    }
}

