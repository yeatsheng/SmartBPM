<%@ WebHandler Language="C#" Class="eForm118" %>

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
public class eForm118 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly FRM118Service _frmSrv;
    private readonly IMsgService _msgSrv;
    private readonly ILogService _logSrv;

    public eForm118()
    {
        _dbSrv = new DbService();
        _frmSrv = new FRM118Service(_dbSrv);
        _msgSrv = new MsgService();
        _logSrv = new LogService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form118Data>();
        var result = new FRM118DestinationUser();
        var bpStation = GetBPstation();
        switch (bpStation)
        {
            case "":
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                break;
            case "B":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                break;
            case "A":
                break;
        }

        return result;
    }
    #region UI Data
    //取得窗口人員
    public DataTable GetContact(HttpContext context)
    {
        DataTable dt = new DataTable();
        var yzReq = new YZRequest(context);
        dt = _frmSrv.GetContact(yzReq.GetString("coCode"));
        return dt;
    }
    //取得窗口申請執行之作業範圍
    public DataTable GetWorkScope(HttpContext context)
    {
        DataTable dt = new DataTable();
        var yzReq = new YZRequest(context);
        dt = _frmSrv.GetWorkScope("1", "118");
        return dt;
    }
    //取得窗口申請執行之作業範圍
    public DataTable CheckAccountInfo(HttpContext context)
    {
        DataTable dt = new DataTable();
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form118Data>();
        dt = _frmSrv.CheckAccountInfo(formData.FRM118.Url,formData.FRM118.Account,formData.FRM118.SubAccount);
        return dt;
    }

    #endregion
}
