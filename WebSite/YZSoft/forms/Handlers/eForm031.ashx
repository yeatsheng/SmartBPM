<%@ WebHandler Language="C#" Class="eForm031" %>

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

public class eForm031 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly FRM031Service _frmSrv;
    private readonly IMsgService _msgSrv;
    private readonly ILogService _logSrv;

    public eForm031()
    {
        _dbSrv = new DbService();
        _frmSrv = new FRM031Service(_dbSrv);
        _msgSrv = new MsgService();
        _logSrv = new LogService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form031Data>();
        var result = new FRM031DestinationUser();

        switch (GetBPstation())
        {
            case "H":
                result.DestinationUserH = _frmSrv.GetAllUsersInStationH(formData);
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                break;
            case "B":
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                break;
            case "F":
                result.DestinationUserF = _frmSrv.GetAllUsersInStationF(formData);
                break;
            case "Finish":
                break;
            default:
                result.DestinationUserH = _frmSrv.GetAllUsersInStationH(formData);
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                result.DestinationUserF = _frmSrv.GetAllUsersInStationF(formData);
                result.MisAdminBpRoleId = _frmSrv.GetMisAdminBpRoleId(formData);
                break;
        }

        return result;
    }
}