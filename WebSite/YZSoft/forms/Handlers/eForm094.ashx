<%@ WebHandler Language="C#" Class="eForm094" %>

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

public class eForm094 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly IEncryptService _encryptSrv;
    private readonly IConfigService _configSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private readonly ILogService _logSrv;
    private readonly FRM094Service _frmSrv;

    public eForm094()
    {
        _dbSrv = new DbService();
        _encryptSrv = new EncryptService();
        _configSrv = new ConfigService();
        _bpmClientSrv = new BPMClientService();
        _logSrv = new LogService();
        _frmSrv = new FRM094Service(_dbSrv);
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form094Data>();
        var result = new APP_EFORM_COMMON();
        var bpStation = string.Empty;

        switch (formData.APP_EFORM_COMMON.BPstation)
        {
            case "D":
                result.DestinationUser = _frmSrv.GetNextUserFromStationD(formData, LoginUser, out bpStation);
                result.BPstation = bpStation;
                break;
            case "A":
                result.DestinationUser = _frmSrv.GetNextUserFromStationA(formData, LoginUser, out bpStation);
                result.BPstation = bpStation;
                break;
            case "E":
                result.DestinationUser = _frmSrv.GetNextUserFromStationE(formData, LoginUser, out bpStation);
                result.BPstation = bpStation;
                break;
            case "C":
                result.DestinationUser = _frmSrv.GetNextUserFromStationE(formData, LoginUser, out bpStation);
                result.BPstation = bpStation;
                break;
            case "B":
                result.DestinationUser = _frmSrv.GetNextUserFromStationB(formData, LoginUser, out bpStation);
                result.BPstation = bpStation;
                break;
            case "Finish":
                result.BPstation = string.Empty;
                result.DestinationUser = string.Empty;
                break;
            default:
                result.DestinationUser = _frmSrv.GetNextUserFromApply(formData, LoginUser, out bpStation);
                result.BPstation = bpStation;
                break;
        }

        return result;
    }
}
