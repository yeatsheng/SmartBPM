using BPM.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlTypes;
using System.Linq;
using System.ServiceModel.Configuration;
using System.Text.RegularExpressions;
using Topco.DAL.Services.DB;
using Topco.Utility.Services;
/// <summary>
/// FRM214Service 的摘要描述
/// </summary>TPDBConnString
public class FRM214Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    private readonly CommonService _commonSrv;
    private const string FORM_ID = "214";
    private const string FORM_Name = "FRM214";
    public FRM214Service(IDbService dbSrv)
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
    public string GetAllUsersInStationA(Form214Data formData)
    {
        var bpChainId = "supers-3";//supers-3 簽到總經理等級
        List<string> Users = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo).Split(';').ToList();

        var nextUsers = string.Join(";", Users.ToArray());

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }

    /// <summary>
    /// 取得D-人事處主管
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationD(Form214Data formData)
    {
        //1.	取得表單公司別的人力資源處(00230)的部門主管
        List<string> Users = _procSrv.GetLeader(formData.APP_EFORM_COMMON.Cocode, "00230").Split(';').ToList();

        var nextUsers = string.Join(";", Users.ToArray());

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }

    /// <summary>
    /// 取得E-人事部主管
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationE(Form214Data formData)
    {
        //1.	取得表單公司別的人事部(00231)的部門主管
        List<string> Users = _procSrv.GetLeader(formData.APP_EFORM_COMMON.Cocode, "00231").Split(';').ToList();

        var nextUsers = string.Join(";", Users.ToArray());

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }

    #region UI Data 

    /// <summary>
    /// 取得實際的到職日期SQL語法
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="applyEmpNo"></param>
    /// <returns></returns>
    public DataTable GetActuallyHireDate(string cocode, string applyEmpNo)
    {
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString))
        {
            var dblinkInfo = _commonSrv.GetDbLink(cocode);
            var sqlParams = new
            {
                CoCode = cocode,
                ApplyEmpNo = applyEmpNo
            };
            var sql = string.Format(@"
                SELECT to_char(to_date(hiredate,'yyyyMMdd') - startyear,'yyyy/MM/dd') AS ActuallyHireDate, 
                           grp_hiredate, hiredate, startyear, dclass 
                FROM {0}.dcd003@{1} 
                WHERE cocode =:CoCode AND empno =:ApplyEmpNo and estatus<>'3'
                                    ", dblinkInfo.DBUSER, dblinkInfo.DBLINK);
            dtResult = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dtResult;
    }

    /// <summary>
    /// 取得到職日後已發過的表單資料SQL語法
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="applyEmpNo"></param>
    /// <returns></returns>
    public DataTable GetActuallyHireDateSendForm(Form214Data formData)
    {
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var childID = string.Format("'{0}'", string.Join("','", formData.FRM214_D1.Select(x => x.ChildID).ToList()));
            string RejectConditionBPM = "";
            if (!string.IsNullOrEmpty(formData.FRM214.BPMFormState) && formData.FRM214.BPMFormState == "reject")
            {
                RejectConditionBPM = string.Format("and a.FormInstID<>@FormInstID");
            }
            var sqlParams = new
            {
                CoCode = formData.APP_EFORM_COMMON.Cocode,
                ApplyEmpNo = formData.APP_EFORM_COMMON.ApplyEmpNo,
                ActuallyHireDate = formData.FRM214.ActuallyHireDate,
                FormInstID = formData.FRM214.FormInstID
            };

            var sql = string.Format(@"
                with K2 as (
	                select a.CoCode, a.ApplyDate, b.ChildName, b.ChildID  
	                from TOPCO_EFORM.dbo.FRM214 a
	                inner join TOPCO_EFORM.dbo.FRM214_D1 b on a.CoCode = b.CoCode and a.FormInstID = b.FormInstID
	                where a.Status in ('RUNNING', 'FILED') and a.Action <> 'REJECT' 
			                and a.CoCode =@CoCode and a.ApplyEmpno = @ApplyEmpNo 
			                and a.ApplyDate > @ActuallyHireDate 
			                and b.ChildID in (@ChildID) 
                ),
                BPM as (
	                select a.CoCode, d.ApplyDate, b.ChildName, b.ChildID  
	                from TOPCO_BPM.dbo.FRM214 a
	                inner join TOPCO_BPM.dbo.FRM214_D1 b on b.TaskID = a.TaskID
	                inner join BPMDB.dbo.BPMInstTasks c on c.TaskID = a.TaskID
	                inner join TOPCO_BPM.dbo.APP_EFORM_COMMON d on d.TaskID = a.TaskID
	                where c.State in ('Running', 'Approved')
			                and a.CoCode = @CoCode and d.ApplyEmpno = @ApplyEmpNo 
			                and d.ApplyDate > @ActuallyHireDate 
			                and b.ChildID in (@ChildID) 
                            @RejectConditionBPM
                )
                select * from K2
                union all
                select * from BPM
                                    ");
            sql = sql.Replace("@ChildID", childID);
            sql = sql.Replace("@RejectConditionBPM", RejectConditionBPM);
            dtResult = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dtResult;
    }


    #endregion

}