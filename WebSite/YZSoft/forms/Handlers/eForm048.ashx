<%@ WebHandler Language="C#" Class="eForm048" %>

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

public class eForm048 : YZServiceHandler
{

    private readonly FRM048Service _frmSrv;
    private readonly IMsgService _msgSrv;

    public eForm048()
    {

        _frmSrv = new FRM048Service(_dbSrv);
        _msgSrv = new MsgService();

    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form048Data>();
        var result = new FRM048DestinationUser();
        var bpStation = GetBPstation();
        var loginUserId = LoginUser.UserID;
        result.BpStation = bpStation;
        switch (bpStation)
        {
            case "A":
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                break;
            case "B":
                break;
            default:
                break;
        }
        result.DestinationUserFinishB = _frmSrv.UpdateEvaluationOracleDB(formData, loginUserId);

        return result;
    }
}