using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// DecimalExt 的摘要描述
/// </summary>
public static class DecimalExt
{
    public static string FormatDecimal(this decimal value, int digit)
    {
        var formatEnd = string.Empty;

        if (digit > 0)
        {
            formatEnd = ".";
            for (int i = 0; i < digit; i++)
            {
                formatEnd += "0";
            }
        }

        var _formatString = "{0:#,##0" + formatEnd + "}";
        return string.Format(_formatString, value);
    }
}