<%@ WebHandler Language="C#" Class="eForm001" %>

using System;
using System.Web;
using Topco.DAL.Services.DB;
using System.Collections.Generic;
using Newtonsoft.Json;
using Topco.DAL.Services.Encrypt;
using System.Linq;
using System.Text;
using Topco.DAL;
using System.Text;
using System.IO;
using System.Web.UI;
using System.Web.SessionState;
using System.Collections.Generic;
using System.Linq;
using Topco.DAL.Services.DB;
using Topco.Utility.Services;

public class eForm001 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly IEncryptService _encryptSrv;
    private readonly IConfigService _configSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private readonly ILogService _logSrv;
    private readonly FRM001Service _frmSrv;

    public eForm001()
    {
        _dbSrv = new DbService();
        _encryptSrv = new EncryptService();
        _configSrv = new ConfigService();
        _bpmClientSrv = new BPMClientService();
        _logSrv = new LogService();
        _frmSrv = new FRM001Service(_dbSrv);
    }
    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form001Data>();
        //var hiredate = formData.FRM001.HireDate;

        return new RespData
        {
            success = true,
            DestinationUserA = _frmSrv.GetAllUsersInStationA(formData),
            cosignusers = _frmSrv.GetAllUsersInStationB(formData),
            //hiredatedayofweek = hiredate.Length > 0 ? CovertDayOfWeekToChinese(Convert.ToDateTime(hiredate).DayOfWeek.ToString()) : ""
        };
    }
    public object GetDefaultCosignUsers(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cocode = yz.GetString("cocode", "A");
        return new RespData
        {
            success = true,
            cosignusers = _frmSrv.GetDefaultCosignUsers(cocode)
        };
    }
    public System.Data.DataTable GetDeptList(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cocode = yz.GetString("newcocode");
        return _frmSrv.GetDeptList(cocode);
    }


    public void SetAssistListCache(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var cacheName = yzReq.GetString("cacheName", "");
        var cocode = yzReq.GetString("newcocode");

        //TODO 依照傳遞過來的參數抓出對應的資料
        var dt = _frmSrv.GetEmpnoList(cocode);

        HttpContext.Current.Session[cacheName] = dt;
    }
    public object GetSDate(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var cacheName = yzReq.GetString("cacheName", "");
        var FORMINSTID = yzReq.GetString("FORMINSTID");
        var cocode = yzReq.GetString("cocode");
        //var cocode = "A";
        //var dt = _frmSrv.GetFiler(cocode,FORMINSTID);
        //HttpContext.Current.Session[cacheName] = dt;
        return new BookingInfo
        {
            success = true,
            SbookingDate = _frmSrv.GetSDate(cocode,FORMINSTID),
            EbookingDate = _frmSrv.GetEDate(cocode,FORMINSTID),
            Area = _frmSrv.GetEArea(cocode,FORMINSTID)
        };
    }
    class RespData
    {
        public bool success { get; set; }
        public string DestinationUserA { get; set; }
        public string cosignusers { get; set; }

    }
    //public void GetSDate(HttpContext context)
    //{
    //    var yzReq = new YZRequest(context);
    //    var cacheName = yzReq.GetString("cacheName", "");
    //    var FORMINSTID = yzReq.GetString("FORMINSTID");
    //    var cocode = yzReq.GetString("cocode");
    //    var dt = _frmSrv.GetSDate(cocode,FORMINSTID);
    //    HttpContext.Current.Session[cacheName] = dt;
    //}

    class BookingInfo
    {
        public bool success { get; set; }
        public string SbookingDate { get; set; }
        public string EbookingDate { get; set; }
        public string Area { get; set; }
    }

    public string CovertDayOfWeekToChinese(string dayOfWeek)
    {
        switch (dayOfWeek)
        {
            case "Monday": return "一";
            case "Tuesday": return "二";
            case "Wednesday": return "三";
            case "Thursday": return "四";
            case "Friday": return "五";
            case "Saturday": return "六";
            case "Sunday": return "日";
            default: return "";
        }
    }
}
