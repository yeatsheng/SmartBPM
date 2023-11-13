<%@ WebHandler Language="C#" Class="eForm217" %>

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

public class eForm217 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly IEncryptService _encryptSrv;
    private readonly IConfigService _configSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private readonly ILogService _logSrv;
    private readonly FRM217Service _frmSrv;

    public eForm217()
    {
        _dbSrv = new DbService();
        _encryptSrv = new EncryptService();
        _configSrv = new ConfigService();
        _bpmClientSrv = new BPMClientService();
        _logSrv = new LogService();
        _frmSrv = new FRM217Service(_dbSrv);

    }
    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form217Data>();
        var result = new FRM217DestinationUser();
        var bpStation = GetBPstation();
        switch (bpStation)
        {
            case "":
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);

                break;
            case "B":
                break;
            case "C":
                break;
            case "D":
                break;

            case "Finish":
                break;
            default:
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                break;
        }

        return result;
    }

}
