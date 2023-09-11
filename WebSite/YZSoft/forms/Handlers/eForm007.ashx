<%@ WebHandler Language="C#" Class="eForm007" %>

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

public class eForm007 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly FRM007Service _frmSrv;
    private readonly IMsgService _msgSrv;
    private readonly ILogService _logSrv;

    public eForm007()
    {
        _dbSrv = new DbService();
        _frmSrv = new FRM007Service(_dbSrv);
        _msgSrv = new MsgService();
        _logSrv = new LogService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form007Data>();
        var result = new FRM007DestinationUser();
        var bpStation = GetBPstation();
        result.BpStation = bpStation;

        switch (bpStation)
        {
           case "":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                break;
            case "A":
                 result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                break;
            case "B":
            case "C":
            case "Finish":
            default:
                break;
        }

        return result;
    }    
}