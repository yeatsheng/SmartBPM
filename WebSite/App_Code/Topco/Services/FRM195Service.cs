using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;

/// <summary>
/// FRM195Service 的摘要描述
/// </summary>
public class FRM195Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    private const string FORM_ID = "195";
    public FRM195Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _logSrv = new LogService();
        _procSrv = new ProcessService();
    }
    /// <summary>
    /// 取得會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationB(Form195Data formData)
    {
        var Cosign = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN, formData.APP_EFORM_COMMON.IsCosignByAdd);
        List<string> Users = new List<string>();
        if (!string.IsNullOrEmpty(Cosign))
        {
            Users = Cosign.Split(';').ToList();

        }

        var nextUser = string.Join(";", Users.ToArray());
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }

    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationA(Form195Data formData)
    {
        var bpChainId = "supers-6";
        string coCode = formData.APP_EFORM_COMMON.Cocode;
        string applyDeptNo = formData.APP_EFORM_COMMON.ApplyDeptNO;
        string applyEmpNo = formData.APP_EFORM_COMMON.ApplyEmpNo;

        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, coCode, bpChainId, applyDeptNo, applyEmpNo);
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationJ(Form195Data formData)
    {
        var bpChainId = "supers-1";
        string coCode = formData.APP_EFORM_COMMON.Cocode;
        string applyDeptNo = formData.APP_EFORM_COMMON.ApplyDeptNO;
        string applyEmpNo = formData.APP_EFORM_COMMON.ApplyEmpNo;

        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, coCode, bpChainId, applyDeptNo, applyEmpNo);
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }

    public string SetDataStationFinish(Form195Data formData)
    {
        DateTime now = DateTime.Now;
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            //try
            //{
            //    ee.BeginTransaction();

            //    var data = Convert.ToInt32(ee.ExecuteScalar(string.Format(@"select * from FRM175 where FORMINSTID = '{0}'",
            //                            formData.APP_EFORM_COMMON.FormInstID)));
            //    if (data == 0)
            //    {
            //        ee.Execute(string.Format(@"insert into FRM175 (COCODE ,FORMINSTID, EVALCATE, SUPPLIERNAME, XDATE, XTIME, ASPX_NAME) 
            //                        values ('{0}','{1}','{2}','{3}','{4}','{5}','{6}','Y')",
            //                                   WriteDate,
            //                                   DateIntervalE,
            //                                   formData.APP_EFORM_COMMON.ApplyEmpNo, formData.FRM095.WriteDateWeek,
            //                                   DateIntervalS.ToString("yyyyMMdd"), DateIntervalE.ToString("yyyyMMdd"),
            //                                   formData.APP_EFORM_COMMON.FormInstID));
            //    }
            //    ee.Commit();
            //    return "true";
            //}
            //catch (Exception ex)
            //{
            //    ee.Rollback();
            //    _logSrv.Log(LogLevel.Warning, ex, string.Format("歸檔資料異動處置失敗,{0},{1}", formData.APP_EFORM_COMMON.FormInstID, ex.ToString()));
            //    return string.Empty;
            //}
        }
        return "true";
    }
        /// <summary>
        /// 取得 資料
        /// </summary>
        /// <param name="cocode"></param>
        /// <returns></returns>
        public DataTable GetEvalCate(string cocode)
    {
        DataTable dt = new DataTable();
        DateTime now = DateTime.Now;
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParams = new { CoCode = cocode, Time = now.ToString("yyyy-MM-dd HH:mm:ss") };
            var sql = string.Format(@"select * from FRM195_R1 where CoCode=@CoCode and @Time >= StartDate and EndDate is null order by SortNo
                        ");
            dt = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dt;
    }

    /// <summary>
    /// 取得分案指定人員 資料
    /// </summary>
    /// <param></param>
    /// <returns></returns>
    public DataTable GetAssignEmpNo()
    {
        DataTable dt = new DataTable();
        DataTable dtTemp = new DataTable();
        DataTable dt195R2 = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"SELECT DISTINCT CoCode,DeptNo,EmpNo FROM [TOPCO_BPM].[dbo].[FRM195_R2] WHERE XStatus='Y'");
            dt195R2 = ee.ExecuteDataTable(sql);
        }

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var SQLTemp_1 = "";
            var SQLTemp_2 = "";
            var SQL = "";
            DataRow[] dt195R2_1 = dt195R2.Select("EmpNo is null");
            DataRow[] dt195R2_2 = dt195R2.Select("EmpNo is not null");
            if (dt195R2_1.Length > 0)
            {
                bool bFirst = false;
                foreach (DataRow row in dt195R2_1)
                {
                    if (bFirst)
                    {
                        SQLTemp_1 += ",";
                    }
                    SQLTemp_1 += "('" + row["CoCode"] + "','" + row["DeptNo"] + "')";
                    bFirst = true;
                }
            }
            if (dt195R2_2.Length > 0)
            {              
                bool bFirst = false;
                foreach (DataRow row in dt195R2_2)
                {
                    if (bFirst)
                    {
                        SQLTemp_2 += ",";
                    }
                    SQLTemp_2 += "('" + row["CoCode"] + "','" + row["DeptNo"] + "','" + row["EmpNo"] + "')";
                    bFirst = true;
                }
            }
            SQL = string.Format(@"select distinct a.cocode,a.empno, a.empnamec
                                    from dcd003$master a inner join dcd002$master b on b.status ='1' and b.cocode = a.cocode and b.deptno = a.deptno
                                    where a.estatus in ('1','2','3') and a.quitdate is null and a.hiredate is not null and a.ADM_RANK > 4
                                    and ((a.cocode, a.deptno) IN ({0}) or (a.cocode, a.deptno,a.empno) IN ({1})) ORDER BY empno", SQLTemp_1, SQLTemp_2);
            dtTemp = ee.ExecuteDataTable(SQL);
            dt= dtTemp.AsEnumerable().GroupBy(p => p["empno"]).Select(x=>x.First()).CopyToDataTable();

            //if(dt195R2_1.Length>0)
            //{
            //    bool bFirst = false;
            //    foreach (DataRow row in dt195R2_1)
            //    {
            //        if(bFirst)
            //        {
            //            SQLTEMP += ",";
            //        }
            //        SQLTEMP += "('" + row["CoCode"]+"','"+ row["DeptNo"] +"')";
            //        bFirst=true;
            //    }
            //    SQL += string.Format(@" select distinct a.cocode,a.empno, a.empnamec
            //                            from dcd003$master a inner join dcd002$master b on b.status ='1' and b.cocode = a.cocode and b.deptno = a.deptno
            //                            where a.estatus in ('1','2','3') and a.quitdate is null and a.hiredate is not null and a.ADM_RANK > 4
            //                            and (a.cocode, a.deptno) IN ({0}) ", SQLTEMP);
            //}
            //SQLTEMP = "";
            //if (dt195R2_2.Length > 0)
            //{
            //    if (SQL != "")
            //    {
            //        SQL += " union ";
            //    }
            //    bool bFirst = false;
            //    foreach (DataRow row in dt195R2_2)
            //    {
            //        if (bFirst)
            //        {
            //            SQLTEMP += ",";
            //        }
            //        SQLTEMP += "('" + row["CoCode"] + "','" + row["DeptNo"] + "','" + row["EmpNo"] + "')";
            //        bFirst = true;
            //    }
            //    SQL += string.Format(@"select distinct a.cocode,a.empno, a.empnamec
            //                            from dcd003$master a inner join dcd002$master b on b.status ='1' and b.cocode = a.cocode and b.deptno = a.deptno
            //                            where a.estatus in ('1','2','3') and a.quitdate is null and a.hiredate is not null and a.ADM_RANK > 4
            //                            and (a.cocode, a.deptno,a.empno) IN ({0}) ", SQLTEMP);
            //}
            //SQL += " ORDER BY empno";
            //dt = ee.ExecuteDataTable(SQL);
        }

        return dt;
    }

}