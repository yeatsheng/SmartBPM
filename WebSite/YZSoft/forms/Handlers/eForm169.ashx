<%@ WebHandler Language="C#" Class="eForm169" %>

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

public class eForm169 : YZServiceHandler
{
    private readonly FRM169Service _frmSrv;
    private readonly IMsgService _msgSrv;

    public eForm169()
    {
        _frmSrv = new FRM169Service(_dbSrv);
        _msgSrv = new MsgService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form169Data>();
        var result = new FRM169DestinationUser();
        var bpStation = GetBPstation();
        result.BpStation = bpStation;

        switch (bpStation)
        {
            case "":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
                result.DestinationUserF = _frmSrv.GetAllUsersInStationF(formData);
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                break;
            case "C":
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
                break;
            case "E":
                result.DestinationUserF = _frmSrv.GetAllUsersInStationF(formData);
                break;
            case "F":
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                break;
            default:
                break;
        }

        return result;
    }
}