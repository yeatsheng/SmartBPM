<%@ WebHandler Language="C#" Class="eForm061" %>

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

public class eForm061 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly IEncryptService _encryptSrv;
    private readonly IConfigService _configSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private readonly ILogService _logSrv;
    private readonly FRM061Service _frmSrv;

    public eForm061()
    {
        _dbSrv = new DbService();
        _encryptSrv = new EncryptService();
        _configSrv = new ConfigService();
        _bpmClientSrv = new BPMClientService();
        _logSrv = new LogService();
        _frmSrv = new FRM061Service(_dbSrv);
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form061Data>();
        var result = new FRM061DestinationUser();
        var bpStation = GetBPstation();
        result.BpStation = bpStation;

        if (bpStation == "FINISH")
        {
            var pass = formData.FRM061.HR_Result == "1" ? "Y" : "N";
            var cert_date = formData.FRM061.HR_ExtendDate.Length > 0 ? formData.FRM061.HR_ExtendDate : "";
            var cocode = formData.FRM061.NewCocode;
            var empno = formData.FRM061.NewEmpNo;
            try
            {
                _frmSrv.UpdateDCD003(pass, cert_date, cocode, empno);
                _logSrv.Log(LogLevel.Information, string.Format("FRM061 filed, formId= {0}, empno= {1}, pass= {2}", formData.FRM061.FormInstID, empno, pass));
            }
            catch (Exception ex)
            {
                _logSrv.Log(LogLevel.Warning, string.Format("FRM061 file failed, formId= {0}, empno= {1}, pass= {2}, ex= {3}", formData.FRM061.FormInstID, empno, pass, ex));
            }
        }

        switch (bpStation)
        {
            case "A":
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
                break;
            default:
                break;
        }

        return result;
    }
}
