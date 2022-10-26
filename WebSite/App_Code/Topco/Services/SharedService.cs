using BPM.Client;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Services;

/// <summary>
/// CommonService 的摘要描述
/// </summary>
public class SharedService
{
    private readonly IDbService _dbSrv;
    private readonly ILogService _logSrv;
    public SharedService()
    {
        _dbSrv = new DbService();
        _logSrv = new LogService();
    }

    /// <summary>
    /// 將帶有?,#,!的員工編號處理為正常編號0 (ex. ?0004 --> 00004)
    /// </summary>
    /// <param name="userId">一個帶有?,#,!的員工編號</param>
    /// <returns>第一碼為0的員工編號</returns>
    public string ToCorrectUserId(string userId)
    {
        string returnValue = userId;
        // 特殊處理 遇到 user 員工編號有 ?0000 開頭就替換成 0
        if (returnValue.Contains("?")) returnValue = returnValue.Replace('?', '0');
        if (returnValue.Contains("#")) returnValue = returnValue.Replace('#', '0');
        if (returnValue.Contains("!")) returnValue = returnValue.Replace('!', '0');
        return returnValue;
    }
    /// <summary>
    /// 取得資料綁定組成字串
    /// </summary>
    /// <param name="sourceName">資料庫名稱</param>
    /// <param name="tableName">資料表</param>
    /// <param name="colName">資料表欄位</param>
    /// <returns></returns>
    public string GetBindString(string sourceName, string tableName, string colName)
    {
        return string.Format("{0}:{1}.{2}", sourceName, tableName, colName);
    }
    /// <summary>
    /// 取得轉換後EF ID
    /// </summary>
    /// <param name="userID"></param>
    /// <returns></returns>
    public string GetEasyFlowHashID(string userID)
    {
        var userid = string.Empty;
        var tOriData = Encoding.UTF8.GetBytes(userID);
        var sRet = Convert.ToBase64String(tOriData);
        var iLength = sRet.Length;
        var ran = new Random();

        if (iLength <= 0) return userid;

        for (int i = 0; i < iLength * 2; i++)
        {
            if (i % 2 == 0)
            {
                userid += sRet.Substring(i / 2, 1);
                continue;
            }

            userid += (char)(65 + (ran.Next() % 26));
        }

        return userid;
    }
    /// <summary>
    /// 取得轉換後的Super EF ID
    /// </summary>
    /// <param name="userID"></param>
    /// <returns></returns>
    public string GetEasyFlowSuperHashId(string userID)
    {
        var szPlainTextKey = string.Format("{0}@{1}#ZWlwLnRvcGNvLWdsb2JhbC5jb20=", userID, DateTime.Now.AddHours(1).ToString("yyyyMMdd"));

        using (var md5Hash = System.Security.Cryptography.MD5.Create())
        {

            var data = md5Hash.ComputeHash(Encoding.UTF8.GetBytes(szPlainTextKey));
            var sBuilder = new StringBuilder();
            for (int i = 0; i < data.Length; i++)
            {
                sBuilder.Append(data[i].ToString("x2"));
            }

            return sBuilder.ToString();
        }
    }
    /// <summary>
    /// 設定關卡補充資訊
    /// </summary>
    /// <param name="data"></param>
    /// <returns></returns>
    public bool SetExtraStepInfo(ExtraStepDataModel data)
    {
        try
        {
            var sql = @"
                INSERT INTO TOPCO_BPM.dbo.App_BPM_ExtraInstProcSteps([StepID],[TaskID],[HasReportTo])
                select (select max(StepID) from BPMDB.dbo.BPMInstProcSteps where TaskID = @TaskID) as 'StepID',@TaskID as 'TaskID', @HasReportTo as 'HasReportTo'
            ";
            var sqlParams = new
            {
                TaskID = data.TaskID,
                HasReportTo = data.HasReportTo.Value
            };

            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
            {
                return ee.Execute(sql, sqlParams) > 0;
            }            
        }
        catch (Exception ex)
        {
            _logSrv.Log(LogLevel.Information, ex);
        }
        return false;
    }
}