<%@ WebHandler Language="C#" Class="eForm194" %>

using System;
using System.Web;
using Topco.DAL.Services.DB;
using System.Collections.Generic;
using Newtonsoft.Json;
using Topco.DAL.Services.Encrypt;
using System.Linq;
using System.Text;
using Topco.DAL;
using Topco.Utility.Services;

public class eForm194 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly IEncryptService _encryptSrv;
    private readonly IConfigService _configSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private readonly ILogService _logSrv;
    private readonly IMsgService _msgSrv;
    private readonly FRM194Service _frmSrv;
    private readonly ProcessService _processSrv;

    public eForm194()
    {
        _dbSrv = new DbService();
        _encryptSrv = new EncryptService();
        _configSrv = new ConfigService();
        _bpmClientSrv = new BPMClientService();
        _logSrv = new LogService();
        _msgSrv = new MsgService();
        _frmSrv = new FRM194Service(_dbSrv);
        _processSrv = new ProcessService();
    }

    //public object DoTransaction(HttpContext context)//控制流程，另一檔案FRM194DestinationUser裡控制
    //{
    //    var yzReq = new YZRequest(context);
    //    var formData = yzReq.GetFromPostData<Form194Data>(); //Form194Data強行別的class去接，formData可以接到全部的資料，表、名稱、欄位
    //    var result = new FRM194DestinationUser(); //關卡相關
    //    var bpStation = GetBPstation(); //GetBPstation會告訴你當前再哪關卡
    //    result.BpStation = bpStation;
    //    switch (bpStation)
    //    {
    //        case "D":
    //             result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
    //            break;
    //        case "A":              
    //             result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
    //            break;
    //        case "E":
    //        case "C":
    //            break;
    //        case "B":
    //            result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
    //                break;
    //        case "Finish":
    //            break;
    //        default:             
    //            result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
    //            result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);             
    //            break;
    //    }

    //    return result;
    //}
}
