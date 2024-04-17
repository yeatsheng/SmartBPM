<%@ WebHandler Language="C#" Class="eForm079" %>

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

public class eForm079 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly FRM079Service _frmSrv;
    private readonly IMsgService _msgSrv;
    private readonly ILogService _logSrv;

    public eForm079()
    {
        _dbSrv = new DbService();
        _frmSrv = new FRM079Service(_dbSrv);
        _msgSrv = new MsgService();
        _logSrv = new LogService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form079Data>();
        var result = new FRM079DestinationUser();
        var bpStation = GetBPstation();
        result.BpStation = bpStation;

        switch (bpStation)
        {
             case "":
                 result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                 result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                 result.MailReceiver = _frmSrv.MailReceiver(formData);
                break;
             case "B":
                 result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                 break;
             case "A":
                 result.MailReceiver = _frmSrv.MailReceiver(formData);
                 break;
            default:
                break;
        }

        return result;
    }    
}