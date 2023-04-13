<%@ WebHandler Language="C#" Class="eForm205" %>

using System;
using System.Web;
using Topco.DAL.Services.DB;
using System.Collections.Generic;
using Newtonsoft.Json;
using Topco.DAL.Services.Encrypt;
using System.Linq;
using System.Text;
using Topco.DAL;
using System.Text;
using System.IO;
using System.Web.UI;
using System.Web.SessionState;
using System.Collections.Generic;
using System.Linq;
using Topco.DAL.Services.DB;
using Topco.Utility.Services;

public class eForm205 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly IEncryptService _encryptSrv;
    private readonly IConfigService _configSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private readonly ILogService _logSrv;
    private readonly FRM205Service _frmSrv;

    public eForm205()
    {
        _dbSrv = new DbService();
        _encryptSrv = new EncryptService();
        _configSrv = new ConfigService();
        _bpmClientSrv = new BPMClientService();
        _logSrv = new LogService();
        _frmSrv = new FRM205Service(_dbSrv);
    }

    public void DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form207Data>();
    }    
    }

    public void SetAssistListCache(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var cacheName = yzReq.GetString("cacheName", "");

        //TODO 依照傳遞過來的參數抓出對應的資料
        var dt = new System.Data.DataTable();
        dt.Columns.Add("deptname", typeof(string));
        dt.Columns.Add("empno", typeof(int));
        dt.Columns.Add("empnamec", typeof(string));
        dt.Rows.Add("Sales", 1, "John");
        dt.Rows.Add("Marketing", 2, "Jane");

        HttpContext.Current.Session[cacheName] = dt;
    }
}
