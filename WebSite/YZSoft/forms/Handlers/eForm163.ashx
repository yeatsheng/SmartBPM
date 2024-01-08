<%@ WebHandler Language="C#" Class="eForm163" %>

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

public class eForm163 : YZServiceHandler
{
    private readonly FRM163Service _frmSrv;
    private readonly IMsgService _msgSrv;

    public eForm163()
    {
        _frmSrv = new FRM163Service(_dbSrv);
        _msgSrv = new MsgService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form163Data>();
        var result = new FRM163DestinationUser();
        var bpStation = GetBPstation();
        result.BpStation = bpStation;

        switch (bpStation)
        {
            case "":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
          //      result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
          
                break;
            case "C":
        //        result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
                break;
            case "E":
        //        result.DestinationUserF = _frmSrv.GetAllUsersInStationF(formData);
                break;
            case "F":
       //         result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                break;
            default:
                break;
        }

        return result;
    }
}