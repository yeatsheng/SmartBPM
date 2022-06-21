using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;

/// <summary>
/// ControlExt 的摘要描述
/// </summary>
public static class ControlExt
{
    private const string JQBIND = "data-bind";

    #region BPM資料綁定
    /// <summary>
    /// 取得資料綁定字串
    /// </summary>
    /// <param name="ctl"></param>
    /// <param name="tableName">資料表名稱</param>
    /// <returns></returns>
    public static string GetBPMBindingString(this Control ctl, string tableName)
    {
        return GetBPMBindingString(ctl, "BPMFORMDBConnString", tableName);
    }
    /// <summary>
    /// 取得資料綁定字串
    /// </summary>
    /// <param name="ctl"></param>
    /// <param name="sourceName">資料庫名稱</param>
    /// <param name="tableName">資料表名稱</param>
    /// <returns></returns>
    public static string GetBPMBindingString(this Control ctl, string sourceName, string tableName)
    {
        return GetBPMBindingString(ctl, sourceName, tableName, ctl.ID.Substring(3));
    }
    /// <summary>
    /// 取得資料綁定字串
    /// </summary>
    /// <param name="ctl"></param>
    /// <param name="sourceName">資料庫名稱</param>
    /// <param name="tableName">資料表名稱</param>
    /// <param name="colName">資料表欄位名稱</param>
    /// <returns></returns>
    public static string GetBPMBindingString(this Control ctl, string sourceName, string tableName, string colName)
    {
        return new UnclassifiedService().GetBindString(sourceName, tableName, colName);
    }
    #endregion

    #region 擴充資料綁定
    /// <summary>
    /// 設定控件擴充資料綁定
    /// </summary>
    /// <param name="ctl"></param>
    /// <param name="tableName">資料表名稱</param>
    public static void SetAttrBind(this HtmlControl ctl, string tableName)
    {
        ctl.Attributes.Add(JQBIND, ctl.GetBPMBindingString(tableName));
    }
    /// <summary>
    /// 設定控件擴充資料綁定
    /// </summary>
    /// <param name="ctl"></param>
    /// <param name="sourceName">資料庫名稱</param>
    /// <param name="tableName">資料表名稱</param>
    public static void SetAttrBind(this HtmlControl ctl, string sourceName, string tableName)
    {
        ctl.Attributes.Add(JQBIND, ctl.GetBPMBindingString(sourceName, tableName));
    }
    /// <summary>
    /// 設定控件擴充資料綁定
    /// </summary>
    /// <param name="ctl"></param>
    /// <param name="sourceName">資料庫名稱</param>
    /// <param name="tableName">資料表名稱</param>
    /// <param name="colName">資料表欄位名稱</param>
    public static void SetAttrBind(this HtmlControl ctl, string sourceName, string tableName, string colName)
    {
        ctl.Attributes.Add(JQBIND, ctl.GetBPMBindingString(sourceName, tableName, colName));
    }
    /// <summary>
    /// 設定控件擴充資料綁定
    /// </summary>
    /// <param name="ctl"></param>
    /// <param name="tableName">資料表名稱</param>
    public static void SetAttrBind(this WebControl ctl, string tableName)
    {
        ctl.Attributes.Add(JQBIND, ctl.GetBPMBindingString(tableName));
    }
    /// <summary>
    /// 設定控件擴充資料綁定
    /// </summary>
    /// <param name="ctl"></param>
    /// <param name="sourceName">資料庫名稱</param>
    /// <param name="tableName">資料表名稱</param>
    public static void SetAttrBind(this WebControl ctl, string sourceName, string tableName)
    {
        ctl.Attributes.Add(JQBIND, ctl.GetBPMBindingString(sourceName, tableName));
    }
    /// <summary>
    /// 設定控件擴充資料綁定
    /// </summary>
    /// <param name="ctl"></param>
    /// <param name="sourceName">資料庫名稱</param>
    /// <param name="tableName">資料表名稱</param>
    /// <param name="colName">資料表欄位名稱</param>
    public static void SetAttrBind(this WebControl ctl, string sourceName, string tableName, string colName)
    {
        ctl.Attributes.Add(JQBIND, ctl.GetBPMBindingString(sourceName, tableName, colName));
    }
    #endregion
}