using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;

/// <summary>
/// FRM131Service 的摘要描述
/// </summary>
public class FRM131Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    private const string FORM_ID = "131";
    public FRM131Service(IDbService dbSrv)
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
    public string GetAllUsersInStationD(Form131Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN, formData.APP_EFORM_COMMON.IsCosignByAdd);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }

    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationB(Form131Data formData)
    {
        var bpChainId = "supers-6";//預設部經理
        string Cocode = formData.APP_EFORM_COMMON.Cocode;
        string applyDeptNo = formData.APP_EFORM_COMMON.ApplyDeptNO;
        string applyEmpNo = formData.APP_EFORM_COMMON.ApplyEmpNo;
       
        if (!String.IsNullOrEmpty(Cocode) && (Cocode.StartsWith("T")|| Cocode.StartsWith("Z")))//T或Z開頭
        {
            bpChainId = "supers-3";
        }
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, Cocode, bpChainId, applyDeptNo, applyEmpNo);
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    //public string GetAllUsersInStationJ(Form131Data formData)
    //{
    //    var bpChainId = "supers-1";
    //    string coCode = formData.APP_EFORM_COMMON.Cocode;
    //    string applyDeptNo = formData.APP_EFORM_COMMON.ApplyDeptNO;
    //    string applyEmpNo = formData.APP_EFORM_COMMON.ApplyEmpNo;

    //    var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, coCode, bpChainId, applyDeptNo, applyEmpNo);
    //    if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
    //    return nextUsers;
    //}

    public string SetDataStationFinish(Form131Data formData)
    {
        if (formData.FRM131.ClassAttribute.Equals("0"))
        {
            return "true";
        }
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            try
            {
                //檢查是否已有新增資料
                var checksqlParams = new
                {
                    FormInstID = formData.APP_EFORM_COMMON.FormInstID,
                    Cocode = formData.APP_EFORM_COMMON.Cocode
                };
                var checksql = string.Format(@"select 1 from TOPCO_EFORM.dbo.Edureport where cocode=@Cocode and doc_no=@FormInstID");
                var CheckCnt = ee.Execute(checksql, checksqlParams);
                if (CheckCnt > 0)
                {
                    checksql = string.Format(@"delete from TOPCO_EFORM.dbo.Edureport where cocode=@Cocode and doc_no=@FormInstID");
                    ee.Execute(checksql, checksqlParams);
                }
                //擷取學員資料
                ee.BeginTransaction();
                var SQLTEMP = "";
                var usersql = string.Format(@"select TrainEmpno,TrainEmpname,TrainDeptno,TrainDeptname from FRM131_D1 where FORMINSTID = '{0}'", formData.APP_EFORM_COMMON.FormInstID);
                var result = ee.Query<FRM131_TrainUser>(usersql);
                if (result.Count() > 0)
                {
                    foreach (var a in result)
                    {
                        if (SQLTEMP != "")
                        {
                            SQLTEMP += ",";
                        }
                        SQLTEMP += string.Format(@"(@CoCode,@FormInstID,@Time,'{0}','{1}','{2}','{3}','','0',@ClassName,@Unit,@ClassTime,@SClassDate,@EClassDate,@ClassAmt,@Subsidy)"
                                    , a.TrainEmpno, a.TrainEmpname, a.TrainDeptno, a.TrainDeptname);
                    }
                }
                //新增資料
                var sql = string.Format(@"insert into TOPCO_EFORM.dbo.Edureport (cocode,doc_no,doc_time,empno, empnamec ,deptno,deptno_des,cmark,doc_no2,coursename,institute ,studyhour,date1,date2,fee1,fee4) 
                                    values {0}", SQLTEMP);
                    var sqlParams = new
                    {
                        CoCode = formData.APP_EFORM_COMMON.Cocode,
                        FormInstID = formData.APP_EFORM_COMMON.FormInstID,
                        Time = formData.APP_EFORM_COMMON.ApplyDate,
                        ClassName = formData.FRM131.ClassName,
                        Unit = formData.FRM131.Unit,
                        ClassTime = formData.FRM131.ClassTime,
                        SClassDate = Convert.ToDateTime(formData.FRM131.SClassDate).ToString("yyyy-MM-dd HH:mm:ss"),
                        EClassDate = Convert.ToDateTime(formData.FRM131.EClassDate).ToString("yyyy-MM-dd HH:mm:ss"),
                        ClassAmt= formData.FRM131.ClassAmt,
                        Subsidy= formData.FRM131.Subsidy
                    };
                    ee.Execute(sql, sqlParams);
                    ee.Commit();

                return "true";
            }
            catch (Exception ex)
            {
                ee.Rollback();
                _logSrv.Log(LogLevel.Warning, ex, string.Format("歸檔資料異動處置失敗,{0},{1}", formData.APP_EFORM_COMMON.FormInstID, ex.ToString()));
                return string.Empty;
            }
        }
    }
    /// <summary>
    /// 取得 評鑑類型資料
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    //public DataTable GetEvalCate(string cocode)
    //{
    //    DataTable dt = new DataTable();
    //    DateTime now = DateTime.Now;
    //    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
    //    {
    //        var sqlParams = new { CoCode = cocode, Time = now.ToString("yyyy-MM-dd HH:mm:ss") };
    //        var sql = string.Format(@"select * from FRM131_R1 where CoCode=@CoCode and @Time >= StartDate and EndDate is null order by SortNo
    //                    ");
    //        dt = ee.ExecuteDataTable(sql, sqlParams);
    //    }

    //    return dt;
    //}

    /// <summary>
    /// 取得分案指定人員 資料
    /// </summary>
    /// <param></param>
    /// <returns></returns>
    //public DataTable GetAssignEmpNo()
    //{
    //    DataTable dt = new DataTable();
    //    DataTable dtTemp = new DataTable();
    //    DataTable dt130R2 = new DataTable();
    //    DataTable dtDtpt = new DataTable();
    //    DataTable dtEmpno= new DataTable();
    //    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
    //    {
    //        var sql = string.Format(@"SELECT DISTINCT CoCode,DeptNo FROM FRM131_R2 WHERE CoCode in (SELECT DISTINCT CoCode FROM FRM131_R2 WHERE XStatus='Y' and EmpNo is null)");
    //        dtDtpt = ee.ExecuteDataTable(sql);
    //        sql = string.Format(@"SELECT DISTINCT CoCode,DeptNo,EmpNo FROM FRM131_R2 WHERE XStatus='Y' and EmpNo is not null");
    //        dtEmpno = ee.ExecuteDataTable(sql);
    //    }

    //    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
    //    {
    //        var SQLTemp = "";
    //        var SQLTemp_1 = "";
    //        var SQLTemp_2 = "";
    //        var SQL = "";
    //        if (dtDtpt.Rows.Count > 0)
    //        {
    //            bool bFirst = false;
    //            foreach (DataRow row in dtDtpt.Rows)
    //            {
    //                if (bFirst)
    //                {
    //                    SQLTemp_1 += ",";
    //                }
    //                SQLTemp_1 += "('" + row["CoCode"] + "','" + row["DeptNo"] + "')";
    //                bFirst = true;
    //            }
    //            SQLTemp_1 = "(a.cocode, a.deptno) IN (" + SQLTemp_1 + ")";
    //            SQLTemp = SQLTemp_1;
    //        }
    //        if (dtEmpno.Rows.Count > 0)
    //        {              
    //            bool bFirst = false;
    //            foreach (DataRow row in dtEmpno.Rows)
    //            {
    //                if (bFirst)
    //                {
    //                    SQLTemp_2 += ",";
    //                }
    //                SQLTemp_2 += "('" + row["CoCode"] + "','" + row["DeptNo"] + "','" + row["EmpNo"] + "')";
    //                bFirst = true;
    //            }
    //            SQLTemp_2 = "(a.cocode, a.deptno,a.empno) IN (" + SQLTemp_2 + ")";
    //            SQLTemp = SQLTemp_2;
    //        }
    //        if(SQLTemp_1!="" && SQLTemp_2!="")
    //        {
    //            SQLTemp = SQLTemp_1 + " or " + SQLTemp_2;
    //        }

    //        SQL = string.Format(@"select distinct a.cocode,a.empno, a.empnamec
    //                                from dcd003$master a inner join dcd002$master b on b.status ='1' and b.cocode = a.cocode and b.deptno = a.deptno
    //                                where a.estatus in ('1','2','3') and a.quitdate is null and a.hiredate is not null and a.ADM_RANK > 4
    //                                and ({0}) ORDER BY empno", SQLTemp);
    //        dtTemp = ee.ExecuteDataTable(SQL);
    //        dt= dtTemp.AsEnumerable().GroupBy(p => p["empno"]).Select(x=>x.First()).CopyToDataTable();
    //    }

    //    return dt;
    //}


    /// <summary>
    /// 取得同仁資料
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetUser()
    {
        DataTable dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = string.Format(@"select a.cocode,a.empno, a.empnamec,a.empnamee, a.deptno, b.deptabbv from dcd003$master a
                                        inner join dcd002$master b on a.cocode = b.cocode and a.deptno = b.deptno
                                        inner join dcd001$master c on a.cocode = c.cocode and eip_active = 'Y'
                                        where a.quitdate is null and a.estatus in ('1','2') order by empno
                                        ");
            dt = ee.ExecuteDataTable(sql);
        }

        return dt;
    }

    /// <summary>
    /// 取得教育訓練申請表資料
    /// </summary>
    /// <param name=""></param>
    /// <returns></returns>
    public IEnumerable<FRM131_Form> GetForm(string CoCode, string EmpNo)
    {
        var result = new List<FRM131_Form>().AsEnumerable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParams = new
            {
                CoCode = CoCode,
                EmpNo = EmpNo
            };
            var sql = string.Format(@"
                          WITH BPM as
                            (SELECT FormInstID AS value, (CONVERT(varchar(20), SDateTime, 120) + '   ' + ApplyEmpName + '::' +  Folio) AS name ,ApplyEmpName + '::' +  Folio AS FormName,sdatetime,'/BPM/yzsoft/forms/Read.aspx?tid='+CONVERT(varchar(10), e.TaskID) as FormUrl from TOPCO_BPM.dbo.APP_EFORM_COMMON e INNER JOIN BPMDB.dbo.BPMInstTasks t ON e.TaskID=t.TaskID
                            where t.State='Approved' AND ApplyEmpNo=@EmpNo AND FormInstID like '%130%'),
                            K2 as(
                            SELECT eFormInstID AS value, (CONVERT(varchar(20), SDateTime, 120) + '   ' + eFormInstFolio) AS name ,eFormInstFolio AS FormName,sdatetime,'/eForm/HR/eForm/eform130_v1_approve.aspx?FormStatus=FILED&FormInstSN='+eFormInstID+'&cocode='+CoCode as FormUrl FROM TOPCO_EFORM.dbo.APP_EFORM_HISTORY
                            WHERE eFormAction='FINISH' AND eFormStatus='FILED' AND SUser=@EmpNo AND CoCode=@CoCode AND eFormInstID like '%130%')
                            SELECT * FROM BPM
                            UNION
                            SELECT * FROM K2
                            ORDER BY SDateTime desc
                            ");
            result = ee.Query<FRM131_Form>(sql, sqlParams);
        }
        return result;
    }

    public DataTable GetClassData(ClassData formData)
    {
        DataTable dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParams = new
            {
                CoCode = formData.cocode,
                FormId = formData.formid
            };
            var sql = string.Format(@"WITH BPM as
                                    (SELECT ClassAttribute, ClassTypeDesc ClassType,ClassName,SClassDate,EClassDate,TotalEmpno,Teacher,Unit,Area,AreaDesc,ClassAmt,Subsidy,ClassTime,QuitScript FROM TOPCO_BPM.dbo.FRM130 
                                    WHERE CoCode=@CoCode AND FormInstID=@FormId),
                                    K2 as
                                    (SELECT Class_Attribute ClassAttribute,Class_Type ClassType,ClassName,SClassDate,EClassDat EClassDate,TotalEmpno,Teacher,Unit,Area,AreaDesc,ClassAmt,Subsidy3 Subsidy,ClassTime,Quit_Script QuitScript FROM TOPCO_EFORM.dbo.FRM130 
                                    WHERE CoCode=@CoCode AND FormInstID=@FormId)
                                    SELECT * FROM BPM
                                    UNION
                                    SELECT * FROM K2
                                    ");
            dt = ee.ExecuteDataTable(sql, sqlParams);

        }
        return dt;
    }

    public DataTable GetClassEmpno(ClassData formData)
    {
        DataTable dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParams = new
            {
                FormId = formData.formid
            };
            var sql = string.Format(@"SELECT TrainCocode,TrainEmpno,TrainEmpname,TrainDeptno,TrainDeptname,TrainAmt
                                    FROM [TOPCO_BPM].[dbo].[FRM130_D1]
                                    where FormInstID=@FormId");
            dt = ee.ExecuteDataTable(sql, sqlParams);

        }
        return dt;
    }
}


