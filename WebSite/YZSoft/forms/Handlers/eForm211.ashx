<%@ WebHandler Language="C#" Class="eForm211" %>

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

public class eForm211 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly IEncryptService _encryptSrv;
    private readonly IConfigService _configSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private readonly ILogService _logSrv;
    private readonly FRM211Service _frmSrv;

    public eForm211()
    {
        _dbSrv = new DbService();
        _encryptSrv = new EncryptService();
        _configSrv = new ConfigService();
        _bpmClientSrv = new BPMClientService();
        _logSrv = new LogService();
        _frmSrv = new FRM211Service(_dbSrv);
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form211Data>();
        var result = new FRM211DestinationUser();
        var bpStation = GetBPstation();
        //發個mail
        if (bpStation == "B")
        {
            if (_frmSrv.InsertIntoMailTodo(formData))
            {
                _logSrv.Log(LogLevel.Information, string.Format("FRM211 filed, formId= {0}",
                    formData.APP_EFORM_COMMON.FormInstID));
            }
            else
            {
                _logSrv.Log(LogLevel.Information, string.Format("FRM211 file failed, formId= {0}",
                    formData.APP_EFORM_COMMON.FormInstID));
            }
        }
        result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);

        return result;
    }
}
