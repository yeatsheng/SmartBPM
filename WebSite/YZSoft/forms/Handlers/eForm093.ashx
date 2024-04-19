<%@ WebHandler Language="C#" Class="eForm093" %>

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

public class eForm093 : YZServiceHandler
{

    private readonly FRM093Service _frmSrv;
    private readonly IMsgService _msgSrv;

    public eForm093()
    {

        _frmSrv = new FRM093Service(_dbSrv);
        _msgSrv = new MsgService();

    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form093Data>();
        var result = new FRM093DestinationUser();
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
    // public object FinishHandle(HttpContext context)
    //{
    //    var yzReq = new YZRequest(context);
    //    var formData = yzReq.GetFromPostData<Form093Data>();
    //    var result = new FRM093DestinationUser();
    //    result.DestinationFinish=_frmSrv.SetDataStationFinish(formData);

    //    return result;
    //}    
}