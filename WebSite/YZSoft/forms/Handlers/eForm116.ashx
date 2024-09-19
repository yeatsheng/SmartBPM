<%@ WebHandler Language="C#" Class="eForm116" %>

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

public class eForm116 : YZServiceHandler
{
    private readonly FRM116Service _frmSrv;
    private readonly IMsgService _msgSrv;

    public eForm116()
    {
        _frmSrv = new FRM116Service(_dbSrv);
        _msgSrv = new MsgService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form116Data>();
        var result = new FRM116DestinationUser();
        var bpStation = GetBPstation();
        result.BpStation = bpStation;

        switch (bpStation)
        {
            case "":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                result.DestinationUserF = _frmSrv.GetAllUsersInStationA(formData);
                result.DestinationUserJ = _frmSrv.GetAllUsersInStationJ(formData);
                break;
            case "A":
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                break;
            case "E":
                result.DestinationUserF = _frmSrv.GetAllUsersInStationA(formData);
                break;
             case "I":
                 result.DestinationUserJ = _frmSrv.GetAllUsersInStationJ(formData);
                 break;
            default:
                break;

        }

        return result;
    }
    public object FinishHandle(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form116Data>();
        var result = new FRM116DestinationUser();
        result.DestinationFinish=_frmSrv.SetDataStationFinish(formData);

        return result;
    }
     public object Assets(HttpContext context)
 {
     var yzReq = new YZRequest(context);
     //var formData = yzReq.GetFromPostData<Form116Data>();
     var result = new FRM116DestinationUser();
     result.DestinationFinish=_frmSrv.GetAssets(yzReq.GetString("EMPNO").ToString(),yzReq.GetString("EMPNAMEC").ToString());

     return result;
 }
}