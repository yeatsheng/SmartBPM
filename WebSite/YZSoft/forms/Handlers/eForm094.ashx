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
        var result = new FRM094DestinationUser();
        var bpStation = GetBPstation();

        switch (bpStation)
        {
            //case "D":
            //case "A":
            //    result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
            //    result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
            //    result.DestinationUserC = _frmSrv.GetAllUsersInStationC(formData);
            //    break;
            //case "E":
            //case "C":
            //    result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
            //    result.DestinationUserC = _frmSrv.GetAllUsersInStationC(formData);
            //    break;
            //case "B":
            //case "Finish":
            //    break;
            default:
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.DestinationUserC = _frmSrv.GetAllUsersInStationC(formData);
                break;
        }

        result.MailTo = _frmSrv.GetMailToAddrs(formData);

        if (bpStation == "B")//B
        {
            var toCNTAnnounce = new List<string> { "01", "03" };
            var cntid = -1;

            if (toCNTAnnounce.Any(x => x == formData.FRM094.AnnounceRangeValue))
                _frmSrv.SaveToCNTAnnounce(formData, LoginUser, out cntid);
        }

        return result;
    }
}
