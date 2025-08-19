<%@ WebHandler Language="C#" Class="eForm131" %>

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

public class eForm131 : YZServiceHandler
{
    private readonly FRM131Service _frmSrv;
    private readonly IMsgService _msgSrv;

    public eForm131()
    {
        _frmSrv = new FRM131Service(_dbSrv);
        _msgSrv = new MsgService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form131Data>();
        var result = new FRM131DestinationUser();
        var bpStation = GetBPstation();
        result.BpStation = bpStation;

        switch (bpStation)
        {
            case "":
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                break;
            case "D":
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                break;
            default:
                break;
        }

        return result;
    }
    public object GetClassData(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        ClassData classdata = yzReq.GetFromPostData<ClassData>();
        DataTable dt1 = new DataTable();
        DataTable dt2 = new DataTable();
        dt1 = _frmSrv.GetClassData(classdata);
        dt2 = _frmSrv.GetClassEmpno(classdata);
        DataSet dataSet = new DataSet();
        dataSet.Tables.Add(dt1);
        dataSet.Tables.Add(dt2);
        return dataSet;
    }
    public object FinishHandle(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form131Data>();
        var result = new FRM131DestinationUser();

        string formInstID = formData != null && formData.APP_EFORM_COMMON != null ? formData.APP_EFORM_COMMON.FormInstID : "";
        string formID = formData != null && formData.FRM131 != null ? formData.FRM131.FormID : "";

        _logSrv.Log(LogLevel.Information, null, string.Format("FRM131_FinishHandle Start, FormInstID={0}, FormID={1}", formInstID, formID));

        result.DestinationFinish = _frmSrv.SetDataStationFinish(formData);

        _logSrv.Log(LogLevel.Information, null, string.Format("FRM131_DestinationFinish Result, FormInstID={0}, Value={1}", formInstID, result.DestinationFinish));

        return result;
    }




    //public object FinishHandle(HttpContext context)
    //{
    //    var yzReq = new YZRequest(context);
    //    var formData = yzReq.GetFromPostData<Form131Data>();
    //    var result = new FRM131DestinationUser();
    //    result.DestinationFinish=_frmSrv.SetDataStationFinish(formData);

    //    return result;
    //}
}