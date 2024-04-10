<%@ WebHandler Language="C#" Class="eForm005" %>

using System;
using System.Web;
using System.Text;
using System.IO;
using System.Web.UI;
using System.Web.SessionState;
using System.Collections.Generic;
using System.Linq;
using Topco.DAL.Services.DB;
using Topco.Utility.Services;

public class eForm005 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly FRM005Service _frmSrv;
    private readonly IMsgService _msgSrv;
    private readonly ILogService _logSrv;

    public eForm005()
    {
        _dbSrv = new DbService();
        _frmSrv = new FRM005Service(_dbSrv);
        _msgSrv = new MsgService();
        _logSrv = new LogService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form005Data>();
        var result = new FRM005DestinationUser();
        var bpStation = GetBPstation();
        switch (bpStation)
        {
            case "":
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData, LoginUser);
                result.DestinationUserF = _frmSrv.GetAllUsersInStationF(formData);
                result.DestinationUserP = _frmSrv.GetAllUsersInStationP(formData, formData.APP_EFORM_COMMON.ApplyEmpNo, result.DestinationUserA);
                result.MailReceiver = _frmSrv.GetMailReceiver(formData.APP_EFORM_COMMON.Cocode);
                break;
            case "B":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData, LoginUser);
                result.DestinationUserF = _frmSrv.GetAllUsersInStationF(formData);
                result.DestinationUserP = _frmSrv.GetAllUsersInStationP(formData, formData.APP_EFORM_COMMON.ApplyEmpNo, result.DestinationUserA);
                break;
            case "D":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData, LoginUser);
                result.DestinationUserF = _frmSrv.GetAllUsersInStationF(formData);
                result.DestinationUserP = _frmSrv.GetAllUsersInStationP(formData, formData.APP_EFORM_COMMON.ApplyEmpNo, result.DestinationUserA);
                break;
            case "P":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData, LoginUser);
                result.DestinationUserF = _frmSrv.GetAllUsersInStationF(formData);
                break;
            case "A":
                result.DestinationUserF = _frmSrv.GetAllUsersInStationF(formData);
                result.MailReceiver = _frmSrv.GetMailReceiver(formData.APP_EFORM_COMMON.Cocode);
                break;
            case "F":
                break;
            case "Finish":
                break;
        }

        return result;
    }
}
