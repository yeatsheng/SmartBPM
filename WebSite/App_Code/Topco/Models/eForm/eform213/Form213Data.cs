using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// Form213Data 的摘要描述
/// </summary>
public class Form213Data
{
    public int TaskID { get; set; }
    public string CoCode { get; set; }
    public string FormInstID { get; set; }
    public string TargetDB { get; set; }
    public string DBUserID { get; set; }
    public string Comment { get; set; }
    public string NewPWD { get; set; }
    public System.DateTime? ChangPWDDate { get; set; }
    public string ChangePWDUser { get; set; }
    public System.DateTime? ValidityDateS { get; set; }
    public System.DateTime? ValidityDateE { get; set; }
    public bool? IsApproved { get; set; }
    public string Host { get; set; }
    public string ServiceName { get; set; }
}