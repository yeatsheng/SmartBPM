<%@ WebHandler Language="C#" Class="eForm065" %>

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

public class eForm065 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly IEncryptService _encryptSrv;
    private readonly IConfigService _configSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private readonly ILogService _logSrv;
    private readonly FRM065Service _frmSrv;
    private readonly IMsgService _msgSrv;
    private readonly ProcessService _processSrv;

    public eForm065()
    {
        _dbSrv = new DbService();
        _encryptSrv = new EncryptService();
        _configSrv = new ConfigService();
        _bpmClientSrv = new BPMClientService();
        _logSrv = new LogService();
        _frmSrv = new FRM065Service(_dbSrv);
        _msgSrv = new MsgService();
        _processSrv = new ProcessService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form065Data>();
        var result = new FRM065DestinationUser();
        var bpStation = GetBPstation();
        result.BpStation = bpStation;

        result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
        result.DestinationUserC = _frmSrv.GetAllUsersInStationC(formData);

        return result;
    }
}
