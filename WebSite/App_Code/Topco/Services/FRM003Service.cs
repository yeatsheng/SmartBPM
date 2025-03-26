using System;
using System.Collections.Generic;
using System.Data;
using Topco.DAL.Services.DB;

/// <summary>
/// FRM003Service 的摘要描述
/// </summary>
public class FRM003Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly SharedService _sharedSrv;
    private const string FORM_ID = "003";
    public FRM003Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
        _sharedSrv = new SharedService();
    }
    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationA(Form003Data formData)
    {
        var ccodeValue = formData.APP_EFORM_COMMON.Cocode;
        var bpChainId = "";

        if (formData.APP_EFORM_COMMON.Cocode.StartsWith("T") || formData.APP_EFORM_COMMON.Cocode.StartsWith("Z") || formData.APP_EFORM_COMMON.Cocode.StartsWith("P"))
        {
            if (formData.FRM003.AreaId.Equals("1"))
            {
                bpChainId = "supers-3";
            }
            else if (formData.FRM003.AreaId.Equals("2"))
            {
                bpChainId = "supers-1";
            }
        }
        else if (formData.APP_EFORM_COMMON.Cocode.StartsWith("M"))
        {
            bpChainId = "supers-3";
        }
        else
        {
            bpChainId = "supers-1";
        }

        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }


    /// <summary>
    /// 取得相關會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationB(Form003Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN, formData.APP_EFORM_COMMON.IsCosignByAdd);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }

    public DataTable GetAttachForm002(string empno, string cocode)
    {
        return _sharedSrv.GetFormHistoryList(cocode, empno, new List<string> { "002" });
    }


        
    public DataTable GetFiler(string cocode, string FORMINSTID)
    {
        var sql = string.Format(@"
                                SELECT SbookingDate,EbookingDate,Area FROM[TOPCO_EFORM].[dbo].[FRM028] WHERE CoCode = '{0}' AND FormInstID = '{1}'
        ", cocode, FORMINSTID);
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
        {
            var sqlParams = new {cocode = cocode, FormInstID = FORMINSTID};
            return ee.ExecuteDataTable(sql, sqlParams); ;
            //return ee.ExecuteDataTable(sql);
        }
    }
    //sql為空執行sql2
    public string GetALLDate(string cocode, string FORMINSTID)
    {
        var sql = string.Format(@"SELECT SbookingDate FROM [TOPCO_EFORM].[dbo].[FRM028] WHERE CoCode = '{0}' AND FormInstID = '{1}'",
                                 cocode, FORMINSTID);

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
        {
            var sqlParams = new { cocode = cocode, FormInstID = FORMINSTID };
            var result = ee.ExecuteScalar(sql, sqlParams);

            if (result == null) // 判断结果是否为空 || result == DBNull.Value
            {
                var sql2 = string.Format(@"SELECT SbookingDate FROM [TOPCO_BPM].[dbo].[FRM028] WHERE CoCode = '{0}' AND FormInstID = '{1}'",
                                 cocode, FORMINSTID);
                var result2 = ee.ExecuteScalar(sql2, sqlParams);
                return result2.ToString();
            }

            return result.ToString();
        }
    }



    public DataTable GetallDateD1(string cocode, string FORMINSTID)
    {
        try
        {
            var sql = "SELECT * FROM [TOPCO_BPM].[dbo].[FRM002_D1] WHERE CoCode = @cocode AND FormInstID = @FormInstID";
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
            {
                var sqlParams = new { cocode = cocode, FormInstID = FORMINSTID };
                var dt = ee.ExecuteDataTable(sql, sqlParams);

                if (dt != null && dt.Rows.Count > 0)
                {
                    Console.WriteLine("查詢結果：" + dt.Rows.Count);
                }
                else
                {
                    Console.WriteLine("查詢無資料");
                }

                return dt;
            }
        }
        catch (Exception ex)
        {
            Console.WriteLine("SQL 執行錯誤：" + ex.Message);
            throw;
        }
    }


    public DataTable GetallDate(string cocode, string FORMINSTID)
    {
        var sql = "SELECT* FROM[TOPCO_BPM].[dbo].[FRM002] WHERE CoCode = @cocode  AND FormInstID = @FormInstID";
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParams = new { cocode = cocode, FormInstID = FORMINSTID };
            var result = ee.ExecuteScalar(sql, sqlParams);
            return ee.ExecuteDataTable(sql, sqlParams); ;
            //return result.ToString();
        }

    }
    public string GetSDate(string cocode, string FORMINSTID)
    {
        var sql = "SELECT SbookingDate FROM[TOPCO_EFORM].[dbo].[FRM028] WHERE CoCode = @cocode  AND FormInstID = @FormInstID";
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
        {
            var sqlParams = new { cocode = cocode, FormInstID = FORMINSTID };
            var result = ee.ExecuteScalar(sql, sqlParams);
            return result.ToString();
        }

    }
    public string GetEDate(string cocode, string FORMINSTID)
    {
        var sql = "SELECT EbookingDate FROM[TOPCO_EFORM].[dbo].[FRM028] WHERE CoCode = @cocode  AND FormInstID = @FormInstID";

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
        {
            var sqlParams = new { cocode = cocode, FormInstID = FORMINSTID };
            var result = ee.ExecuteScalar(sql, sqlParams);
            return result.ToString();
        }

    }
    public string GetEArea(string cocode, string FORMINSTID)
    {

        var sql = "SELECT AreaId FROM[TOPCO_EFORM].[dbo].[FRM028] WHERE CoCode = @cocode  AND FormInstID = @FormInstID";
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
        {
            var sqlParams = new { cocode = cocode, FormInstID = FORMINSTID };
            var result = ee.ExecuteScalar(sql, sqlParams);
            return result.ToString();
        }
    }

    /// <summary>
    /// 取得班別行事曆資料
    /// </summary>
    /// <param name="Cocode">公司別</param>
    /// <param name="Empno">工號</param>
    /// <param name="Date">日期(格式:yyyyMMdd)</param>
    //private Topco_HR_WorkSchedule_Info GetWorkSchedule(string Cocode, string Empno, string Date)
    //{
    //    try
    //    {
    //        Topco_HR_Method hrMethod;
    //        Topco_HR_WorkSchedule_Info info;
    //        string date;

    //        //hrMethod1 = new Topco_HR_Method(AppSetting.UMDBServer, DBHelper.GetUMDBConnString(Cocode));
    //        hrMethod = new Topco_HR_Method(Cocode,Empno);
            
    //        date = Date.Replace("/", "");

    //        if (!hrMethod.Get_WorkScheduleInfo(Cocode, Empno, date, out info))
    //        {
    //            //throw new Exception(PageLangs.GetText("EForm004_alert31", "取得班別行事曆資料失敗"));
    //        }

    //        return info;
    //    }
    //    catch (Exception EX)
    //    {
    //        throw new Exception(EX.Message);
    //    }
    //}

}