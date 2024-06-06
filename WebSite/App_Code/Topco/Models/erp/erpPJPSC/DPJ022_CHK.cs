using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// DPJ021_CHK 的摘要描述
/// </summary>
public class DPJ022_CHK
{
    public string COCODE { get; set; }
    public string DOC_TYPE { get; set; }
    public string DOC_NO { get; set; }
    public string DOC_SEQ { get; set; }
    public string ITEM_DESC { get; set; }
    public string ITEM_MEMO { get; set; }
    public string EXUNIT { get; set; }
    public decimal? QTY { get; set; }
    public string BATCH_NO { get; set; }
    public decimal? BATCH_QTY1 { get; set; }
    public decimal? BATCH_QTY2 { get; set; }
    public decimal? BATCH_QTY3 { get; set; }
    public decimal? BATCH_QTY4 { get; set; }
    public decimal? BATCH_QTY5 { get; set; }
    public decimal? CHECK_QTY { get; set; }
    public string CHECK_SPEC { get; set; }
    public string CHECK_SPEC_DESC
    {
        get
        {
            switch (CHECK_SPEC)
            {
                case "Y":
                    return "OK";
                case "N":
                    return "NG";
                default:
                    return string.Empty;
            }
        }
    }
    public string CHECK_FLAW { get; set; }
    public string CHECK_FLAW_DESC
    {
        get
        {
            switch (CHECK_FLAW)
            {
                case "Y":
                    return "OK";
                case "N":
                    return "NG";
                default:
                    return string.Empty;
            }
        }
    }
    public string STATUS { get; set; }
    public string DCLOSE { get; set; }
    public string XUSER { get; set; }
    public string XDATE { get; set; }
    public string XTIME { get; set; }
    public decimal BATCH_QTY_COUNT
    {
        get
        {
            decimal result = 0;

            if (BATCH_QTY1.HasValue) result += BATCH_QTY1.Value;
            if (BATCH_QTY2.HasValue) result += BATCH_QTY2.Value;
            if (BATCH_QTY3.HasValue) result += BATCH_QTY3.Value;
            if (BATCH_QTY4.HasValue) result += BATCH_QTY4.Value;
            if (BATCH_QTY5.HasValue) result += BATCH_QTY5.Value;

            return result;
        }
    }
    public string HTML_ITEM_MEMO
    {
        get
        {
            return HttpUtility.HtmlEncode(ITEM_MEMO).Replace("\n", "<br>");
        }
    }
}