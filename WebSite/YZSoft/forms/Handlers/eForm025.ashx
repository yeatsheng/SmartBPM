using System.Collections.Generic;
<%@ WebHandler Language="C#" Class="eForm025" %>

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

public class eForm025 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly FRM025Service _frmSrv;
    private readonly IMsgService _msgSrv;
    private readonly ILogService _logSrv;
    private readonly ProcessService _procSrv;

    public eForm025()
    {
        _dbSrv = new DbService();
        _frmSrv = new FRM025Service(_dbSrv);
        _procSrv = new ProcessService();
        _msgSrv = new MsgService();
        _logSrv = new LogService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form025Data>();
        var result = new FRM025DestinationUser();
        var bpStation = GetBPstation();
        string OriSupervisor = "";
        switch (bpStation)
        {
            case "":
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData, out OriSupervisor);
                result.OriSupervisor = OriSupervisor;//2.	將原取得階層主管工號儲存至主表{ OriSupervisor }
                result.UpperTwoSupervisor = _frmSrv.GetUpperTwoSupervisor(formData);//紀錄申請人員向上簽核2個人員的工號
                result.DestinationUserF = _frmSrv.GetAllUsersInStationF(formData, OriSupervisor, result.UpperTwoSupervisor);
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
                break;
            case "B":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData, out OriSupervisor);
                result.OriSupervisor = OriSupervisor;//2.	將原取得階層主管工號儲存至主表{ OriSupervisor }
                result.UpperTwoSupervisor = _frmSrv.GetUpperTwoSupervisor(formData);//紀錄申請人員向上簽核2個人員的工號
                result.DestinationUserF = _frmSrv.GetAllUsersInStationF(formData, OriSupervisor, result.UpperTwoSupervisor);
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
                break;
            case "A":
                OriSupervisor = formData.FRM025.OriSupervisor;
                result.UpperTwoSupervisor = _frmSrv.GetUpperTwoSupervisor(formData);//紀錄申請人員向上簽核2個人員的工號
                result.DestinationUserF = _frmSrv.GetAllUsersInStationF(formData, OriSupervisor, result.UpperTwoSupervisor);
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
                break;
            case "C":
                result.UpperTwoSupervisor = _frmSrv.GetUpperTwoSupervisor(formData);//紀錄申請人員向上簽核2個人員的工號
                OriSupervisor = formData.FRM025.OriSupervisor;
                result.DestinationUserF = _frmSrv.GetAllUsersInStationF(formData, OriSupervisor, result.UpperTwoSupervisor);
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
                break;
            case "D":
                result.UpperTwoSupervisor = _frmSrv.GetUpperTwoSupervisor(formData);//紀錄申請人員向上簽核2個人員的工號
                OriSupervisor = formData.FRM025.OriSupervisor;
                result.DestinationUserF = _frmSrv.GetAllUsersInStationF(formData, OriSupervisor, result.UpperTwoSupervisor);
                break;
            case "F":
                break;
            case "G":
                break;
            case "E":
                break;
            case "FINISH1":
                break;
            case "FINISH2":
                break;
        }

        return result;
    }

    #region UI Data


    #endregion



}
