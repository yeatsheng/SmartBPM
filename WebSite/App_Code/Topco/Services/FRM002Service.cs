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
/// FRM002Service 的摘要描述
/// </summary>
public class FRM002Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    private const string FORM_ID = "002";
    private readonly ProjectService _projSrv;
    public FRM002Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
        _logSrv = new LogService();
        _projSrv = new ProjectService();
    }

    // 共用方法，移除重複的工號
    private string RemoveDuplicateUsers(string users, string usersToExclude)
    {
        if (string.IsNullOrEmpty(users)) return users;

        var userList = new HashSet<string>(users.Split(';').Where(u => !string.IsNullOrEmpty(u)));
        var excludeList = new HashSet<string>(usersToExclude.Split(';').Where(u => !string.IsNullOrEmpty(u)));

        // 移除重複的工號
        userList.ExceptWith(excludeList);

        return string.Join(";", userList);
    }

    //取得年度可用總金額
    public string GetYearSubsidy(string cocode, string DClass)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            // 先嘗試使用原始 cocode 查詢
            var sql = string.Format(@"
            SELECT TOP 1 SubsidyMax FROM FRM002_R1
            WHERE cocode = '{0}'
            AND DClassMin <= '{1}'
            AND '{1}' <= DClassMax
            AND XStatus = 'Y'
            ORDER BY SubsidyMin
", cocode, DClass);

            var result = ee.ExecuteScalar(sql);

            // 如果沒有找到結果，則使用 '*' 作為 cocode 再查詢一次
            if (result == null)
            {
                sql = string.Format(@"
                SELECT TOP 1 SubsidyMax FROM FRM002_R1
                WHERE cocode = '*'
                AND DClassMin <= '{0}'
                AND '{0}' <= DClassMax
                AND XStatus = 'Y'
                ORDER BY SubsidyMin
", DClass);

                result = ee.ExecuteScalar(sql);
            }

            //return result != null ? string.Format("{0:N0}", Convert.ToDecimal(result)) : string.Empty;

            return result != null ? result.ToString() : string.Empty;
        }
    }

    //累計補助金額
    public string GetAccumulatedSubsidy(string cocode,string year1, string empno)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
        {
            var year = "2025";

            var sql = string.Format(@"
            SELECT SUM(FEE4) AS COST FROM Edureport
            WHERE cocode = '{0}'
            AND CONVERT(VARCHAR(20),DATE1,112) LIKE '%{1}%'
            AND EMPNO = '{2}'
", cocode, year1, empno);

            var result = ee.ExecuteScalar(sql);
            return result != null ? result.ToString() : string.Empty;
        }
    }

    //本年度已修習學分
    public string GetCreditsEarned(string cocode, string year1, string empno)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
        {
            //正式區
            var sql = string.Format(@"
            SELECT Credits_ThisYear FROM [10.129.1.178].[TrainingASP3].[dbo].[V_TopcoEmpSumTrainingScore]
            WHERE EmployeeID  = '{0}'
            AND PassYear = '{1}'
", empno, year1);

            var result = ee.ExecuteScalar(sql);
            return result != null ? result.ToString() : string.Empty;
        }
    }
}