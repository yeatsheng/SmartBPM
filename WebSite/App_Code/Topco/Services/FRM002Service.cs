using iTextSharp.text;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using Topco.DAL;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;

/// <summary>
/// FRM002Service 的摘要描述
/// </summary>
public class FRM002Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    private const string FORM_ID = "002";
    private readonly ProjectService _projSrv;
    public FRM002Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
        _logSrv = new LogService();
        _projSrv = new ProjectService();
    }

    // 共用方法，移除重複的工號
    private string RemoveDuplicateUsers(string users, string usersToExclude)
    {
        if (string.IsNullOrEmpty(users)) return users;

        var userList = new HashSet<string>(users.Split(';').Where(u => !string.IsNullOrEmpty(u)));
        var excludeList = new HashSet<string>(usersToExclude.Split(';').Where(u => !string.IsNullOrEmpty(u)));

        // 移除重複的工號
        userList.ExceptWith(excludeList);

        return string.Join(";", userList);
    }




}