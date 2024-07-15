<%@ WebHandler Language="C#" Class="eForm175" %>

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

public class eForm175 : YZServiceHandler
{
    private readonly FRM175Service _frmSrv;
    private readonly IMsgService _msgSrv;

    public eForm175()
    {
        _frmSrv = new FRM175Service(_dbSrv);
        _msgSrv = new MsgService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form175Data>();
        var result = new FRM175DestinationUser();
        var bpStation = GetBPstation();
        result.BpStation = bpStation;

        switch (bpStation)
        {
            case "":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.DestinationUserC = _frmSrv.GetAllUsersInStationCF(formData);
                result.DestinationUserF = _frmSrv.GetAllUsersInStationCF(formData);
                result.DestinationUserK = _frmSrv.GetAllUsersInStationK(formData);
                result.DestinationUserM = _frmSrv.GetAllUsersInStationM(formData);
                result.DestinationUserN = _frmSrv.GetAllUsersInStationN(formData);
                result.DestinationUserH = _frmSrv.GetAllUsersInStationH(formData);
                break;
            case "A":
                result.DestinationUserC = _frmSrv.GetAllUsersInStationCF(formData);
                break;
            case "D":
                result.DestinationUserK = _frmSrv.GetAllUsersInStationK(formData);
                break;
            case "E":
                result.DestinationUserF = _frmSrv.GetAllUsersInStationCF(formData);
                break;
             case "L":
                 result.DestinationUserM = _frmSrv.GetAllUsersInStationM(formData);
                 result.DestinationUserN = _frmSrv.GetAllUsersInStationN(formData);
                 break;
             case "G":
                 result.DestinationUserM = _frmSrv.GetAllUsersInStationM(formData);
                 break;
             case "N":
                 result.DestinationUserH = _frmSrv.GetAllUsersInStationH(formData);
                 break;
            default:
                break;

        }

        return result;
    }
    public object FinishHandle(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form175Data>();
        var result = new FRM175DestinationUser();
        result.DestinationFinish=_frmSrv.SetDataStationFinish(formData);

        return result;
    }
}