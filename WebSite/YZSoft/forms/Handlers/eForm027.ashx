using System.Collections.Generic;
<%@ WebHandler Language = "C#" Class="eForm027" %>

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

public class eForm027 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly FRM027Service _frmSrv;
    private readonly IMsgService _msgSrv;
    private readonly ILogService _logSrv;
    private readonly ProcessService _procSrv;

    public eForm027()
    {
        _dbSrv = new DbService();
        _frmSrv = new FRM027Service(_dbSrv);
        _procSrv = new ProcessService();
        _msgSrv = new MsgService();
        _logSrv = new LogService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form027Data>();
        var result = new FRM027DestinationUser();
        var bpStation = GetBPstation();
        switch (bpStation)
        {
            case "":
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.DeptSecretaryNo = _frmSrv.GetDeptSecretaryNo(formData);
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
                result.DestinationUserI = _frmSrv.GetAllUsersInStationI(formData);
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                result.DestinationUserK = _frmSrv.GetAllUsersInStationK(formData);
                break;
            case "B":
                break;
            case "M":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
                result.DestinationUserI = _frmSrv.GetAllUsersInStationI(formData);
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                result.DestinationUserK = _frmSrv.GetAllUsersInStationK(formData);
                break;
            case "A":
                break;
            case "L":
                break;
            case "C":
                break;
            case "E":
                break;
            case "D":
                result.DestinationUserI = _frmSrv.GetAllUsersInStationI(formData);
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                result.DestinationUserK = _frmSrv.GetAllUsersInStationK(formData);
                break;
            case "H":
                break;
            case "I":
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                result.DestinationUserK = _frmSrv.GetAllUsersInStationK(formData);
                break;
            case "F":
                break;
            case "G":
                result.DestinationUserK = _frmSrv.GetAllUsersInStationK(formData);
                break;
            case "J":
                break;
            case "K":
                break;
            case "FINISH":
                break;
        }

        return result;
    }

    #region UI Data

    /// <summary>
    ///參考客訴處理紀錄表
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetPreFormTypeData(HttpContext context)
    {
        DataTable dt = new DataTable();
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form027Data>();
        dt = _frmSrv.GetPreFormTypeData(formData.FRM027.CoCode, formData.FRM027.ApplyEmpNo);
        return dt;
    } 
    #endregion



}
