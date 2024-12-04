<%@ WebHandler Language="C#" Class="eForm116" %>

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

public class eForm116 : YZServiceHandler
{
    private readonly FRM116Service _frmSrv;
    private readonly IMsgService _msgSrv;

    public eForm116()
    {
        _frmSrv = new FRM116Service(_dbSrv);
        _msgSrv = new MsgService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form116Data>();
        var result = new FRM116DestinationUser();
        var bpStation = GetBPstation();
        result.BpStation = bpStation;

        switch (bpStation)
        {
            case "":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.DestinationUserC = _frmSrv.GetAllUsersInStationC(formData);
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
                result.DestinationUserFINISH= result.DestinationUserA;
                break;
            case "B":
                result.DestinationUserC = _frmSrv.GetAllUsersInStationC(formData);
                break;
            case "C":
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
                break;
             case "D":
                 result.DestinationUserD = _frmSrv.GetAllUsersInStationD_Plus(formData);
                 result.DestinationUserFINISH= _frmSrv.GetAllUsersInStationA(formData);
                break;
            case "E":  
                result.DestinationUserFINISH= _frmSrv.GetAllUsersInStationA(formData);
               break;
            default:
                break;

        }

        return result;
    }
   
    public object Assets(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        System.Data.DataTable dt1 = new System.Data.DataTable();
        System.Data.DataTable dt2 = new System.Data.DataTable();
        System.Data.DataTable dt3 = new System.Data.DataTable();

        dt1 = _frmSrv.GetAssets(yzReq.GetString("EMPNAMEC").ToString(),yzReq.GetString("EMPNO").ToString());
        dt2 = _frmSrv.GetLeader(yzReq.GetString("COCODE").ToString(),yzReq.GetString("EMPNO").ToString());
        dt3.Columns.Add("LeaveDate", typeof(string));
        dt3.Rows.Add(_frmSrv.GetLeaveDate(yzReq.GetString("COCODE").ToString(),yzReq.GetString("EMPNO").ToString()));

        dt1.TableName = "Assets";
        dt2.TableName = "Leader";
        dt3.TableName = "LeaveDate";
        System.Data.DataSet dataSet = new System.Data.DataSet();
        dataSet.Tables.Add(dt1);
        dataSet.Tables.Add(dt2);
        dataSet.Tables.Add(dt3);
        return dataSet;
    }
}