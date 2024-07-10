using System;
using System.Globalization;
using System.Linq;
using System.Text;

//TODO:邏輯處理改成呼叫Topco.Utility.Extends裡的函式
public static class StringExt
{
    public static string FormatDateDisplay(this string dateStr)
    {
        if (dateStr.Length != 8) return dateStr;

        return dateStr.Substring(0, 4) + "/" + dateStr.Substring(4, 2) + "/" + dateStr.Substring(6, 2);
    }

    /// <summary>
    /// 字串轉日期
    /// String Type To DateTime Type
    /// </summary>
    /// <param name="s">S的日期部分格式必須為yyyyMMdd,yyyy/MM/dd,yyyy-MM-dd 之一
    /// s若帶有時間,則時間部分格式必須為hh:mm或hh:mm:ss之一</param>
    /// <returns>DateTime</returns>
    public static DateTime ToDatetime(this string s)
    {
        DateTime dt;
        var format = "yyyyMMdd";
        var nfo = new CultureInfo("en-US");
        if (s.Contains("/"))
            format = "yyyy/MM/dd";
        else if (s.Contains("-")) // 20080611 by Aly 增加"yyyy-MM-dd"格式轉換
            format = "yyyy-MM-dd";

        if (s.Contains(":")) //add by zsz 2008-09-27 增加带时间的格式
        {
            //add by Lopage 20081110 增加處理範圍
            int firstIndex = s.IndexOf(":");
            int secondIndex = s.IndexOf(":", firstIndex + 1);
            if (secondIndex > firstIndex)
            {
                format = string.Concat(format, " HH:mm:ss");
            }
            else
            {
                format += " HH:mm";
            }
        }

        //Replace "Try-Catch" codes Witch "TryParseExact" to avoid unnecessary Excepction
        if (DateTime.TryParseExact(s, format, DateTimeFormatInfo.InvariantInfo, DateTimeStyles.AllowWhiteSpaces, out dt))//Modified by Lopage 20081109  
            return dt;
        else
            return DateTime.ParseExact("00010101", "yyyyMMdd", nfo);

    }

    /// <summary>
    /// String Type To Decimal Type
    /// </summary>
    /// <returns></returns>
    public static decimal ToDecimal(this string s)
    {
        var convertResult = 0m;

        decimal.TryParse(s, out convertResult);

        return convertResult;

    }

    /// <summary>
    /// String Type To Float Type
    /// </summary>
    /// <returns></returns>
    public static float ToFloat(this string s)
    {
        var convertResult = 0f;

        float.TryParse(s, out convertResult);

        return convertResult;

    }

    /// <summary>
    /// string to int
    /// </summary>
    /// <returns></returns>
    public static int ToInt(this string s)
    {
        var result = 0;
        int.TryParse(s, out result);
        return result;
    }

    /// <summary>
    /// 計算對指定字符數組中的所有字符進行(Big5)編碼所產生的字節數
    /// Big5編碼: 字符 => 1碼, 漢字 => 2碼
    /// UTF8編碼: 字符,漢字 => 都為2碼
    /// 所以採用Big5編碼來統計字節數(與存入DB時的字節數一致)
    /// </summary>
    /// <param name="str"></param>
    /// <returns></returns>
    public static int GetByteCount(this string str)
    {
        var utf8 = Encoding.UTF8;
        return utf8.GetByteCount(str);
    }

    /// <summary>
    /// 取得之間文字
    /// </summary>
    /// <param name="value"></param>
    /// <param name="str_c"></param>
    /// <param name="end_c"></param>
    /// <returns></returns>
    public static string Between(this string value, char str_c, char end_c)
    {
        var str_index = value.IndexOf(str_c);

        if (str_index < 0) return value;

        var temp_value = value.Substring(str_index + 1);
        var end_index = temp_value.IndexOf(end_c);

        if (end_index < 0) return temp_value;

        temp_value = temp_value.Substring(0, end_index);

        return temp_value;
    }
    /// <summary>
    /// 移除多餘簽核人
    /// </summary>
    /// <param name="value">原簽核人字串(分號隔開)</param>
    /// <param name="removeValues">需要移除的簽核人字串(分號隔開)</param>
    /// <returns></returns>
    public static string RemoveRepeatSigner(this string value, params string[] removeValues)
    {
        if (string.IsNullOrEmpty(value)) return string.Empty;
        if(removeValues == null || removeValues.Length == 0) return string.Empty;

        var orignUsers = value.Split(';').ToList().AsEnumerable();

        foreach (var item in removeValues)
        {
            var itemList = item.Split(';').ToList();
            orignUsers = orignUsers.Except(itemList);
        }

        if(!orignUsers.Any()) return string.Empty;

        return string.Join(";", orignUsers);
    }
}