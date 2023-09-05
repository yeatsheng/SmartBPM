<%@ WebHandler Language="C#" Class="eForm095" %>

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

public class eForm095 : YZServiceHandler
{

    private readonly FRM095Service _frmSrv;
    private readonly IMsgService _msgSrv;

    public eForm095()
    {

        _frmSrv = new FRM095Service(_dbSrv);
        _msgSrv = new MsgService();

    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form095Data>();
        var result = new FRM095DestinationUser();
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
            default:
                break;
        }

        return result;
    } 
     public object FinishHandle(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form095Data>();
        var result = new FRM095DestinationUser();
        result.DestinationFinish=_frmSrv.SetDataStationFinish(formData);

        return result;
    }    
}