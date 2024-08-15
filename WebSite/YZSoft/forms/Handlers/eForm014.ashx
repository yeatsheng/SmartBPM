<%@ WebHandler Language="C#" Class="eForm014" %>

using System;
using System.Data;
using System.Web;
using System.Web.UI;
using Topco.DAL.Services.DB;
using System.Collections.Generic;
using Newtonsoft.Json;
using Topco.DAL.Services.Encrypt;
using System.Linq;
using System.Text;
using System.IO;
using Topco.DAL;
using Topco.Utility.Services;
using Topco.WebUserControls.AutoComplete;


public class eForm014 : YZServiceHandler
{

    private readonly IDbService _dbSrv;
    private readonly IEncryptService _encryptSrv;
    private readonly IConfigService _configSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private readonly ILogService _logSrv;
    private readonly IMsgService _msgSrv;
    private readonly FRM014Service _frmSrv;
    private readonly ProcessService _processSrv;

    public eForm014()
    {
        _dbSrv = new DbService();
        _encryptSrv = new EncryptService();
        _configSrv = new ConfigService();
        _bpmClientSrv = new BPMClientService();
        _logSrv = new LogService();
        _msgSrv = new MsgService();
        _frmSrv = new FRM014Service(_dbSrv);
        _processSrv = new ProcessService();
    }

    public object ddlJobTypeChange(HttpContext context)//職務類別傳值給內部職稱sql
    {
        var yzReq = new YZRequest(context);
        var cacheName = yzReq.GetString("cacheName", "");
        var val = yzReq.GetString("newcocode");
            var cocode = "A";

        return _frmSrv.GetUseJobTypeToDutytype(cocode,val);
    }

    //使用049
    //public object DoTransaction(HttpContext context)
    //{




    //}








}

