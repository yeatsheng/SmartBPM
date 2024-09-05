<%@ WebHandler Language="C#" Class="eForm071" %>

using System;
using System.Web;
using System.Text;
using System.IO;
using System.Web.UI;
using System.Web.SessionState;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using Topco.DAL.Services.DB;
using Topco.Utility.Services;

public class eForm071 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly FRM071Service _frmSrv;
    private readonly IMsgService _msgSrv;
    private readonly ILogService _logSrv;

    public eForm071()
    {
        _dbSrv = new DbService();
        _frmSrv = new FRM071Service(_dbSrv);
        _msgSrv = new MsgService();
        _logSrv = new LogService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form071Data>();
        var result = new FRM071DestinationUser();

        switch (GetBPstation())
        {
            case "A":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                break;
            case "Finish":
                break;
            default:
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                break;
        }

        return result;
    }

    public object GetPlan(HttpContext context)
    {
        var yz = new YZRequest(context);
        var Cocode = yz.GetString("CoCode");
        var Empno = yz.GetString("EmpNo");
        var RespData = new eform071RespData();

        var dt = _frmSrv.GetPlan(Cocode, Empno);
        var str = string.Join(",", dt.Rows.OfType<DataRow>().Select(r => r["PLAN_SUBJ_C"].ToString()));
        return new eform071RespData
        {
            success = true,
            jobtopic = str,
            count = dt.Rows.Count
        };
    }
}

class eform071RespData
{
    public bool success { get; set; }
    public string jobtopic { get; set; }
    public int count { get; set; }
}