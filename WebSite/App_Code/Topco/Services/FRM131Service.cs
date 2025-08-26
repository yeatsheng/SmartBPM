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
    //public string SetDataStationFinish(Form131Data formData)
    //{
    //    //TASK10671移除內訓外訓判斷
    //    //if (formData.FRM131.ClassAttribute.Equals("0"))
    //    //{
    //    //    return "true";
    //    //}
    //    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
    //    {
    //        try
    //        {
    //            var nowStr = System.DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss");
    //            //檢查是否已有新增資料
    //            var checksqlParams = new
    //            {
    //                //FormInstID = formData.APP_EFORM_COMMON.FormInstID,
    //                //改教育訓練申請表130單號
    //                FormInstID = formData.FRM131.FormID,//存130單號
    //                Cocode = formData.APP_EFORM_COMMON.Cocode,
    //                doc_no3 = formData.APP_EFORM_COMMON.FormInstID,
    //                doc_time3 = nowStr
    //            };
    //            //var checksql = string.Format(@"select 1 from TOPCO_EFORM.dbo.Edureport where cocode=@Cocode and doc_no=@FormInstID");
    //            var checksql = @"select count(*) from TOPCO_EFORM.dbo.Edureport where cocode=@Cocode and doc_no=@FormInstID";
    //            //int CheckCnt = ee.ExecuteScalar<int>(checksql, checksqlParams);
    //            var resultObj = ee.ExecuteScalar(checksql, checksqlParams);
    //            int CheckCnt = Convert.ToInt32(resultObj);
    //            //var CheckCnt = ee.Execute(checksql, checksqlParams);
    //            if (CheckCnt > 0)
    //            {
    //                checksql = string.Format(@"delete from TOPCO_EFORM.dbo.Edureport where cocode=@Cocode and doc_no=@FormInstID");
    //                ee.Execute(checksql, checksqlParams);
    //            }
    //            //擷取學員資料
    //            ee.BeginTransaction();
    //            var SQLTEMP = "";
    //            var usersql = string.Format(@"select TrainEmpno,TrainEmpname,TrainDeptno,TrainDeptname from FRM131_D1 where FORMINSTID = '{0}'", formData.APP_EFORM_COMMON.FormInstID);
    //            var result = ee.Query<FRM131_TrainUser>(usersql);
    //            if (result.Count() > 0)
    //            {
    //                foreach (var a in result)
    //                {
    //                    if (SQLTEMP != "")
    //                    {
    //                        SQLTEMP += ",";
    //                    }
    //                    SQLTEMP += string.Format(@"(@CoCode,@FormInstID,@Time,@doc_no3,@doc_time3,'{0}','{1}','{2}','{3}','','0',@ClassName,@Unit,@ClassTime,@SClassDate,@EClassDate,@ClassAmt,@Subsidy,@priority,@area,@credit)"
    //                                , a.TrainEmpno, a.TrainEmpname, a.TrainDeptno, a.TrainDeptname);
    //                }
    //            }
    //            //新增資料
    //            var sql = string.Format(@"insert into TOPCO_EFORM.dbo.Edureport (cocode,doc_no,doc_time,doc_no3,doc_time3,empno, empnamec ,deptno,deptno_des,cmark,doc_no2,coursename,institute ,studyhour,date1,date2,fee1,fee4,priority,area,credit) 
    //                                values {0}", SQLTEMP);
    //                var sqlParams = new
    //                {
    //                    CoCode = formData.APP_EFORM_COMMON.Cocode,
    //                    //FormInstID = formData.APP_EFORM_COMMON.FormInstID,
    //                    //改教育訓練申請表130單號
    //                    FormInstID = formData.FRM131.FormID,
    //                    //Time = Convert.ToDateTime(formData.APP_EFORM_COMMON.ApplyDate).ToString("yyyy-MM-dd HH:mm:ss"),
    //                    Time = formData.FRM131.FRM130ApplyDate,
    //                    doc_no3 = formData.APP_EFORM_COMMON.FormInstID,
    //                    doc_time3 = nowStr,
    //                    ClassName = formData.FRM131.ClassName,
    //                    Unit = formData.FRM131.Unit,
    //                    ClassTime = formData.FRM131.ClassTime,
    //                    SClassDate = Convert.ToDateTime(formData.FRM131.SClassDate).ToString("yyyy-MM-dd HH:mm:ss"),
    //                    EClassDate = Convert.ToDateTime(formData.FRM131.EClassDate).ToString("yyyy-MM-dd HH:mm:ss"),
    //                    ClassAmt= formData.FRM131.ClassAmt,
    //                    Subsidy= formData.FRM131.Subsidy,
    //                    priority = Convert.ToString(formData.APP_EFORM_COMMON.Priority),
    //                    area = Convert.ToString(formData.FRM131.Area),
    //                    credit = formData.FRM131.Score
    //                };
    //                ee.Execute(sql, sqlParams);
    //                ee.Commit();

    //            return "true";
    //        }
    //        catch (Exception ex)
    //        {
    //            ee.Rollback();
    //            _logSrv.Log(LogLevel.Warning, ex, string.Format("歸檔資料異動處置失敗,{0},{1}", formData.APP_EFORM_COMMON.FormInstID, ex.ToString()));
    //            return string.Empty;
    //        }
    //    }
    //}

    public string SetDataStationFinish(Form131Data formData)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            try
            {
                var nowStr = System.DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss");
                var checksqlParams = new
                {
                    FormInstID = formData.FRM131.FormID,
                    Cocode = formData.APP_EFORM_COMMON.Cocode,
                    doc_no3 = formData.APP_EFORM_COMMON.FormInstID,
                    doc_time3 = nowStr
                };

                var checksql = @"select count(*) from TOPCO_EFORM.dbo.Edureport where cocode=@Cocode and doc_no=@FormInstID";
                var resultObj = ee.ExecuteScalar(checksql, checksqlParams);
                int CheckCnt = Convert.ToInt32(resultObj);

                if (CheckCnt > 0)
                {
                    _logSrv.Log(LogLevel.Information, null, string.Format("FRM131_Edureport Delete, FormInstID={0}, CoCode={1}, Count={2}",
                        formData.APP_EFORM_COMMON.FormInstID, formData.APP_EFORM_COMMON.Cocode, CheckCnt));
                    checksql = @"delete from TOPCO_EFORM.dbo.Edureport where cocode=@Cocode and doc_no=@FormInstID";
                    ee.Execute(checksql, checksqlParams);
                }

                ee.BeginTransaction();
                var SQLTEMP = "";
                var usersql = string.Format(@"select TrainEmpno,TrainEmpname,TrainDeptno,TrainDeptname from FRM131_D1 where FORMINSTID = '{0}'", formData.APP_EFORM_COMMON.FormInstID);
                var result = ee.Query<FRM131_TrainUser>(usersql);

                if (result.Count() > 0)
                {
                    foreach (var a in result)
                    {
                        if (SQLTEMP != "")
                            SQLTEMP += ",";

                        SQLTEMP += string.Format(@"(@CoCode,@FormInstID,@Time,@doc_no3,@doc_time3,'{0}','{1}','{2}','{3}','','0',@ClassName,@Unit,@ClassTime,@SClassDate,@EClassDate,@ClassAmt,@Subsidy,@priority,@area,@credit)",
                            a.TrainEmpno, a.TrainEmpname, a.TrainDeptno, a.TrainDeptname);
                    }
                }

                var sql = string.Format(@"insert into TOPCO_EFORM.dbo.Edureport 
                (cocode,doc_no,doc_time,doc_no3,doc_time3,empno,empnamec,deptno,deptno_des,cmark,doc_no2,coursename,institute,studyhour,date1,date2,fee1,fee4,priority,area,credit) 
                values {0}", SQLTEMP);

                var sqlParams = new
                {
                    CoCode = formData.APP_EFORM_COMMON.Cocode,
                    FormInstID = formData.FRM131.FormID,
                    Time = formData.FRM131.FRM130ApplyDate,
                    doc_no3 = formData.APP_EFORM_COMMON.FormInstID,
                    doc_time3 = nowStr,
                    ClassName = formData.FRM131.ClassName,
                    Unit = formData.FRM131.Unit,
                    ClassTime = formData.FRM131.ClassTime,
                    SClassDate = Convert.ToDateTime(formData.FRM131.SClassDate).ToString("yyyy-MM-dd HH:mm:ss"),
                    EClassDate = Convert.ToDateTime(formData.FRM131.EClassDate).ToString("yyyy-MM-dd HH:mm:ss"),
                    ClassAmt = formData.FRM131.ClassAmt,
                    Subsidy = formData.FRM131.Subsidy,
                    priority = Convert.ToString(formData.APP_EFORM_COMMON.Priority),
                    area = Convert.ToString(formData.FRM131.Area),
                    credit = formData.FRM131.Score
                };

                ee.Execute(sql, sqlParams);
                ee.Commit();

                _logSrv.Log(LogLevel.Information, null, string.Format("FRM131_Edureport Insert Success, FormInstID={0}, Records={1}", formData.APP_EFORM_COMMON.FormInstID, result.Count()));

                return "true";
            }
            catch (Exception ex)
            {
                ee.Rollback();
                _logSrv.Log(LogLevel.Error, ex, string.Format("FRM131_Edureport Error, FormInstID={0}, Exception={1}", formData.APP_EFORM_COMMON.FormInstID, ex.ToString()));
                return string.Empty;
            }
        }
    }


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
    WITH BPM AS (
        SELECT 
            FormInstID AS value, 
            (CONVERT(varchar(20), SDateTime, 120) + '   ' + ApplyEmpName + '::' + Folio) AS name,
            ApplyEmpName + '::' + Folio AS FormName,
            SDateTime,
            '/BPM/yzsoft/forms/Read.aspx?tid=' + CONVERT(varchar(10), e.TaskID) AS FormUrl,
            ApplyDate as FRM130ApplyDate  -- 來自 APP_EFORM_COMMON
        FROM TOPCO_BPM.dbo.APP_EFORM_COMMON e 
        INNER JOIN BPMDB.dbo.BPMInstTasks t ON e.TaskID = t.TaskID
        WHERE t.State = 'Approved' 
          AND ApplyEmpNo = @EmpNo 
          AND FormInstID LIKE '%130%'
    ),
    K2 AS (
        SELECT 
            h.eFormInstID AS value, 
            (CONVERT(varchar(20), h.SDateTime, 120) + '   ' + h.eFormInstFolio) AS name,
            h.eFormInstFolio AS FormName,
            h.SDateTime,
            '/eForm/HR/eForm/eform130_v1_approve.aspx?FormStatus=FILED&FormInstSN=' + h.eFormInstID + '&cocode=' + h.CoCode AS FormUrl,
            f.ApplyDate AS FRM130ApplyDate  -- 來自 FRM130
        FROM TOPCO_EFORM.dbo.APP_EFORM_HISTORY h
        LEFT JOIN TOPCO_EFORM.dbo.FRM130 f ON h.eFormInstID = f.FormInstID
        WHERE h.eFormAction = 'FINISH' 
          AND h.eFormStatus = 'FILED' 
          AND h.SUser = @EmpNo 
          AND h.CoCode = @CoCode 
          AND h.eFormInstID LIKE '%130%'
    )
    SELECT * 
    FROM BPM
    UNION
    SELECT * 
    FROM K2
    ORDER BY SDateTime DESC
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
                                    (SELECT ClassAttribute,ClassTypeDesc, ClassType,ClassName,SClassDate,EClassDate,TotalEmpno,Teacher,Unit,Area,AreaDesc,ClassAmt,Subsidy,ClassTime,QuitScript FROM TOPCO_BPM.dbo.FRM130 
                                    WHERE CoCode=@CoCode AND FormInstID=@FormId),
                                    K2 as
                                    (SELECT Class_Attribute ClassAttribute,Class_Type ClassTypeDesc ,Class_TypeID Class_Type ,ClassName,SClassDate,EClassDat EClassDate,TotalEmpno,Teacher,Unit,Area,AreaDesc,ClassAmt,Subsidy3 Subsidy,ClassTime,Quit_Script QuitScript FROM TOPCO_EFORM.dbo.FRM130 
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
                CoCode = formData.cocode,
                FormId = formData.formid
            };
            var sql = string.Format(@"WITH BPM as(
                                    SELECT TrainCocode,TrainEmpno,TrainEmpname,TrainDeptno,TrainDeptname,TrainAmt,DocSeq FROM TOPCO_BPM.dbo.FRM130_D1 
                                    WHERE CoCode=@CoCode AND FormInstID=@FormId
                                    ),
                                    K2 as(
                                    SELECT Train_Cocode TrainCocode,Train_Empno TrainEmpno,Train_Empname TrainEmpname,Train_Deptno TrainDeptno,Train_Deptname TrainDeptname,Train_Amt TrainAmt,DocSeq FROM TOPCO_EFORM.dbo.FRM130_D1 
                                    WHERE CoCode=@CoCode AND FormInstID=@FormId)
                                    SELECT * FROM BPM
                                    UNION
                                    SELECT * FROM K2
                                    ORDER BY DocSeq
                                    ");
            dt = ee.ExecuteDataTable(sql, sqlParams);

        }
        return dt;
    }
}


