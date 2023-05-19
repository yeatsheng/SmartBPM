<%@ WebHandler Language="C#" Class="eForm039" %>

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

public class eForm039 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly FRM039Service _frmSrv;
    private readonly IMsgService _msgSrv;
    private readonly ILogService _logSrv;

    public eForm039()
    {
        _dbSrv = new DbService();
        _frmSrv = new FRM039Service(_dbSrv);
        _msgSrv = new MsgService();
        _logSrv = new LogService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form039Data>();
        var result = new FRM039DestinationUser();
        //var result = "";//測試
        var bpStation = GetBPstation();
        switch (bpStation)
        {
            case "H":
                result.DestinationUserH = _frmSrv.GetAllUsersInStationH(formData);
                //result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData, LoginUser);
                break;
            case "A":
                //result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData, LoginUser);
                //result.DestinationUserF = _frmSrv.GetAllUsersInStationF(formData);
                //result.MailReceiver = _frmSrv.GetMailReceiver();
                break;
            case "F":
                //result.DestinationUserF = _frmSrv.GetAllUsersInStationF(formData);
                break;
            case "Finish":
                break;
            default:
                //result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                //result.DestinationUserP = _frmSrv.GetAllUsersInStationP(formData, LoginUser);
                //result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData, LoginUser);
                //result.DestinationUserF = _frmSrv.GetAllUsersInStationF(formData);
                //result.MailReceiver = _frmSrv.GetMailReceiver();
                break;
        }

        return result;
    }

    public System.Data.DataTable getPCList(HttpContext context)
    {
        System.Data.DataTable dt = new System.Data.DataTable();
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form039Data>();
        var Empno = yzReq.GetString("Empno");
        var coCode = yzReq.GetString("coCode");
        dt = _frmSrv.getPCList(Empno, coCode);
        return dt;
    }

}
