<%@ WebHandler Language="C#" Class="eForm216" %>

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

public class eForm216 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly IEncryptService _encryptSrv;
    private readonly IConfigService _configSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private readonly ILogService _logSrv;
    private readonly FRM216Service _frmSrv;

    public eForm216()
    {
        _dbSrv = new DbService();
        _encryptSrv = new EncryptService();
        _configSrv = new ConfigService();
        _bpmClientSrv = new BPMClientService();
        _logSrv = new LogService();
        _frmSrv = new FRM216Service(_dbSrv);
    }
    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form216Data>();
        var result = new FRM216DestinationUser();
        var bpStation = GetBPstation();
        result.BpStation = bpStation;

        return new RespData
        {
            success = true,
            DestinationUserA = _frmSrv.GetAllUsersInStationA(formData),
            cosignusers = _frmSrv.GetAllUsersInStationB(formData),
        };
    }

    public object GetSDate(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var FORMINSTID = yzReq.GetString("FORMINSTID");
        var cocode = yzReq.GetString("COCODE");


        return new BookingInfo
        {
            success = true,
            SbookingDate = _frmSrv.GetSDate(cocode,FORMINSTID),
            EbookingDate = _frmSrv.GetEDate(cocode,FORMINSTID),
            AreaId = _frmSrv.GetEArea(cocode,FORMINSTID)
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
        public string AreaId { get; set; }
    }
}
