using BPM.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Reflection.Emit;
using System.Web;
using System.Windows.Forms;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;

/// <summary>
/// FRM001Service 的摘要描述
/// </summary>
public class FRM001Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly SharedService _sharedSrv;
    private const string FORM_ID = "001";
    public FRM001Service(IDbService dbSrv)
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
    public string GetAllUsersInStationA(Form001Data formData)
    {
        var ccodeValue = formData.APP_EFORM_COMMON.Cocode;
        var bpChainId = "";

        if (formData.APP_EFORM_COMMON.Cocode == "T" || formData.APP_EFORM_COMMON.Cocode == "Z" || formData.APP_EFORM_COMMON.Cocode == "P")
        {
            if (formData.FRM001.AreaId.Equals("1"))
            {
                bpChainId = "supers-3";
            }
            if (formData.FRM001.AreaId.Equals("2"))
            {
                bpChainId = "supers-1";
            }
        }
        else if (formData.APP_EFORM_COMMON.Cocode == "M")
        {
                bpChainId = "supers-3";
        }
        else {
                 bpChainId = "supers-1";

        }



        //var bpChainId = "supers-6";
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    /// <summary>
    /// 取得相關會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationB(Form001Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }

    public DataTable GetAttachForm028(string empno, string cocode)
    {
        return _sharedSrv.GetFormHistoryList(cocode, empno, new List<string> { "028" });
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


    public string GetSDate(string cocode, string FORMINSTID)
    {
        
            var sql = string.Format(@" SELECT SbookingDate FROM[TOPCO_EFORM].[dbo].[FRM028] WHERE CoCode = @cocode  AND FormInstID = @FormInstID
        ", cocode, FORMINSTID);
        //var sql = string.Format(@" SELECT SbookingDate FROM[TOPCO_EFORM].[dbo].[FRM028] WHERE CoCode = '{0}' AND FormInstID = '{1}'
        //", cocode, FORMINSTID);
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
        {
            var sqlParams = new { cocode = cocode, FormInstID = FORMINSTID };
            var result = ee.ExecuteScalar(sql, sqlParams);
            return result.ToString();
        }

    }
    public string GetEDate(string cocode, string FORMINSTID)
    {
        var sql = string.Format(@" SELECT EbookingDate FROM[TOPCO_EFORM].[dbo].[FRM028] WHERE CoCode = '{0}' AND FormInstID = '{1}'
        ", cocode, FORMINSTID);
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
        {
            var sqlParams = new { cocode = cocode, FormInstID = FORMINSTID };
            var result = ee.ExecuteScalar(sql, sqlParams);
            return result.ToString();
        }

    }
    public string GetEArea(string cocode, string FORMINSTID)
    {
        var sql = string.Format(@" SELECT Area FROM[TOPCO_EFORM].[dbo].[FRM028] WHERE CoCode = '{0}' AND FormInstID = '{1}'
        ", cocode, FORMINSTID);

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
        {
            var sqlParams = new { cocode = cocode, FormInstID = FORMINSTID };
            var result = ee.ExecuteScalar(sql, sqlParams);
            return result.ToString();
        }
    }

}