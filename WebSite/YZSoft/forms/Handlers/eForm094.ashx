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

    //public object DoTransaction(HttpContext context)
    //{
    //    var yzReq = new YZRequest(context);
    //    var formData = yzReq.GetFromPostData<Form094Data>();
    //    var result = new FRM094DestinationUser();
    //    var bpStation = GetBPstation();
    //    //var val11 = formData.FRM094.AnnounceRangeValue;//是null
    //    //var val22 = formData.FRM094.AnnounceRange;
    //    switch (bpStation)
    //    {
    //        case "":
    //            result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
    //            result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
    //            result.DestinationUserC = _frmSrv.GetAllUsersInStationC(formData);
    //            break;

    //        case "Finish":
    //            break;
    //        default:
    //            result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
    //            result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
    //            result.DestinationUserC = _frmSrv.GetAllUsersInStationC(formData);
    //            break;
    //    }

    //    result.MailTo = _frmSrv.GetMailToAddrs(formData);
    //    //var toCNTAnnounce = new List<string> { "01", "03" };
    //    //var toNewCheck = new List<string> { "EIP 公告", "兩者皆是" };
    //    //var cntid = -1;

    //    //if (toCNTAnnounce.Any(x => x == formData.FRM094.AnnounceRangeValue))//AnnounceRangeValue是unll
    //    //    _frmSrv.SaveToCNTAnnounce(formData, LoginUser, out cntid);

    //    //if (toNewCheck.Any(x => x == formData.FRM094.AnnounceRange))
    //    //    _frmSrv.SaveToCNTAnnounce(formData, LoginUser, out cntid);

    //    if (bpStation == "B")
    //    {
    //        var toCNTAnnounce = new List<string> { "01", "03" };
    //        var toNewCheck = new List<string> { "EIP 公告", "兩者皆是" };
    //        var cntid = -1;

    //        if (toCNTAnnounce.Any(x => x == formData.FRM094.AnnounceRangeValue))//AnnounceRangeValue是unll
    //            _frmSrv.SaveToCNTAnnounce(formData, LoginUser, out cntid);

    //    }

    //    return result;
    //}


    //原始
    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form094Data>();
        var result = new FRM094DestinationUser();
        var bpStation = GetBPstation();

        switch (bpStation)
        {
            case "D":
            case "A":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.DestinationUserC = _frmSrv.GetAllUsersInStationC(formData);
                break;
            case "E":
            case "C":
                result.DestinationUserC = _frmSrv.GetAllUsersInStationC(formData);
                break;
            //case "B":
            //case "Finish":
            //    break;
            default:
                    //新增DEFAULT寫入，前面程式寫法在關卡簽核完會清空欄位
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.DestinationUserC = _frmSrv.GetAllUsersInStationC(formData);
                break;
        }

        result.MailTo = _frmSrv.GetMailToAddrs(formData);

        if (bpStation == "B")
        {
            var toCNTAnnounce = new List<string> { "01", "03" };
            var cntid = -1;

            if (toCNTAnnounce.Any(x => x == formData.FRM094.AnnounceRangeValue))
                _frmSrv.SaveToCNTAnnounce(formData, LoginUser, out cntid);
        }

        return result;
    }
}
