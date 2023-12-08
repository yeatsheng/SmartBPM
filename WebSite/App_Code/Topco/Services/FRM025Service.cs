using iTextSharp.text;
using Newtonsoft.Json;
using NLog.LayoutRenderers;
using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using Topco.DAL;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;
using System.Collections.Generic;
/// <summary>
/// FRM025Service 的摘要描述
/// </summary>
public class FRM025Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    private const string FORM_ID = "025";
    private const string FORM_Name = "FRM025";
    public FRM025Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
        _logSrv = new LogService();
    }
    /// <summary>
    /// 取得相關會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationB(Form025Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN, formData.APP_EFORM_COMMON.IsCosignByAdd);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }

    /// <summary>
    /// 取得負責人員階層主管資料
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationA(Form025Data formData, out string OriSupervisor)
    {

        var bpChainId = "supers-3";//簽到總經理等級
        List<string> Users = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo).Split(';').ToList();
        //將原取得階層主管工號儲存至主表{ OriSupervisor }
        var OriSupervisorNextUsers = string.Join(";", Users.ToArray());
        if (string.IsNullOrEmpty(OriSupervisorNextUsers)) OriSupervisorNextUsers = string.Empty;
        OriSupervisor = OriSupervisorNextUsers;

        var directLeader = _procSrv.GetLeaderFromEmployee(formData.APP_EFORM_COMMON.Cocode, formData.APP_EFORM_COMMON.ApplyEmpNo);
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董
        var CEO = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "CEO"); //CEO
        var Chairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman"); //董事長

        //若取得的所有簽核人員含有執行長級以上(執行長(CEO)、董事長(Chairman)及集董(GroupChairman))，則移除以上人員
        if (Users.Contains(groupChairman)) Users.Remove(groupChairman);
        if (Users.Contains(CEO)) Users.Remove(CEO);
        if (Users.Contains(Chairman)) Users.Remove(Chairman);

        var nextUsers = string.Join(";", Users.ToArray());

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;

    }
    /// <summary>
    /// 取得董事長節點資料
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationF(Form025Data formData)
    {
        List<string> Users = new List<string>();
        var Chairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman"); //董事長
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董

        //2.若公開資訊種類 = 1(重大訊息) 或2(外部媒體報導) 或 3(新聞稿) 或(發起部門為稽核單位(00020) 且 公開資訊種類 = 0(一般訊息))，董事長(Chairman)及集董(GroupChairman)需簽核
        if ((Array.IndexOf(new string[] { "1", "2", "3" }, formData.FRM025.NoticeImportant) != -1) || (formData.APP_EFORM_COMMON.ApplyDeptNO == "00020") && formData.FRM025.NoticeImportant == "1")
        {
            Users.Add(Chairman);
            Users.Add(groupChairman);
        }
        else
        {
            //1.A - 階層主管節點有董事長(Chairman)或集董(GroupChairman)，移至此節點簽核
          if (  formData.FRM025.OriSupervisor.Contains(Chairman)) Users.Add(Chairman);
          if(  formData.FRM025.OriSupervisor.Contains(groupChairman)) Users.Add(groupChairman);
        }

        var nextUsers = string.Join(";", Users.ToArray());

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;

    }


    #region UI Data

    ///// <summary>
    /////取得B2B帳號資訊SQL語法
    ///// </summary>
    ///// <param name="cocode"></param>
    ///// <returns></returns>
    //public DataTable GetB2BAcountInfo(string cocode)
    //{
    //    DataTable dtResult = new DataTable();
    //    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
    //    {
    //        var sqlParams = new { cocode = cocode };
    //        var sql = string.Format(@"
    //                                SELECT B2BName, AccountName, SubAccountName, B2BUrl, ContactEmpNo,ContactEmpName
    //                                FROM FRM118_R1 
    //                                WHERE COCODE = @cocode AND PERSONALUSE in ('A','B') 
    //                                ORDER BY B2BName
    //                                ");
    //        dtResult = ee.ExecuteDataTable(sql, sqlParams);
    //    }

    //    return dtResult;
    //}

    ///// <summary>
    /////取得窗口申請執行之作業範圍
    ///// </summary>
    ///// <param name="workscopeid"></param>
    ///// <param name="eformid"></param>
    ///// <returns></returns>
    //public DataTable GetWorkScope(string workscopeid, string eformid)
    //{
    //    DataTable dtResult = new DataTable();
    //    //取得窗口申請執行之作業範圍
    //    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
    //    {
    //        var sqlParamsCoCodeList = new { WorkScopeID = workscopeid, eFormID = eformid };
    //        var sqlCoCodeList = string.Format(@"
    //                                            select * from FRM118_R6 
    //                                            where WorkScopeID = @WorkScopeID and eFormID = @eFormID
    //                                        ");
    //        dtResult = ee.ExecuteDataTable(sqlCoCodeList, sqlParamsCoCodeList);
    //    }

    //    return dtResult;
    //}
    ///// <summary>
    /////取得公司/網域名稱資訊SQL語法
    ///// </summary>
    ///// <param name="cocode"></param>
    ///// <returns></returns>
    //public DataTable GetB2BNameInfo(string cocode)
    //{
    //    DataTable dtResult = new DataTable();
    //    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
    //    {
    //        var sqlParams = new { cocode = cocode };
    //        var sql = string.Format(@"
    //                                SELECT B2BName, B2BUrl, AccountName, SubAccountName, 
		  //                                  ContactCoCode, ContactDeptNo, ContactDeptName,
		  //                                  ContactEmpNo, ContactEmpName, ContactEmail,SeqNo
    //                                FROM FRM118_R1 
    //                                WHERE COCODE = @cocode 
    //                                ORDER BY B2BName
    //                                ");
    //        dtResult = ee.ExecuteDataTable(sql, sqlParams);
    //    }

    //    return dtResult;
    //}
    ///// <summary>
    ///// 取得窗口人員 (取得公司別的群組資料SQL語法)
    ///// </summary>
    ///// <param name="CoCode"></param>
    ///// <returns></returns>
    //public DataTable GetContact(string cocode)
    //{
    //    DataTable dtResult = new DataTable();
    //    // 取得窗口人員
    //    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
    //    {
    //        var sqlParams = new { CoCode = cocode };
    //        var sql = "";
    //        if (cocode == "A")
    //        {
    //            sql = string.Format(@"
    //                                    select A.deptno, B.deptabbv, A.empno, A.empnamec, A.MAILBOX
    //                                    from dcd003$master A, dcd002$master B 
    //                                    where A.cocode=B.cocode and A.deptno=B.deptno and A.cocode=:CoCode
    //                                    and A.quitdate is null and A.estatus in ('1','2') 
    //                                    order by A.deptno,A.empno
    //                                ");
    //        }
    //        else
    //        {
    //            sql = string.Format(@"
    //                                    select A.deptno, B.deptabbv, A.empno, A.empnamec, A.MAILBOX
    //                                    from dcd003$master A, dcd002$master B 
    //                                    where A.cocode=B.cocode and A.deptno=B.deptno and A.cocode =:CoCode 
    //                                          and A.quitdate is null and A.estatus in ('1','2','3') 
    //                                    order by A.estatus,A.deptno,A.empno

    //                                ");
    //        }
    //        dtResult = ee.ExecuteDataTable(sql, sqlParams);
    //    }

    //    return dtResult;
    //}


    #endregion




}