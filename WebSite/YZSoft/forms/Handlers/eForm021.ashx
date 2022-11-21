<%@ WebHandler Language="C#" Class="eForm021" %>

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

public class eForm021 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly FRM021Service _frmSrv;
    private readonly IMsgService _msgSrv;
    private readonly ILogService _logSrv;

    public eForm021()
    {
        _dbSrv = new DbService();
        _frmSrv = new FRM021Service(_dbSrv);
        _msgSrv = new MsgService();
        _logSrv = new LogService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form021Data>();
        var result = new FRM021DestinationUser();

        switch (GetBPstation())
        {
            case "P":
                result.DestinationUserP = _frmSrv.GetAllUsersInStationP(formData, LoginUser);
                break;
            case "H":
                result.DestinationUserH = _frmSrv.GetAllUsersInStationH(formData);
                break;
            case "A":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                break;
            case "Finish":
                break;
            default:
                result.DestinationUserP = _frmSrv.GetAllUsersInStationP(formData, LoginUser);
                result.DestinationUserH = _frmSrv.GetAllUsersInStationH(formData);
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.AccountingLeader = _frmSrv.GetAccountingLeader();
                break;
        }

        return result;
    }
}
