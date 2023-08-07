<%@ WebHandler Language="C#" Class="eForm147" %>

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
using System.Data;


public class eForm147 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly IEncryptService _encryptSrv;
    private readonly IConfigService _configSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private readonly ILogService _logSrv;
    private readonly FRM147Service _frmSrv;

    public eForm147()
    {
        _dbSrv = new DbService();
        _encryptSrv = new EncryptService();
        _configSrv = new ConfigService();
        _bpmClientSrv = new BPMClientService();
        _logSrv = new LogService();
        _frmSrv = new FRM147Service(_dbSrv);
    }
    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form147Data>();
        //var hiredate = formData.FRM147.HireDate;

        return new RespData
        {
            success = true,
            DestinationUserA = _frmSrv.GetAllUsersInStationA(formData),
            cosignusers = _frmSrv.GetAllUsersInStationB(formData),
            //hiredatedayofweek = hiredate.Length > 0 ? CovertDayOfWeekToChinese(Convert.ToDateTime(hiredate).DayOfWeek.ToString()) : ""
        };
    }
    class RespData
    {
        public bool success { get; set; }
        public string DestinationUserA { get; set; }
        public string cosignusers { get; set; }
        public string hiredatedayofweek { get; set; }
    }
    public object GetDefaultCosignUsers(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cocode = yz.GetString("cocode", "A");
        return new RespData
        {
            success = true,
            //cosignusers = _frmSrv.GetDefaultCosignUsers(cocode)
        };
    }
    public System.Data.DataTable GetDeptList(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cocode = yz.GetString("newcocode");
        return _frmSrv.GetDeptList(cocode);
    }





    //public void GetR2ProvideMaterial(HttpContext context)
    //{
    //    context.Response.ContentType = "text/plain";

    //    DataTable dataTable = _frmSrv.GetR2ProvideMaterial(); // 获取数据，srv 是你的服务对象

    //    if (dataTable.Rows.Count > 0)
    //    {
    //        context.Response.Write("Data binding started.\n");

    //        // 将数据绑定到复选框列表控件
    //        // 这里需要确保你的控件 ID 正确
    //        XCheckBoxList chkPerfBondWarranty = new XCheckBoxList();
    //        chkPerfBondWarranty.DataTextField = "ProvideMaterial"; // 用于显示的字段名
    //        chkPerfBondWarranty.DataValueField = "ProvideMaterialId"; // 用于值的字段名
    //        chkPerfBondWarranty.DataSource = dataTable;
    //        chkPerfBondWarranty.DataBind();

    //        context.Response.Write("Data binding completed.\n");
    //    }
    //    else
    //    {
    //        context.Response.Write("No data available.\n");
    //    }
    //}

    //public bool IsReusable
    //{
    //    get { return false; }
    //}



    public void SetAssistListCache(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var cacheName = yzReq.GetString("cacheName", "");
        var cocode = yzReq.GetString("newcocode");

        //TODO 依照傳遞過來的參數抓出對應的資料
        var dt = _frmSrv.GetEmpnoList(cocode);

        HttpContext.Current.Session[cacheName] = dt;
    }

    public object GetNeedIdValueCache(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var cacheName = yzReq.GetString("cacheName", "");
        var FormNeed = yzReq.GetString("newcocode");

        //TODO 依照傳遞過來的參數抓出對應的資料
        var dt = _frmSrv.GetR3TYPE(FormNeed);
        HttpContext.Current.Session[cacheName] = dt;
        return new FormNeedInfo
        {
            DTRequiredType = dt
        };
    }
    class FormNeedInfo
    {
        //public bool success { get; set; }
        public DataTable DTRequiredType { get; set; }

    }

    public System.Data.DataTable GetFormNeedIdValCache(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var cacheName = yzReq.GetString("cacheName", "");
        var FormNeed = yzReq.GetString("newcocode");

        //TODO 依照傳遞過來的參數抓出對應的資料
        //var dt = _frmSrv.GetEmpnoList(cocode);

        return _frmSrv.GetR3TYPE(FormNeed);

    }


    public object GetR3TYPE(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var hidFormNeedVal = yzReq.GetString("FormNeed");

        //var cocode = yzReq.GetString("cocode");


        return new BookingInfo
        {
            success = true,
            //ddlFormNeed = _frmSrv.GetR3TYPE("1")
            ddlFormNeed = _frmSrv.GetR3TYPE(hidFormNeedVal)


        };
    }
    class BookingInfo
    {
        public bool success { get; set; }
        public DataTable ddlFormNeed { get; set; }

    }

    public void GetDropDownOptions(HttpContext context)
    {
        List<string> inputValues = new List<string>
        {
            "單張DM",
            "型錄(每面)",
            "海報/吊旗",
            // ... 其他值
            "其他"
        };

        //// 將 inputValues 轉換為 JSON 格式
        //string jsonData = Newtonsoft.Json.JsonConvert.SerializeObject(inputValues);

        //context.Response.ContentType = "application/json";
        //context.Response.Write(jsonData);
        //return new ddlInfo
        //{
        //    success = true,
        //    ddlFormNeed = _frmSrv.GetR3TYPE(hidFormNeedVal)

        //};
    }
    //class ddlInfo
    //{
    //    public bool success { get; set; }
    //    public DataTable ddlFormNeed { get; set; }

    //}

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
