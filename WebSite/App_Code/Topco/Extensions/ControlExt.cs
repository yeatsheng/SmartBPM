using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;

/// <summary>
/// ControlExt 的摘要描述
/// </summary>
public static class ControlExt
{
    #region BPM資料綁定
    /// <summary>
    /// 取得資料綁定字串
    /// </summary>
    /// <param name="ctl"></param>
    /// <param name="connName">資料庫名稱</param>
    /// <param name="tableName">資料表名稱</param>
    /// <returns></returns>
    public static string GetBPMBindingString(this WebControl ctl, string tableName, string connName = "BPMFORMDBConnString")
    {
        return GetBPMBindingString(ctl, tableName, ctl.ID.Substring(3), connName);
    }
    /// <summary>
    /// 取得資料綁定字串
    /// </summary>
    /// <param name="ctl"></param>
    /// <param name="connName">資料庫名稱</param>
    /// <param name="tableName">資料表名稱</param>
    /// <param name="colName">資料表欄位名稱</param>
    /// <returns></returns>
    public static string GetBPMBindingString(this WebControl ctl, string tableName, string colName, string connName = "BPMFORMDBConnString")
    {
        return new UnclassifiedService().GetBindString(connName, tableName, colName);
    }
    #endregion
}