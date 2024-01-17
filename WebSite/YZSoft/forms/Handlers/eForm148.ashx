<%@ WebHandler Language="C#" Class="eForm148" %>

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


public class eForm148 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly IEncryptService _encryptSrv;
    private readonly IConfigService _configSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private readonly ILogService _logSrv;
    private readonly FRM148Service _frmSrv;

    public eForm148()
    {
        _dbSrv = new DbService();
        _encryptSrv = new EncryptService();
        _configSrv = new ConfigService();
        _bpmClientSrv = new BPMClientService();
        _logSrv = new LogService();
        _frmSrv = new FRM148Service(_dbSrv);
    }
    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form148Data>();
        var result = new FRM148DestinationUser();
        var bpStation = GetBPstation();
        switch (bpStation)
        {
            case "":
                result.DestinationUserP = _frmSrv.GetAllUsersInStationP(formData, LoginUser);
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData, LoginUser);
                break;
            case "A":
                result.DestinationUserP = _frmSrv.GetAllUsersInStationP(formData, LoginUser);
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData, LoginUser);
                break;
            case "P":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData, LoginUser);
                break;

            case "F":
                break;
            case "Finish":
                break;
        }

        return result;
    }

    //public object DoTransaction(HttpContext context)
    //{
    //    var yzReq = new YZRequest(context);
    //    var formData = yzReq.GetFromPostData<Form148Data>();
    //    //var hiredate = formData.FRM147.HireDate;
    //    return new RespData
    //    {
    //        success = true,
    //        DestinationUserA = _frmSrv.GetAllUsersInStationA(formData),
    //        DestinationUserD = _frmSrv.GetAllUsersInStationD(formData, LoginUser),
    //        DestinationUserP = _frmSrv.GetAllUsersInStationP(formData, LoginUser),

    //    };

    //}
    //class RespData
    //{
    //    public bool success { get; set; }
    //    public string DestinationUserA { get; set; }
    //    public string DestinationUserD { get; set; }
    //    public string DestinationUserP { get; set; }
    //}

    //public object DoTransaction(HttpContext context)
    //{
    //    var yzReq = new YZRequest(context);
    //    var formData = yzReq.GetFromPostData<Form148Data>();
    //    var result = new RespData { success = true };

    //    var bpStation = GetBPstation();

    //    switch (bpStation)
    //    {
    //        case "":
    //        case "A":
    //        case "P":
    //            result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
    //            result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData, LoginUser);
    //            result.DestinationUserP = _frmSrv.GetAllUsersInStationP(formData, LoginUser);
    //            break;

    //        case "F":
    //        case "Finish":
    //            // Handle cases where bpStation is "F" or "Finish"
    //            // You can add specific logic for these cases if needed
    //            break;
    //    }

    //    return result;
    //}

    //class RespData
    //{
    //    public bool success { get; set; }
    //    public string DestinationUserA { get; set; }
    //    public string DestinationUserD { get; set; }
    //    public string DestinationUserP { get; set; }
    //}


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





    //public System.Data.DataTable GetFormNeedIdValCache(HttpContext context)
    //{
    //    //ddlCategoryID的onclick使用，點選後充新撈取後面[設計、攝影項目]
    //    var yzReq = new YZRequest(context);
    //    var cacheName = yzReq.GetString("cacheName", "");
    //    var FormNeed = yzReq.GetString("newcocode");

    //    return _frmSrv.GetR3TYPE(FormNeed);

    //}

    //public object rblFormNeedIdonclickUSE(HttpContext context)
    //{
    //    var yzReq = new YZRequest(context);
    //    var cacheName = yzReq.GetString("cacheName", "");
    //    var val = yzReq.GetString("newcocode");
    //    //return _frmSrv.Get147r1(val);
    //    return _frmSrv.GetR1TYPE(val);
    //}

    //public object GetCategory(HttpContext context)
    //{
    //    var yzReq = new YZRequest(context);
    //    var cacheName = yzReq.GetString("cacheName", "");
    //    var val = yzReq.GetString("newcocode", "");

    //    return new CategoryData
    //    {
    //        success = true,
    //        Category = _frmSrv.GetDraft_R1(val),
    //    };
    //}
    //class CategoryData
    //{
    //    public bool success { get; set; }
    //    public string Category { get; set; }
    //}

    //public object GetRequiredType(HttpContext context)
    //{
    //    var yzReq = new YZRequest(context);
    //    var cacheName = yzReq.GetString("cacheName", "");
    //    var val = yzReq.GetString("newcocode","");
    //    return new RequiredTypeData
    //    {
    //        success = true,
    //        RequiredType = _frmSrv.GetDraft_R3(val),
    //    };
    //}
    //class RequiredTypeData
    //{
    //    public bool success { get; set; }
    //    public string RequiredType { get; set; }
    //}
}
