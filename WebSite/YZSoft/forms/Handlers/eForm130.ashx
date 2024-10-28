<%@ WebHandler Language="C#" Class="eForm130" %>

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

public class eForm130 : YZServiceHandler
{
    private readonly FRM130Service _frmSrv;
    private readonly IMsgService _msgSrv;

    public eForm130()
    {
        _frmSrv = new FRM130Service(_dbSrv);
        _msgSrv = new MsgService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form130Data>();
        var result = new FRM130DestinationUser();
        var bpStation = GetBPstation();
        result.BpStation = bpStation;

        switch (bpStation)
        {
            case "":
                result.DestinationUserH = _frmSrv.GetAllUsersInStationH(formData);
                result.DestinationUserC = _frmSrv.GetAllUsersInStationC(formData);
                break;
            case "G":
                result.DestinationUserC = _frmSrv.GetAllUsersInStationC(formData);
                break;
            default:
                break;

        }

        return result;
    }
    public object FinishHandle(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form130Data>();
        var result = new FRM130DestinationUser();
        result.DestinationFinish=_frmSrv.SetDataStationFinish(formData);

        return result;
    }
}