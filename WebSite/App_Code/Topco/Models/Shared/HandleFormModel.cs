using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// HandleFormModel 的摘要描述
/// </summary>
public class HandleFormModel
{
    public int? taskid { get; set; }
    public int? stepid { get; set; }
    public string dfaftid { get; set; }
    public string BindTable { get; set; }
    public string BindColumn { get; set; }
}

public class HandlerResultModel
{
    public bool success { get; set; }
    public string msg { get; set; }
}