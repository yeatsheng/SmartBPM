<%@ WebHandler Language="C#" Class="eForm019" %>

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
using System.Data;

public class eForm019 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly FRM019Service _frmSrv;
    private readonly IMsgService _msgSrv;
    private readonly ILogService _logSrv;

    public eForm019()
    {
        _dbSrv = new DbService();
        _frmSrv = new FRM019Service(_dbSrv);
        _msgSrv = new MsgService();
        _logSrv = new LogService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form019Data>();
        var result = new FRM019DestinationUser();
        var bpStation = GetBPstation();
        result.BpStation = bpStation;
        switch (bpStation)
        {
            case "":
             result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
             result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                break;
            case "A":
             result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                break;
            default:
                break;

        }

        return result;
    }
}