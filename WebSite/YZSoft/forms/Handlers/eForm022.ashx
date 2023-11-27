using System.Collections.Generic;
<%@ WebHandler Language="C#" Class="eForm022" %>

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
using System.Data;

public class eForm022 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly FRM022Service _frmSrv;
    private readonly IMsgService _msgSrv;
    private readonly ILogService _logSrv;
    private readonly ProcessService _procSrv;

    public eForm022()
    {
        _dbSrv = new DbService();
        _frmSrv = new FRM022Service(_dbSrv);
        _procSrv = new ProcessService();
        _msgSrv = new MsgService();
        _logSrv = new LogService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form022Data>();
        var result = new FRM022DestinationUser();
        var bpStation = GetBPstation();
        switch (bpStation)
        {
            case "":
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.DestinationUserE = _frmSrv.GetAllUsersInStationE(formData);//E-權責主管
                break;
            //會簽人員
            case "B":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.DestinationUserE = _frmSrv.GetAllUsersInStationE(formData);//E-權責主管
                break;
            //管理部
            case "M":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.DestinationUserE = _frmSrv.GetAllUsersInStationE(formData);//E-權責主管
                break;
            case "A":
                result.DestinationUserE = _frmSrv.GetAllUsersInStationE(formData);//E-權責主管
                break;
            //會計
            case "C":
                result.DestinationUserE = _frmSrv.GetAllUsersInStationE(formData);//E-權責主管
                break;
            //行政主管
            case "D":
                //result.DestinationUserE = _frmSrv.GetAllUsersInStationE(formData);//E-權責主管
                break;
            case "E":
                break;
            case "FINISH":
                break;
        }

        return result;
    }

    #region UI Data

    #endregion



}
