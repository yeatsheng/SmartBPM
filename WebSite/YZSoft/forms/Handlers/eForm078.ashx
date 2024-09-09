<%@ WebHandler Language="C#" Class="eForm078" %>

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

public class eForm078 : YZServiceHandler
{
    private readonly FRM078Service _frmSrv;
    private readonly IMsgService _msgSrv;

    public eForm078()
    {
        _frmSrv = new FRM078Service(_dbSrv);
        _msgSrv = new MsgService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form078Data>();
        var result = new FRM078DestinationUser();
        var bpStation = GetBPstation();
        result.BpStation = bpStation;

        switch (bpStation)
        {
            case "":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
               
                break;
            case "B":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                break;
            default:
                break;
        }

        return result;
    }
}