<%@ WebHandler Language="C#" Class="eForm165" %>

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

public class eForm165 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly IEncryptService _encryptSrv;
    private readonly IConfigService _configSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private readonly ILogService _logSrv;
    private readonly FRM165Service _frmSrv;

    public eForm165()
    {
        _dbSrv = new DbService();
        _encryptSrv = new EncryptService();
        _configSrv = new ConfigService();
        _bpmClientSrv = new BPMClientService();
        _logSrv = new LogService();
        _frmSrv = new FRM165Service(_dbSrv);
    }
    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form165Data>();
        var result = new FRM165DestinationUser();

        var bpStation = GetBPstation();
        result.BpStation = bpStation;
        switch (bpStation)
        {
            case "":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.DestinationUserH = _frmSrv.GetAllUsersInStationH(formData);
                break;
            case "C":
                result.DestinationUserH = _frmSrv.GetAllUsersInStationH(formData);
                break;
            case "FINISH":
                result.IPR_ID=formData.FRM165.IPR_ID= DateTime.Now.ToString("yyyy") + _frmSrv.GetPatentNumber(formData.APP_EFORM_COMMON.Cocode).ToString().PadLeft(4, '0');
                result.DestinationFinish = _frmSrv.SetDataStationFinish(formData);
                break;
            default:
                break;
        }
        return result;
    }
    public object DoTransactionTemp(HttpContext context)
     {
     var yzReq = new YZRequest(context);
     var formData = yzReq.GetFromPostData<Form165Data>();
     var result = new FRM165DestinationUser();
    result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
    result.DestinationUserH = _frmSrv.GetAllUsersInStationH(formData);
     return result;
    }

}
