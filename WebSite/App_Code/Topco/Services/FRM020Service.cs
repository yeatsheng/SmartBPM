using iTextSharp.text;
using Newtonsoft.Json;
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

/// <summary>
/// FRM020Service 的摘要描述
/// </summary>
public class FRM020Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    private const string FORM_ID = "020";
    public FRM020Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
        _logSrv = new LogService();
    }
    /// <summary>
    /// 取得所有會簽人員資料
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="LoginUser"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns>
    public string GetAllUsersInStationB(Form020Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN);

        if (string.IsNullOrEmpty(nextUser)) return string.Empty;

        return nextUser;
    }
    /// <summary>
    /// 取得負責人員階層主管資料
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="LoginUser"></param>
    /// <param name="bpStation"></param>
    /// 
    /// <param name="ChargeEmp"></param>
    /// <param name="IsImportantDiff "></param>
    /// <returns></returns>
    ///1.	階層主管節點的第一位簽核人為負責人員{ChargeEmp}
    ///2.	取得負責人的所有階層主管
    ///3.	預設簽核至總經理層級
    ///4.	若勾選“有重大差異追蹤表”{IsImportantDiff}簽核至執行長層級 

    public string GetAllUsersInStationA(Form020Data formData)
    {
        var bpChainId = "supers-3";//supers-3 簽到總經理等級
        var ChargeEmpNo = formData.FRM020.ChargeEmp;// 階層主管節點的第一位簽核人為負責人員{ ChargeEmp}
        if (formData.FRM020.IsImportantDiff == "1")// 如果等於1=是,0=否. 若勾選“有重大差異追蹤表”{IsImportantDiff}簽核至執行長層級 
        {
            bpChainId = "supers-1"; //supers-1 簽到執行長等級
        }
        //var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.FRM020.DeptNo, formData.FRM020.ChargeEmp);
        var nextUsersList = nextUsers.Split(';').ToList();
        nextUsersList.Remove(ChargeEmpNo);
        nextUsersList.Insert(0, ChargeEmpNo);
        if (string.IsNullOrEmpty(string.Join(";", nextUsersList))) return string.Empty;
        return string.Join(";", nextUsersList);
    }

    #region UI Data
    /// <summary>
    /// 取得損益數據資料
    /// </summary>
    /// <param name="CoCode"></param>
    /// <param name="DeptNo"></param>
    /// <param name="YM"></param>
    /// <returns></returns>
    public DataTable GetRPTIsDiff(string cocode, string deptno, string ym)
    {
        DataTable dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParams = new { CoCode = cocode, DeptNo = deptno, YM = ym };
            var sql = string.Format(@"
                          select a.*
                                ,case when DifferenceDesc is null then '' else DifferenceDesc end DifferenceDesc
                          from TOPCO_WARROOM.dbo.RPT_IS_DIFF a 
                          left join(
                            select a.TaskID TaskID,b.DifferenceDesc,b.acct_attr_id
                            from(
                              select max(TaskID)TaskID
                              from TOPCO_BPM.dbo.FRM020_D1
                              where CoCode=@CoCode and DeptNo=@DeptNo and YM=CONVERT(varchar(6),DATEADD(MONTH,-1, concat(@YM,'01')),112)
                             )a left join TOPCO_BPM.dbo.FRM020_D1 b on a.TaskID=b.TaskID
                          )b on a.Acct_Attr_id=b.acct_attr_id
                          where CoCode=@CoCode and DeptNo=@DeptNo and YM=@YM

                                ");


            dt = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dt;
    }

    /// <summary>
    /// 取得業務部門資料
    /// </summary>
    /// <param name="CoCode"></param>
    /// <returns></returns>
    public DataTable GetDeptData(string cocode)
    {
        DataTable dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sqlParams = new { CoCode = cocode };
            var sql = string.Format(@"
                          select a.cocode, a.deptno, a.deptabbv, a.leader, b.EMPNAMEC as leaderName, a.c_deptno,
                                    case  when a.cocode='T' then 'T0000'  when a.cocode='Z' then 'Z0000'  when a.cocode='M' then 'M0000'  when a.cocode='H' then 'H0000'  when a.cocode='K' then 'K0000'  when a.cocode='L' then 'L0000'
                                          when substr(a.g_deptno,1,2)='00' then 'A0000' when substr(a.g_deptno,1,2)='01' then '01000'  when substr(a.g_deptno,1,2)='02' then '02000' 
                                          when substr(a.g_deptno,1,2)='03' then '03000' when substr(a.g_deptno,1,2)='04' then '04000' when substr(a.g_deptno,1,2)='05' then '05000' 
                                          when substr(a.g_deptno,1,2)='06' then '06000' when substr(a.g_deptno,1,2)='07' then '07000' when substr(a.g_deptno,1,2)='08' then '08000' else '' end || ' ' ||
                                    case  when a.cocode='T' then '上海崇誠' when a.cocode='Z' then '蘇州崇越' when a.cocode='M' then '敏盛' when a.cocode='H' then '建越' when a.cocode='K' then '冠越' 
                                          when a.cocode='P' then '嘉益能源' when a.cocode='L' then '康寶生醫' when a.cocode='J07' then '安永生技'
                                          when substr(a.g_deptno,1,2)='00' then '幕僚' when substr(a.g_deptno,1,2)='01' then '第一事業群' when substr(a.g_deptno,1,2)='02' then '第二事業群' 
                                          when substr(a.g_deptno,1,2)='03' then '第三事業群' when substr(a.g_deptno,1,2)='04' then '環工事業群' when substr(a.g_deptno,1,2)='05' then '第五事業群' 
                                          when substr(a.g_deptno,1,2)='06' then '第六事業群' when substr(a.g_deptno,1,2)='07' then '第能源事業群' when substr(a.g_deptno,1,2)='08' then '新事業群' 
                                          else '' end || ' ' || a.deptno || ' ' || a.deptabbv as newFiled ,
                                    case  when a.cocode='T' then 'T0000'  when a.cocode='Z' then 'Z0000'  when a.cocode='M' then 'M0000'  when a.cocode='H' then 'H0000'  when a.cocode='K' then 'K0000'  when a.cocode='L' then 'L0000'
                                          when substr(a.g_deptno,1,2)='00' then 'A0000' when substr(a.g_deptno,1,2)='01' then '01000'  when substr(a.g_deptno,1,2)='02' then '02000' 
                                          when substr(a.g_deptno,1,2)='03' then '03000' when substr(a.g_deptno,1,2)='04' then '04000' when substr(a.g_deptno,1,2)='05' then '05000' 
                                          when substr(a.g_deptno,1,2)='06' then '06000' when substr(a.g_deptno,1,2)='07' then '07000' when substr(a.g_deptno,1,2)='08' then '08000' else '' end as GroupNo ,
                                    case  when a.cocode='T' then '上海崇誠' when a.cocode='Z' then '蘇州崇越' when a.cocode='M' then '敏盛' when a.cocode='H' then '建越' 
                                          when a.cocode='K' then '冠越' when a.cocode='P' then '嘉益能源' when a.cocode='L' then '康寶生醫' when a.cocode='J07' then '安永生技'
                                          when substr(a.g_deptno,1,2)='00' then '幕僚' when substr(a.g_deptno,1,2)='01' then '第一事業群' when substr(a.g_deptno,1,2)='02' then '第二事業群' 
                                          when substr(a.g_deptno,1,2)='03' then '第三事業群' when substr(a.g_deptno,1,2)='04' then '環工事業群' when substr(a.g_deptno,1,2)='05' then '第五事業群' 
                                          when substr(a.g_deptno,1,2)='06' then '第六事業群' when substr(a.g_deptno,1,2)='07' then '第能源事業群' when substr(a.g_deptno,1,2)='08' then '新事業群' else '' end as GroupName
                            from dcd002$master a,dcd003$master b 
                            where a.COCODE=b.cocode and a.leader=b.EMPNO and a.cocode=:CoCode
                            and a.status='1' and a.deptno<>'00000'  
                            order by a.g_deptno


                                ");
            dt = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dt;
    }

    /// <summary>
    /// 取得負責人員資料
    /// </summary>
    /// <param name="CoCode"></param>
    /// <param name="ApplyEmpNo"></param>
    /// <returns></returns>
    public DataTable GetChargeEmp(string cocode, string applyempno)
    {
        DataTable dtResult = new DataTable();
        DataTable dtCoCodeList = new DataTable();
        //取得公司別群組資料
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParamsCoCodeList = new { CoCode = cocode, ApplyEmpNo = applyempno };
            var sqlCoCodeList = string.Format(@"
                            SELECT CoCodeList
                            FROM FRM020_R1 
                            WHERE ((StartDate IS NULL AND EndDate IS NULL)
		                              OR (StartDate IS NULL AND GETDATE() < EndDate)
		                              OR (EndDate IS NULL AND GETDATE() > StartDate)
		                              OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate))
	                              AND CoCode = CoCode AND ApplyEmpNo = @ApplyEmpNo

                                ");
            dtCoCodeList = ee.ExecuteDataTable(sqlCoCodeList, sqlParamsCoCodeList);
        }
        string strCoCodeList = cocode;
        if (dtCoCodeList.Rows.Count > 0)
        {
            strCoCodeList = "";
            foreach (DataRow row in dtCoCodeList.Rows)
            {
                strCoCodeList = row["CoCodeList"].ToString(); //需確認會不會同時有多筆導致抓取順序異常
            }
            strCoCodeList = strCoCodeList.Replace(",", "','");
        }
        //取得負責人工號
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            string sql = string.Format(@"
                            select distinct a.cocode, a.empno, a.empnamec, a.empnamee, b.g_deptno, b.deptno, b.deptabbv, quitdate, 
                              a.empno || ' ' || a.empnamec as newFiled
                            from dcd003$master a
                            inner join dcd002$master b on a.cocode = b.cocode and a.deptno = b.deptno
                            where a.cocode in ('{0}') 
                              and (a.empno not like '?%' and a.empno <> '*' and a.empno not like '#%' and a.empno not like '@%' ) 
                              and a.estatus <> '3' and a.quitdate is null 
                                ", strCoCodeList);
            dtResult = ee.ExecuteDataTable(sql);
        }
        return dtResult;
    }
    #endregion
}