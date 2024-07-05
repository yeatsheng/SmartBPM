using System;
using System.Collections.Generic;
using System.Linq;
using System.Runtime.Remoting.Contexts;
using System.Runtime.Remoting.Messaging;<%@ WebHandler Language = "C#" Class="eForm214" %>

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
using Newtonsoft.Json.Linq;

public class eForm214 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly FRM214Service _frmSrv;
    private readonly IMsgService _msgSrv;
    private readonly ILogService _logSrv;
    private readonly ProcessService _procSrv;

    public eForm214()
    {
        _dbSrv = new DbService();
        _frmSrv = new FRM214Service(_dbSrv);
        _procSrv = new ProcessService();
        _msgSrv = new MsgService();
        _logSrv = new LogService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form214Data>();
        var result = new FRM214DestinationUser();
        var bpStation = GetBPstation();
        switch (bpStation)
        {
            case "":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.HRAdminNo = _frmSrv.GetAllUsersInStationD(formData);
                result.HRAdmin1No = _frmSrv.GetAllUsersInStationE(formData);
                break;
            case "A":
                result.HRAdminNo = _frmSrv.GetAllUsersInStationD(formData);
                result.HRAdmin1No = _frmSrv.GetAllUsersInStationE(formData);
                break;
            case "B":
                result.HRAdminNo = _frmSrv.GetAllUsersInStationD(formData);
                result.HRAdmin1No = _frmSrv.GetAllUsersInStationE(formData);
                break;
            case "G":
                result.HRAdminNo = _frmSrv.GetAllUsersInStationD(formData);
                result.HRAdmin1No = _frmSrv.GetAllUsersInStationE(formData);
                break;
            case "C":
                result.HRAdminNo = _frmSrv.GetAllUsersInStationD(formData);
                result.HRAdmin1No = _frmSrv.GetAllUsersInStationE(formData);
                break;
            case "D":
                result.HRAdmin1No = _frmSrv.GetAllUsersInStationE(formData);
                break;
            case "E":
                result.HRAdmin1No = _frmSrv.GetAllUsersInStationE(formData);
                break;
            case "FINISH":
                break;
        }

        return result;
    }

    #region UI Data

    /// <summary>
    /// 取得實際的到職日期SQL語法
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public DataTable GetActuallyHireDate(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<ActuallyHireDateData>();
        DataTable dt = new DataTable();
        dt = _frmSrv.GetActuallyHireDate(formData.CoCode, formData.ApplyEmpNo);
        return dt;
    }

    /// <summary>
    /// 取得到職日後已發過的表單資料SQL語法
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public DataTable GetActuallyHireDateSendForm(HttpContext context)
    {
        //CoCode = cocode,
        //ApplyEmpNo = applyEmpNo,
        //ChildID = "",
        //ActuallyHireDate = ""

        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form214Data>();
        DataTable dt = new DataTable();
        dt = _frmSrv.GetActuallyHireDateSendForm(formData);
        return dt; 
    }
    #endregion

}
