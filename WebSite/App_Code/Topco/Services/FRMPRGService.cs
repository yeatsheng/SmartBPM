using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using Topco.Utility.Services;

/// <summary>
/// FRMPRGService 的摘要描述
/// </summary>
public class FRMPRGService
{
    private readonly ILogService _logSrv;
    public FRMPRGService()
    {
        _logSrv = new LogService();
    }


}