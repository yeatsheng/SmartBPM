using System;
using System.Globalization;
using System.Windows.Forms;
using Topco.Utility.Extends;

//TODO:邏輯處理改成呼叫Topco.Utility.Extends裡的函式
public static class DateTimeExt
{
    /// <summary>
    /// 日期轉字串 ("yyyy/MM/dd") 2008/08/08
    /// </summary>
    /// <param name="t"></param>
    /// <returns>返回固定格式的日期字符串yyyy/MM/dd 如2008/08/08</returns>
    /// Modified by Lopage 20081109
    public static string FormatString(this DateTime t)
    {
        return t.ToString("yyyy/MM/dd", DateTimeFormatInfo.InvariantInfo);
    }

    /// <summary>
    /// 日期轉字串; add by zsz 08-06-06
    /// </summary>
    /// <param name="t">一个可为null的日期</param>
    /// <returns></returns>
    public static string FormatString(this DateTime? t)
    {
        if (t.HasValue)
            return FormatString(t.Value);

        return string.Empty;
    }
    /// <summary>
    /// 日期轉字串
    /// </summary>
    /// <param name="t"></param>
    /// <returns></returns>
    public static string FormatString(this string t)
    {
        try
        {
            return t.ToDatetime().FormatString();
        }
        catch (Exception)
        {
            return string.Empty;
        }
    }

    /// <summary>
    /// 將UTC時間轉換成台北時區+8時間
    /// </summary>
    /// <param name="t">UTC Datetime</param>
    /// <returns></returns>
    public static DateTime ToTW(this DateTime t)
    {
        var result = t.ToOtherZone("Taipei Standard Time");

        if (result.HasValue)
        {
            return result.Value;
        }

        return t.AddHours(8);
    }

    /// <summary>
    /// 將UTC時間轉換成某個時區時間
    /// </summary>
    /// <param name="t">UTC Datetime</param>
    /// <param name="zoneID">時區號碼</param>
    /// <returns></returns>
    public static DateTime? ToOtherZone(this DateTime t, string zoneID)
    {
        try
        {
            var zone = TimeZoneInfo.FindSystemTimeZoneById(zoneID);
            return TimeZoneInfo.ConvertTimeFromUtc(t, zone);
        }
        catch (Exception)
        {
            return null;
        }
    }
}

