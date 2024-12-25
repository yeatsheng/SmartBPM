using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using Topco.DAL.Services.DB;
using Topco.Utility.Extends;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;
using System.Web.UI.WebControls;
using Newtonsoft.Json.Linq;
using iTextSharp.text;
using BPM.Client;
using System.Reflection.Emit;
using Topco.WebUserControls.MultiAutoComplete;
using System.ServiceModel.Activities;

/// <summary>
/// FRM177Service 的摘要描述
/// </summary>TPDBConnString
public class FRM177Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    private readonly CommonService _commonSrv;
    private const string FORM_ID = "177";
    private const string FORM_Name = "FRM177";
    public FRM177Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
        _logSrv = new LogService();
        _commonSrv = new CommonService();
    }

    /// <summary>
    /// 取得A-階層主管
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationA(Form177Data formData)
    {

        var bpChainId = "supers-4";//supers-4 簽到副總等級
        List<string> Users = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo).Split(';').ToList();

        var nextUsers = string.Join(";", Users.ToArray());

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    /// <summary>
    /// 取得C-指定回覆人員上一階主管
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationC(Form177Data formData, string DestinationUserE)
    {
        if (string.IsNullOrEmpty(formData.FRM177.AuditCoCode) || string.IsNullOrEmpty(formData.FRM177.AuditEmpNo)) return string.Empty;
        BPMService bpmService = new BPMService();
        string DeptNo = bpmService.GetDeptno(formData.FRM177.AuditCoCode, formData.FRM177.AuditEmpNo);
        var bpChainId = "super1";//super1 層級取得上一階主管
        List<string> Users = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.FRM177.AuditCoCode, bpChainId, DeptNo, formData.FRM177.AuditEmpNo).Split(';').ToList();

        //若取得的上一階主管已存在於"E-受查公司階層主管"，則移除此主管，改至"E-受查公司階層主管"簽核
        if (!string.IsNullOrEmpty(DestinationUserE))
        {
            List<string> UsersE = DestinationUserE.Split(';').ToList();
            Users = Users.Where(x => !UsersE.Contains(x)).Select(x => x).Distinct().ToList();
        }
        var nextUsers = string.Join(";", Users.ToArray());

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    /// <summary>
    /// 取得相關會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationD(Form177Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN, formData.APP_EFORM_COMMON.IsCosignByAdd);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }

    /// <summary>
    /// 取得E-受查公司階層主管
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationE(Form177Data formData)
    {
        string cocode = formData.APP_EFORM_COMMON.Cocode;
        var bpChainId = "supers-5";//supers-5 簽到協理等級
        if (formData.FRM177.RiskGrade == "1")
        {
            bpChainId = "supers-0";//supers-0 簽到董事長
        }
        else if (formData.FRM177.RiskGrade == "2")
        {
            bpChainId = "supers-1";//supers-1 簽到執行長等級
            if (Array.IndexOf(new string[] { "J07", "J10" }, formData.FRM177.AuditCoCode) != -1)
            {
                bpChainId = "supers-3";//supers-3 簽到總經理等級
            }
        }
        else if (formData.FRM177.RiskGrade == "3")
        {
            bpChainId = "supers-3";//supers-3 簽到總經理等級
        }

        var directLeader = _procSrv.GetLeader(formData.FRM177.AuditCoCode, formData.FRM177.AuditDeptNo);

        List<string> Users = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.FRM177.AuditCoCode, bpChainId, formData.FRM177.AuditDeptNo, directLeader).Split(';').ToList();
        Users.Insert(0, directLeader);

        var groupChairman = _procSrv.GetBPRoleUser(cocode, "GroupChairman"); //集董
        if (Users.Contains(groupChairman) && !directLeader.Equals(groupChairman) && formData.FRM177.RiskGrade != "1"
            && Array.IndexOf(new string[] { "J07", "J10" }, formData.FRM177.AuditCoCode) != -1)
        {
            Users.Remove(groupChairman);
        }
        var nextUsers = string.Join(";", Users.ToArray());

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }

    /// <summary>
    /// 取得G-稽核室階層主管
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationG(Form177Data formData)
    {

        var bpChainId = "supers-6";//supers-6 簽到部經理等級
        List<string> Users = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo).Split(';').ToList();

        var nextUsers = string.Join(";", Users.ToArray());

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }


    #region UI Data 
    /// <summary>
    /// CheckBoxList-取得稽核類型的SQL語法
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetAuditTypeData()
    {
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParams = new
            {
            };

            var sql = string.Format(@"
                SELECT CatItemValue, CatItemName, TitleKey 
                FROM FRM177_R1 
                WHERE ((StartDate IS NULL AND EndDate IS NULL)
		                  OR (StartDate IS NULL AND GETDATE() < EndDate)
		                  OR (EndDate IS NULL AND GETDATE() > StartDate)
		                  OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate))
		                  AND CategoryType = 'AuditType'
                ORDER BY OrderNo
                ");

            dtResult = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dtResult;
    }

    /// <summary>
    /// 自動完成-取得受查公司的SQL語法
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetAuditCoCodeData()
    {
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sqlParams = new
            {
            };

            var sql = string.Format(@"
                select cocode, coabbv 
                from dcd001$master 
                where eip_active = 'Y' 
                order by cocode
                ");

            dtResult = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dtResult;
    }

    /// <summary>
    /// 自動完成-取得受查部門的SQL語法
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetAuditDeptNoData(string cocode)
    {
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sqlParams = new
            {
                CoCode = cocode
            };

            var sql = string.Format(@"
                select deptno, deptabbv 
                from dcd002$master 
                where cocode=:CoCode AND status='1' 
                order by deptno
                ");

            dtResult = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dtResult;
    }

    /// <summary>
    /// 自動完成-取得指定人員的SQL語法  
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetAuditEmpNoData(string cocode, string formType)
    {
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sqlParams = new
            {
                CoCode = cocode
            };
            //為了解決退件時如果該員工已離職，autocomplete會選不到無法顯示的問題
            //1.人員離職條件：預設不帶入，若表單為暫存 / 發起，查詢條件帶入人員離職條件“ and a.quitdate is null” 
            string QuitEmpNoCondition = "";
            if (Array.IndexOf(new string[] { "apply" }, formType) != -1) QuitEmpNoCondition = " and a.quitdate is null";

            var sql = string.Format(@"
                select b.deptabbv, a.empno, a.empnamec
                from dcd003$master a, dcd002$master b
                where a.cocode = b.cocode and a.deptno = b.deptno 
		                and a.cocode =:CoCode
		                and substr(a.empno, 1, 1) not in (' ', '!', '#', '*', '?', '@', '$')
		                @QuitEmpNoCondition
                order by a.empno
                ");
            sql = sql.Replace("@QuitEmpNoCondition", QuitEmpNoCondition);
            dtResult = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dtResult;
    }

    /// <summary>
    /// CheckBoxList-取得循環別的SQL語法
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetCycleTypeData()
    {
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParams = new
            {
            };

            var sql = string.Format(@"
                SELECT CatItemValue, CatItemName, TitleKey 
                FROM FRM177_R1 
                WHERE ((StartDate IS NULL AND EndDate IS NULL)
		                  OR (StartDate IS NULL AND GETDATE() < EndDate)
		                  OR (EndDate IS NULL AND GETDATE() > StartDate)
		                  OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate))
		                  AND CategoryType = 'CycleType'
                ORDER BY OrderNo

                ");

            dtResult = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dtResult;
    }

    /// <summary>
    /// CheckBoxList-取得風險類型的SQL語法
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetRiskTypeData()
    {
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParams = new
            {
            };

            var sql = string.Format(@"
                SELECT CatItemValue, CatItemName, TitleKey 
                FROM FRM177_R1 
                WHERE ((StartDate IS NULL AND EndDate IS NULL)
		                  OR (StartDate IS NULL AND GETDATE() < EndDate)
		                  OR (EndDate IS NULL AND GETDATE() > StartDate)
		                  OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate))
		                  AND CategoryType = 'RiskType'
                ORDER BY OrderNo

                ");

            dtResult = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dtResult;
    }


    /// <summary>
    /// 取得是否有稽核人員權限
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public bool GetCheckAuditEmpNo(string cocode, string empno, string deptno)
    {
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            int checkCount = 0;
            int outCount = 0;
            //取得指定公司的指定人員工號資料SQL語法
            var sqlParamsCoCodeByEmpNo = new
            {
                CoCode = cocode,
                EmpNo = empno
            };

            var sqlCoCodeByEmpNo = string.Format(@"
                SELECT *
                FROM FRM177_R5 
                WHERE [Type] = 'AuditEmpNo' AND CoCode = @CoCode AND [Value] = @EmpNo
		                AND ((StartDate IS NULL AND EndDate IS NULL)
		                  OR (StartDate IS NULL AND GETDATE() < EndDate)
		                  OR (EndDate IS NULL AND GETDATE() > StartDate)
		                  OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate))
                ");
            DataTable sqlCoCodeByEmpNoData = ee.ExecuteDataTable(sqlCoCodeByEmpNo, sqlParamsCoCodeByEmpNo);
            checkCount = sqlCoCodeByEmpNoData != null ? sqlCoCodeByEmpNoData.Rows.Count : 0;
            if (checkCount != 0) return true;

            //取得一般公司的指定人員工號資料SQL語法
            var sqlParamsByEmpNo = new
            {
                EmpNo = empno
            };

            var sqlByEmpNo = string.Format(@"
                SELECT *
                FROM FRM177_R5
                WHERE [Type] = 'AuditEmpNo' AND CoCode = '*' AND [Value] = @EmpNo
		                AND ((StartDate IS NULL AND EndDate IS NULL)
		                  OR (StartDate IS NULL AND GETDATE() < EndDate)
		                  OR (EndDate IS NULL AND GETDATE() > StartDate)
		                  OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate))

                ");

            DataTable sqlByEmpNoData = ee.ExecuteDataTable(sqlByEmpNo, sqlParamsByEmpNo);
            checkCount = sqlByEmpNoData != null ? sqlByEmpNoData.Rows.Count : 0;
            if (checkCount != 0) return true;

            //取得指定公司的指定部門資料SQL語法
            var sqlParamsCoCodeByDeptNo = new
            {
                CoCode = cocode,
                DeptNo = deptno
            };

            var sqlCoCodeByDeptNo = string.Format(@"
                SELECT *
                FROM FRM177_R5
                WHERE [Type] = 'AuditDeptNo' AND CoCode = @CoCode AND [Value] = @DeptNo
		                AND ((StartDate IS NULL AND EndDate IS NULL)
		                  OR (StartDate IS NULL AND GETDATE() < EndDate)
		                  OR (EndDate IS NULL AND GETDATE() > StartDate)
		                  OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate))

                ");

            var sqlCoCodeByDeptNoData = ee.ExecuteDataTable(sqlCoCodeByDeptNo, sqlParamsCoCodeByDeptNo);
            checkCount = sqlCoCodeByDeptNoData != null ? sqlCoCodeByDeptNoData.Rows.Count : 0;
            if (checkCount != 0) return true;

            //取得一般公司的指定部門資料SQL語法
            var sqlParamsByDeptNo = new
            {
                DeptNo = deptno
            };

            var sqlByDeptNo = string.Format(@"
                SELECT *
                FROM FRM177_R5
                WHERE [Type] = 'AuditDeptNo' AND CoCode = '*' AND [Value] = @DeptNo
		                AND ((StartDate IS NULL AND EndDate IS NULL)
		                  OR (StartDate IS NULL AND GETDATE() < EndDate)
		                  OR (EndDate IS NULL AND GETDATE() > StartDate)
		                  OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate))
                ");

            var sqlByDeptNoData = ee.ExecuteDataTable(sqlByDeptNo, sqlParamsByDeptNo);
            checkCount = sqlByDeptNoData != null ? sqlByDeptNoData.Rows.Count : 0;
            if (checkCount != 0) return true;

            return false;
        }

    }



    #endregion

}