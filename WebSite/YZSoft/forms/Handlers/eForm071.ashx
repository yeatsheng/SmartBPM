<%@ WebHandler Language="C#" Class="eForm071" %>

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

public class eForm071 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly FRM071Service _frmSrv;
    private readonly IMsgService _msgSrv;
    private readonly ILogService _logSrv;

    public eForm071()
    {
        _dbSrv = new DbService();
        _frmSrv = new FRM071Service(_dbSrv);
        _msgSrv = new MsgService();
        _logSrv = new LogService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form071Data>();
        var result = new FRM071DestinationUser();

        switch (GetBPstation())
        {
            case "A":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData, LoginUser);
                break;
            case "Finish":
                break;
            default:
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData, LoginUser);
                break;
        }

        return result;
    }    
}