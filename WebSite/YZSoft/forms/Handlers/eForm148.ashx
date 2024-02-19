<%@ WebHandler Language="C#" Class="eForm148" %>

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
using System.Data;


public class eForm148 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly IEncryptService _encryptSrv;
    private readonly IConfigService _configSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private readonly ILogService _logSrv;
    private readonly FRM148Service _frmSrv;

    public eForm148()
    {
        _dbSrv = new DbService();
        _encryptSrv = new EncryptService();
        _configSrv = new ConfigService();
        _bpmClientSrv = new BPMClientService();
        _logSrv = new LogService();
        _frmSrv = new FRM148Service(_dbSrv);
    }
    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form148Data>();
        var result = new FRM148DestinationUser();
        var bpStation = GetBPstation();
        switch (bpStation)
        {
            case "":
                //result.DestinationUserP = _frmSrv.GetAllUsersInStationP(formData, LoginUser);
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData, LoginUser);
                result.DestinationUserP = _frmSrv.GetAllUsersInStationP(formData, formData.APP_EFORM_COMMON.ApplyEmpNo, result.DestinationUserD);
                break;
            case "A":
                //result.DestinationUserP = _frmSrv.GetAllUsersInStationP(formData, LoginUser);
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData, LoginUser);
                result.DestinationUserP = _frmSrv.GetAllUsersInStationP(formData, formData.APP_EFORM_COMMON.ApplyEmpNo, result.DestinationUserD);
                break;
            case "P":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData, LoginUser);
                break;
            //case "D":
            //    result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData, LoginUser);
            //    break;
            case "F":
                break;
            case "Finish":
                break;
        }

        return result;
    }


}
