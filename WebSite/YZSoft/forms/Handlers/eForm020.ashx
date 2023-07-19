<%@ WebHandler Language="C#" Class="eForm020" %>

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
public class eForm020 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly FRM020Service _frmSrv;
    private readonly IMsgService _msgSrv;
    private readonly ILogService _logSrv;

    public eForm020()
    {
        _dbSrv = new DbService();
        _frmSrv = new FRM020Service(_dbSrv);
        _msgSrv = new MsgService();
        _logSrv = new LogService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form020Data>();
        var result = new FRM020DestinationUser();
        var bpStation = GetBPstation();
        switch (bpStation)
        {
            case "B":
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                break;
            case "A":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                break;
            default:
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                break;
        }

        return result;
    }

    public DataTable GetDeptData(HttpContext context)
    {
        DataTable dt = new DataTable();
        var yzReq = new YZRequest(context);
        dt = _frmSrv.GetDeptData(yzReq.GetString("coCode"));
        return dt;
    }
    public DataTable GetRPTIsDiff(HttpContext context)
    {
        DataTable dt = new DataTable();
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form020Data>();
        dt = _frmSrv.GetRPTIsDiff(formData.FRM020_RPTIsDiff.CoCode, formData.FRM020_RPTIsDiff.DeptNo, formData.FRM020_RPTIsDiff.YM);
        return dt;
    }

    public DataTable GetChargeEmp(HttpContext context)
    {
        DataTable dt = new DataTable();
        var yzReq = new YZRequest(context);
        dt = _frmSrv.GetChargeEmp(yzReq.GetString("coCode"), yzReq.GetString("Account"));
        return dt;
    }

}
