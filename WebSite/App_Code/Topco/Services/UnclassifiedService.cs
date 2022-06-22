using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// CommonService 的摘要描述
/// </summary>
public class UnclassifiedService
{
    public UnclassifiedService()
    {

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
}