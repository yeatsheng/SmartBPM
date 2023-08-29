using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;

/// <summary>
/// ControlExt 的摘要描述
/// </summary>
public static class ControlExt
{
    #region BPM資料綁定(WebControl)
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
        return new SharedService().GetBindString(connName, tableName, colName);
    }
    #endregion

    #region BPM資料綁定(HtmlControl)
    /// <summary>
    /// 設定BPM明細資料綁定屬性
    /// </summary>
    /// <param name="ctl"></param>
    /// <param name="ctl"></param>
    /// <param name="connName">資料庫名稱</param>
    /// <param name="tableName">資料表名稱</param>
    /// <param name="hasHeader">是否有標題</param>
    /// <param name="trHeaderCounts">標題tr欄位數量</param>
    /// <param name="trCounts">tr欄位數量</param>
    public static void SetGridAttr(this HtmlControl ctl, string tableName, string connName = "BPMFORMDBConnString", bool hasHeader = true, int? trHeaderCounts = null, int trCounts = 1)
    {
        var startIndex = trHeaderCounts ?? (hasHeader ? 1 : 0);
        ctl.Attributes.Add("xdatasource", string.Format("DataSource:{0};TableName:{1}", connName, tableName));
        ctl.Attributes.Add("dynamicarea", string.Format("{0},{1}", startIndex, trCounts));
    }
    /// <summary>
    /// 取得資料綁定字串
    /// </summary>
    /// <param name="ctl"></param>
    /// <param name="connName">資料庫名稱</param>
    /// <param name="tableName">資料表名稱</param>
    /// <returns></returns>
    public static string GetBPMBindingString(this System.Web.UI.UserControl ctl, string tableName, string connName = "BPMFORMDBConnString")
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
    public static string GetBPMBindingString(this System.Web.UI.UserControl ctl, string tableName, string colName, string connName = "BPMFORMDBConnString")
    {
        return new SharedService().GetBindString(connName, tableName, colName);
    }
    #endregion
    /// <summary>
    /// 移除屬性指定的資料
    /// </summary>
    /// <param name="ctl"></param>
    /// <param name="removeValue"></param>
    /// <param name="attrName"></param>
    public static void RemoveAttrValue(this HtmlControl ctl, string removeValue, string attrName = "class")
    {
        var classAttr = ctl.Attributes[attrName];
        if (string.IsNullOrEmpty(classAttr)) return;

        classAttr = classAttr.Replace(removeValue, "");
        ctl.Attributes[attrName] = classAttr;
    }
}