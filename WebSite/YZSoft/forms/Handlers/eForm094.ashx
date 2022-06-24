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
    private readonly ProcessService _procSrv;

    public eForm094()
    {
        _dbSrv = new DbService();
        _encryptSrv = new EncryptService();
        _configSrv = new ConfigService();
        _bpmClientSrv = new BPMClientService();
        _logSrv = new LogService();
        _procSrv = new ProcessService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<FormData>();

        if (string.IsNullOrEmpty(formData.APP_EFORM_COMMON.BPstation))
        {
            //流程判斷過程過程審略...

            return new APP_EFORM_COMMON
            {
                BPstation = "A",
                DestinationUser = "04077"
            };
        }

        return null;
    }
}

class FormData : BaseFormData
{
    public FRM094 FRM094 { get; set; }
}