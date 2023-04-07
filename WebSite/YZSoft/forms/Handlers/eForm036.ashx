<%@ WebHandler Language="C#" Class="eForm036" %>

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

public class eForm036 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly FRM036Service _frmSrv;
    private readonly IMsgService _msgSrv;
    private readonly ILogService _logSrv;

    public eForm036()
    {
        _dbSrv = new DbService();
        _frmSrv = new FRM036Service(_dbSrv);
        _msgSrv = new MsgService();
        _logSrv = new LogService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form036Data>();
        var result = new FRM036DestinationUser();

        switch (GetBPstation())
        {
            case "E":
                result.DestinationUserE = _frmSrv.GetAllUsersInStationE(formData);
                result.DestinationUserF = _frmSrv.GetAllUsersInStationF(formData);
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                break;
            case "F":
                result.DestinationUserF = _frmSrv.GetAllUsersInStationF(formData);
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                break;
            case "A":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                break;
            case "Finish":
                break;
            default:
                result.DestinationUserE = _frmSrv.GetAllUsersInStationE(formData);
                result.DestinationUserF = _frmSrv.GetAllUsersInStationF(formData);
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                break;
        }

        return result;
    }

    public object GetFormData(HttpContext context)
    {
        var yz = new YZRequest(context);
        var Cocode = yz.GetString("CoCode");
        var Empno = yz.GetString("EmpNo");
        var FormID=yz.GetString("FormID");
        var StartDate=yz.GetString("StartDate");
        var EndDate = yz.GetString("EndDate");
        var FormInstID = yz.GetString("FormInstID");

        var dt = _frmSrv.GetFormData(Cocode, Empno, FormID, Convert.ToDateTime(StartDate), Convert.ToDateTime(EndDate), FormInstID);
        return dt;
    }
    public object GetControl(HttpContext context)
    {
        var yz = new YZRequest(context);
        var Cocode = yz.GetString("CoCode");
        var SystemId = yz.GetString("SystemId");
        var SystemSubId=yz.GetString("SystemSubId");

        var dt = _frmSrv.GetControl(Cocode, SystemId, SystemSubId);
        return dt;
    }
}