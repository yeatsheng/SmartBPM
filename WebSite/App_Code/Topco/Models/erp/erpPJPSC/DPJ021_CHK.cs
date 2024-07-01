using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// DPJ021_CHK 的摘要描述
/// </summary>
public class DPJ021_CHK
{
    public string COCODE { get; set; }
    public string DOC_TYPE { get; set; }
    public string DOC_NO { get; set; }
    public string DOC_DATE { get; set; }
    public string DOC_DEPTNO { get; set; }
    public string CHECK_RESULT { get; set; }
    public string PU_TYPE { get; set; }
    public string SUNO { get; set; }
    public string PROJNO { get; set; }
    public string PROJ_DSC { get; set; }
    public string CURR { get; set; }
    public double? EXRATE { get; set; }
    public string CUST_PONO { get; set; }
    public string PD_DATE { get; set; }
    public string CHECK_DATE { get; set; }
    public string CHECK_DATE1 { get; set; }
    public string DEST { get; set; }
    public double? RETURN_QTY { get; set; }
    public double? RETURN_AMT { get; set; }
    public string RESTOCK_DATE { get; set; }
    public string COMMENTS { get; set; }
    public string MEMO { get; set; }
    public string PROJ_MANAGER { get; set; }
    public string SIGN_LEADER { get; set; }
    public string SIGN_EMPNO { get; set; }
    public string STATUS { get; set; }
    public string TCLOSE { get; set; }
    public string ADD_EMPNO { get; set; }
    public string XUSER { get; set; }
    public string XDATE { get; set; }
    public string XTIME { get; set; }
    public string SDOC_TYPE { get; set; }
    public string SDOC_NO { get; set; }
    public string COSIGN { get; set; }
    public string COSIGN_SORT { get; set; }
    public string DOC_DEPT { get; set; }
    public string SU_ABBV_C { get; set; }
    public string SDOC_TYPE_NO
    {
        get
        {
            return string.Format("{0}-{1}", SDOC_TYPE, SDOC_NO);
        }
    }
}