using System.Web.UI;

/// <summary>
/// ControlExt 的摘要描述
/// </summary>
public static class ControlExt
{
    public static string GetBPMBindingString(this Control ctl, string sourceName, string tableName)
    {
        return GetBPMBindingString(ctl, sourceName, tableName, ctl.ID.Substring(3));
    }

    public static string GetBPMBindingString(this Control ctl, string sourceName, string tableName, string colName)
    {
        return string.Format("{0}:{1}.{2}", sourceName, tableName, colName);
    }
}