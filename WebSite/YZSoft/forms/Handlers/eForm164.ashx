<%@ WebHandler Language="C#" Class="eForm166" %>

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

public class eForm164 : YZServiceHandler
{
    private readonly FRM164Service _frmSrv;
    private readonly IMsgService _msgSrv;

    public eForm164()
    {
        _frmSrv = new FRM164Service(_dbSrv);
        _msgSrv = new MsgService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form164Data>();
        var result = new FRM164DestinationUser();
        var bpStation = GetBPstation();
        result.BpStation = bpStation;

        switch (bpStation)
        {
          case "":
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
                            
                break;
            case "A":
               result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                break;
            case "C":
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
                break;
            default:
                break;

        }

        return result;
    } 
     public object FinishHandle(HttpContext context)
    {
    var yzReq = new YZRequest(context);
    var formData = yzReq.GetFromPostData<Form164Data>();
    var result = new FRM164DestinationUser();
    result.DestinationFinish=_frmSrv.SetDataStationFinish(formData);

    return result;
    }    
}