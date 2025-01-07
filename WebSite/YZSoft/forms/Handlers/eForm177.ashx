using System;
using System.Collections.Generic;
using System.Linq;
using System.Runtime.Remoting.Contexts;
using System.Runtime.Remoting.Messaging;<%@ WebHandler Language = "C#" Class="eForm177" %>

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

public class eForm177 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly FRM177Service _frmSrv;
    private readonly IMsgService _msgSrv;
    private readonly ILogService _logSrv;
    private readonly ProcessService _procSrv;

    public eForm177()
    {
        _dbSrv = new DbService();
        _frmSrv = new FRM177Service(_dbSrv);
        _procSrv = new ProcessService();
        _msgSrv = new MsgService();
        _logSrv = new LogService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form177Data>();
        var result = new FRM177DestinationUser();
        var bpStation = GetBPstation();
        switch (bpStation)
        {
            case "":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.DestinationUserE = _frmSrv.GetAllUsersInStationE(formData);//先取得E關卡再傳入C關卡排除重複簽核主管
                result.DestinationUserC = _frmSrv.GetAllUsersInStationC(formData, result.DestinationUserE);
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                break;
            case "A":
                result.DestinationUserE = _frmSrv.GetAllUsersInStationE(formData);//先取得E關卡再傳入C關卡排除重複簽核主管
                result.DestinationUserC = _frmSrv.GetAllUsersInStationC(formData, result.DestinationUserE);
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                break;
            case "B":
                result.DestinationUserE = _frmSrv.GetAllUsersInStationE(formData);//先取得E關卡再傳入C關卡排除重複簽核主管
                result.DestinationUserC = _frmSrv.GetAllUsersInStationC(formData, result.DestinationUserE);
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                break;
            case "C":
                result.DestinationUserE = _frmSrv.GetAllUsersInStationE(formData);
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                break;
            case "D":
                result.DestinationUserE = _frmSrv.GetAllUsersInStationE(formData);
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                break;
            case "E":
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                break;
            case "F":
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                break;
            case "G":
                break;
            case "FINISH":
                break;
        }

        return result;
    }

    #region UI Data

    //autoComplete呼叫serivce重新取得來源資料  
    public void initAtcAuditData(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        AtcAuditDataResult AtcAuditDataResult = yzReq.GetFromPostData<AtcAuditDataResult>();
        if (  AtcAuditDataResult.CoCode == "")
        {
            HttpContext.Current.Session[AtcAuditDataResult.atcAuditDeptNoInfoCacheName] = null;
            HttpContext.Current.Session[AtcAuditDataResult.atcAuditEmpNoInfoCacheName] = null;
            return;
        }
        //取得受查部門
        DataTable dtAuditDeptNoData = new DataTable();
        dtAuditDeptNoData = _frmSrv.GetAuditDeptNoData(AtcAuditDataResult.CoCode);
        HttpContext.Current.Session[AtcAuditDataResult.atcAuditDeptNoInfoCacheName] = dtAuditDeptNoData;
        //受查部門之回覆人
        DataTable dtAuditEmpNoData = new DataTable();
        dtAuditEmpNoData = _frmSrv.GetAuditEmpNoData(AtcAuditDataResult.CoCode, AtcAuditDataResult.Type);
        HttpContext.Current.Session[AtcAuditDataResult.atcAuditEmpNoInfoCacheName] = dtAuditEmpNoData;

    }

    #endregion
}
