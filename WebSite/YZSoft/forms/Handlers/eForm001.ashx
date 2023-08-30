<%@ WebHandler Language="C#" Class="eForm001" %>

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

public class eForm001 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly IEncryptService _encryptSrv;
    private readonly IConfigService _configSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private readonly ILogService _logSrv;
    private readonly FRM001Service _frmSrv;

    public eForm001()
    {
        _dbSrv = new DbService();
        _encryptSrv = new EncryptService();
        _configSrv = new ConfigService();
        _bpmClientSrv = new BPMClientService();
        _logSrv = new LogService();
        _frmSrv = new FRM001Service(_dbSrv);
    }
    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form001Data>();
        var result = new FRM001DestinationUser();
        var bpStation = GetBPstation();
        result.BpStation = bpStation;

        return new RespData
        {
            success = true,
            DestinationUserA = _frmSrv.GetAllUsersInStationA(formData),
            cosignusers = _frmSrv.GetAllUsersInStationB(formData),
        };
    }

    //public object DoTransaction(HttpContext context)
    //{
    //    var yzReq = new YZRequest(context);
    //    var formData = yzReq.GetFromPostData<Form001Data>();
    //    var result = new FRM001DestinationUser();
    //    var bpStation = GetBPstation();
    //    result.BpStation = bpStation;

    //    RespData response;

    //    if (string.IsNullOrEmpty(bpStation))
    //    {
    //        response = new RespData
    //        {
    //            success = false,
    //            //errorMessage = "bpStation is empty or null. Cannot execute cosignusers.",
    //            DestinationUserA = _frmSrv.GetAllUsersInStationA(formData),
    //            cosignusers = _frmSrv.GetAllUsersInStationB(formData),
    //        };
    //    }
    //    else
    //    {
    //        response = new RespData
    //        {
    //            success = true,
    //            DestinationUserA = _frmSrv.GetAllUsersInStationA(formData),

    //        };
    //    }

    //    return response;
    //}

    public object GetSDate(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        //var cacheName = yzReq.GetString("cacheName", "");
        var FORMINSTID = yzReq.GetString("FORMINSTID");
        var cocode = yzReq.GetString("COCODE");


        return new BookingInfo
        {
            success = true,
            SbookingDate = _frmSrv.GetSDate(cocode,FORMINSTID),
            EbookingDate = _frmSrv.GetEDate(cocode,FORMINSTID),
            Area = _frmSrv.GetEArea(cocode,FORMINSTID)
        };
    }
    class RespData
    {
        public bool success { get; set; }
        public string DestinationUserA { get; set; }
        public string cosignusers { get; set; }

    }

    class BookingInfo
    {
        public bool success { get; set; }
        public string SbookingDate { get; set; }
        public string EbookingDate { get; set; }
        public string Area { get; set; }
    }
}
