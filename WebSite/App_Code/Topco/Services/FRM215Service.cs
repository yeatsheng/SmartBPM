using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlTypes;
using System.Linq;
using System.ServiceModel.Configuration;
using System.Text.RegularExpressions;
using Topco.DAL.Services.DB;
using Topco.Utility.Extends;
using Topco.Utility.Services;
/// <summary>
/// FRM215Service 的摘要描述
/// </summary>TPDBConnString
public class FRM215Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    private readonly CommonService _commonSrv;
    private const string FORM_ID = "215";
    private const string FORM_Name = "FRM215";
    public FRM215Service(IDbService dbSrv)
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
    public string GetAllUsersInStationA(Form215Data formData)
    {

        var bpChainId = "supers-5";//supers-5 簽到協理等級
        List<string> Users = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo).Split(';').ToList();

        var nextUsers = string.Join(";", Users.ToArray());

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }

    #region UI Data 

    /// <summary>
    /// 自動完成-取得員工SQL語法
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetEmpNoData(string cocode)
    {
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {
            var sqlParams = new
            {
                CoCode = cocode
            };

            var sql = string.Format(@"
                select a.cocode,a.empno,a.empnamec,a.deptno,b.deptabbv,a.estatus,a.hiredate,a.quitdate 
                from dcd003 a 
                left join dcd002 b on a.cocode=b.cocode and a.deptno=b.deptno 
                where a.cocode=:CoCode and a.quitdate is null and a.estatus <> '3' 
                order by a.empno
                ");

            dtResult = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dtResult;
    }

    /// <summary>
    /// 自動完成-取得兒童資料SQL語法
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetChildNameData(string cocode, string applyEmpno)
    {
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMDBConnString))
        {
            var sqlParams = new
            {
                CoCode = cocode,
                ApplyEmpno = applyEmpno
            };

            var sql = string.Format(@"
               with K2Data as 
                (
	                select distinct a.ChildName, a.ChildID, Convert(nvarchar(8), a.ChildBirthday, 112) as ChildBirthday,
		                   a.Allowance, Convert(nvarchar(8), a.AllowanceDate, 112) as AllowanceDate, 
		                   Convert(nvarchar(8), b.XDateTime, 112) as FilingDate
	                from TOPCO_EFORM.dbo.FRM214_D1 a 
	                left join TOPCO_EFORM.dbo.FRM214 b on a.CoCode=b.CoCode and a.FormInstID=b.FormInstID 
	                where Status='FILED' and a.CoCode=@CoCode and b.ApplyEmpno=@ApplyEmpno
                ),
                BPMData as
                (
	                select distinct a.ChildName, a.ChildID, Convert(nvarchar(8), a.ChildBirthday, 112) as ChildBirthday,
		                   a.Allowance, Convert(nvarchar(8), a.AllowanceDate, 112) as AllowanceDate, 
		                   Convert(nvarchar(8), c.XDateTime, 112) as FilingDate
	                from TOPCO_BPM.dbo.FRM214_D1 a 
	                inner join BPMDB.dbo.BPMInstTasks b on b.TaskID = a.TaskID
	                inner join TOPCO_BPM.dbo.APP_EFORM_COMMON c on c.TaskID = a.TaskID
	                where b.State = 'Approved' and a.CoCode=@CoCode and c.ApplyEmpNo=@ApplyEmpno
                )
                select *, 'K2' as FormSource from K2Data
                union all
                select *, 'BPM' as FormSource from BPMData

                ");

            dtResult = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dtResult;
    }

    /// <summary>
    /// 取得育兒津貼資料SQL語法
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="CurrentYear"></param>
    /// <param name="CurrentMonth"></param>
    /// <returns></returns>
    public DataTable GetChildAllwanceData(string cocode, string CurrentYear, string CurrentMonth)
    {
        List<ChildAllwanceResult> result = new List<ChildAllwanceResult>();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMDBConnString))
        {
            int currentYYYY = int.Parse(CurrentYear);
            int currentMM = int.Parse(CurrentMonth);

            var sqlParams = new
            {
                CoCode = cocode,
                CurrentMonth1 = new DateTime(currentYYYY, currentMM, 1),// '{當月1號，ex：20240601}'
                CurrentMonth15 = new DateTime(currentYYYY, currentMM, 15, 23, 59, 00),//'{當月15號 23:59，ex：20240615 23:59}'
                PreMonth16 = new DateTime(currentYYYY, currentMM, 16).AddMonths(-1),// '{上月16號，ex：20240516}'
            };

            var sql = string.Format(@"
              with K2Data as
            (
	            select a.ApplyEmpno as EmpNo, a.ApplyEmpName as EmpName, a.ApplyDeptno as DeptNo, a.ApplyDeptName as DeptName,
		                0 as SubTotal, '' as HireDate, '' as QuitDate, b.ChildName, b.ChildID, 
		                Convert(nvarchar(8), b.ChildBirthday, 112) as ChildBirthday, Convert(nvarchar(8), b.AllowanceDate, 112) as AllowanceDate, b.Allowance,
		                0 as EffectDays, a.IsPreMonth,
		                a.XDateTime, Convert(nvarchar(8), a.XDateTime, 112) as FilingDate,
		                ROW_NUMBER() over (partition by a.ApplyEmpno, b.ChildID, a.IsPreMonth order by a.xdatetime desc) as GroupNo
	            from
	            (
		            select *, 'N' as IsPreMonth
		            from TOPCO_EFORM.dbo.FRM214
		            where Status = 'FILED' and CoCode = @CoCode and XDateTime <= @CurrentMonth15
		            union all
		            select *, 'Y' as IsPreMonth
		            from TOPCO_EFORM.dbo.FRM214
		            where Status = 'FILED' and CoCode=@CoCode and (XDateTime >= @PreMonth16 and XDateTime < @CurrentMonth1)
	            ) a
	            left join TOPCO_EFORM.dbo.FRM214_D1 b on a.CoCode = b.CoCode and a.FormInstID = b.FormInstID 
            ),
            BPMData as
            (
		            select c.ApplyEmpNo as EmpNo, c.ApplyEmpName as EmpName, c.ApplyDeptno as DeptNo, c.ApplyDeptName as DeptName,
		                0 as SubTotal, '' as HireDate, '' as QuitDate, b.ChildName, b.ChildID, 
		                Convert(nvarchar(8), b.ChildBirthday, 112) as ChildBirthday, Convert(nvarchar(8), b.AllowanceDate, 112) as AllowanceDate, b.Allowance,
		                0 as EffectDays, a.IsPreMonth,
		                a.XDateTime, Convert(nvarchar(8), a.XDateTime, 112) as FilingDate,
		                ROW_NUMBER() over (partition by c.ApplyEmpNo, b.ChildID, a.IsPreMonth order by a.xdatetime desc) as GroupNo
	            from
	            (
		            select c.*, d.FinishAt as XDateTime, 'N' as IsPreMonth
		            from TOPCO_BPM.dbo.FRM214 c
		            inner join BPMDB.dbo.BPMInstTasks d on d.TaskID = c.TaskID
		            where d.State = 'Approved' and c.CoCode = @CoCode and d.FinishAt <= @CurrentMonth15
		            union all
		            select c.*, d.FinishAt as XDateTime, 'Y' as IsPreMonth
		            from TOPCO_BPM.dbo.FRM214 c
		            inner join BPMDB.dbo.BPMInstTasks d on d.TaskID = c.TaskID
		            where d.State = 'Approved' and c.CoCode = @CoCode and (d.FinishAt >= @PreMonth16 and d.FinishAt < @CurrentMonth1)
	            ) a
	            inner join TOPCO_BPM.dbo.FRM214_D1 b on b.TaskID = a.TaskID 
	            inner join TOPCO_BPM.dbo.APP_EFORM_COMMON c on c.TaskID = a.TaskID 
            )
            select a.*
            from
            (
	            select *, 'K2' as FormSource from K2Data
	            where GroupNo = 1
	            union all
	            select *, 'BPM' as FormSource from BPMData
	            where GroupNo = 1
            ) a
            order by a.EmpNo, a.ChildBirthday, a.IsPreMonth
                ");

            result = ee.Query<ChildAllwanceResult>(sql, sqlParams).ToList();

            if (result != null && result.Any())
            {
                //取得實際的到職日期SQL語法
                var empNoList = string.Join("','", result.Select(x => x.EmpNo).ToList());
                var dtHireDateData = GetHireDateData(cocode, empNoList);
                result.ToList().ForEach(x =>
                {
                    var data = dtHireDateData.FirstOrDefault(y => y.EMPNO == x.EmpNo);
                    x.DeptNo = data.DEPTNO;
                    x.DeptName = data.DEPTABBV;
                    x.EmpName = data.EMPNAMEC;
                    x.HireDate = data.HIREDATE;
                    x.QuitDate = data.QUITDATE;
                    x.estatus = data.ESTATUS;
                });

            }

        }

        return result.ToDataTable<ChildAllwanceResult>();
    }

    /// <summary>
    /// 取得實際的到職日期SQL語法 
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public List<HireDateModel> GetHireDateData(string cocode, string empNo)
    {
        List<HireDateModel> dtResult = new List<HireDateModel>();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {
            var sqlParams = new
            {
                CoCode = cocode
            };

            var sql = string.Format(@"
                select a.cocode, a.empno, a.empnamec, a.deptno, b.deptabbv, a.estatus, a.hiredate, a.quitdate 
                from dcd003 a 
                left join dcd002 b on a.cocode=b.cocode and a.deptno=b.deptno 
                where a.cocode =:CoCode and a.empno in ('@empno') 
                ");
            sql = sql.Replace("@empno", empNo);
            dtResult = ee.Query<HireDateModel>(sql, sqlParams).ToList();
        }

        return dtResult;
    }

    /// <summary>
    /// 取得原公司離職日SQL語法 
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetPreQuitDateData(string cocode, string empNo, string CurrentMonth01)
    {
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {
            var sqlParams = new
            {
                CoCode = cocode,
                empno = empNo,
                nowDate = CurrentMonth01
            };

            var sql = string.Format(@"
                select valdate from dhr102 
                where cocode=:CoCode and empno=:empno and valdate>=:nowDate  
                      and estatus='1' and trancode='16' 
                order by valdate desc

                ");
            dtResult = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dtResult;
    }

    /// <summary>
    /// 每個人員小計加總後資料SQL語法
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetSubTotalData(string cocode, string formInstID)
    {
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParams = new
            {
                CoCode = cocode,
                FormInstID = formInstID
            };

            var sql = string.Format(@"
                select a.CoCode, a.FormInstID, b.YM, a.EmpNo, sum(SubTotal) as SubTotal 
                from FRM215_D1 a
                inner join FRM215 b on b.TaskID = a.TaskID
                where a.CoCode = @CoCode and a.FormInstID = @FormInstID 
                group by a.CoCode, a.FormInstID, b.YM, a.EmpNo
                ");

            dtResult = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dtResult;
    }

    #endregion

}