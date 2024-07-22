<%@ WebHandler Language="C#" Class="eForm073" %>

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

public class eForm073 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly FRM073Service _frmSrv;
    private readonly IMsgService _msgSrv;
    private readonly ILogService _logSrv;

    public eForm073()
    {
        _dbSrv = new DbService();
        _frmSrv = new FRM073Service(_dbSrv);
        _msgSrv = new MsgService();
        _logSrv = new LogService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form073Data>();
        var result = new FRM073DestinationUser();
        var bpStation = GetBPstation();
        result.BpStation = bpStation;

        switch (bpStation)
        {
            //case "":
            //    result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
            //    result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
            //    result.MailReceiver = _frmSrv.MailReceiver(formData);
            //    break;
            //case "B":
            //    result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
            //    break;
            //case "A":
            //    result.MailReceiver = _frmSrv.MailReceiver(formData);
            //    break;
            //default:
            //    break;
        }

        return result;
    }
    public object GetProduct(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        Product Product = yzReq.GetFromPostData<Product>();
        DataTable dt = new DataTable();
        dt = _frmSrv.GetProduct(Product);
        //HttpContext.Current.Session["Product"] = dt;
        return dt;
    }
    public object ApplyHandle(HttpContext context)
    {
    var yzReq = new YZRequest(context);
    var formData = yzReq.GetFromPostData<Form073Data>();
    var result = new FRM073DestinationUser();
    result.Destination=_frmSrv.SetDataStation(formData);

    return result;
    }    
}