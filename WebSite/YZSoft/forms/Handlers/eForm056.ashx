<%@ WebHandler Language="C#" Class="eForm056" %>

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

public class eForm056 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly IEncryptService _encryptSrv;
    private readonly IConfigService _configSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private readonly ILogService _logSrv;
    private readonly FRM056Service _frmSrv;

    public eForm056()
    {
        _dbSrv = new DbService();
        _encryptSrv = new EncryptService();
        _configSrv = new ConfigService();
        _bpmClientSrv = new BPMClientService();
        _logSrv = new LogService();
        _frmSrv = new FRM056Service(_dbSrv);
    }
    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form056Data>();

        return new RespData
        {
            success = true,
            DestinationUserA = _frmSrv.GetAllUsersInStationA(formData),
            //DestinationUserB = _frmSrv.GetAllUsersInStationB(formData),
        };
    }

    public System.Data.DataTable GetDeptList(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cocode = yz.GetString("newcocode");
        return _frmSrv.GetDeptList(cocode);
    }
    class RespData
    {
        public bool success { get; set; }
        public string DestinationUserA { get; set; }
        //public string DestinationUserB { get; set; }
        
    }
    public object GetEndServiceDate(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var cacheName = yzReq.GetString("cacheName", "");
        var ApplyProveEmpNo = yzReq.GetString("ApplyProveEmpNo");

        return new QUITDATEInfo
        {
            success = true,
            EndServiceDate = _frmSrv.GetEndServiceDate(ApplyProveEmpNo),

        };
    }
    class QUITDATEInfo
    {
        public bool success { get; set; }
        public string EndServiceDate { get; set; }

    }

    public void SetAssistListCache(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var cacheName = yzReq.GetString("cacheName", "");
        var cocode = yzReq.GetString("newcocode");
        var dt = _frmSrv.GetEmpnoList(cocode);
        HttpContext.Current.Session[cacheName] = dt;
    }
    public void SetStartServiceDateCache(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var cacheName = yzReq.GetString("cacheName", "");
        var cocode = yzReq.GetString("newcocode");
        var dt = _frmSrv.GetStartServiceEmpnoList(cocode);
        HttpContext.Current.Session[cacheName] = dt;
    }

    public object GetALLHR(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var cacheName = yzReq.GetString("cacheName", "");
        var ApplyProveEmpNo = yzReq.GetString("ApplyProveEmpNo");

        return new ALLHRInfo
        {
            success = true,
            DestinationUserB = _frmSrv.GetALLHR(ApplyProveEmpNo),

        };
    }
    class ALLHRInfo
    {
        public bool success { get; set; }
        public string DestinationUserB { get; set; }

    }

}
