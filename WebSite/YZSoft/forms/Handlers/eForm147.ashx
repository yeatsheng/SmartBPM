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
            DestinationUserE = _frmSrv.GetAllUsersInStationE(formData),
        };
    }
    class RespData
    {
        public bool success { get; set; }
        public string DestinationUserA { get; set; }
        public string DestinationUserE { get; set; }
    }

    public System.Data.DataTable GetDeptList(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cocode = yz.GetString("newcocode");
        return _frmSrv.GetDeptList(cocode);
    }

    //d1抓需求
    public object GetAddRow(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form147Data>();
        //var hiredate = formData.FRM147.HireDate;
        var FormNeedId = formData.FRM147.FormNeedId;
        var FormNeedVal = formData.FRM147.FormNeed;

        return new d1NeedData
        {
            success = true,
            FormNeedId = FormNeedId,
        };
    }
    class d1NeedData
    {
        public bool success { get; set; }
        public string FormNeedId { get; set; }

    }
    //草稿抓r3表中文
    public object GetR3draft(HttpContext context)
    {
        //var yzReq = new YZRequest(context);
        //var cacheName = yzReq.GetString("cacheName", "");
        //var FormNeed = yzReq.GetString("newcocode");

        //return _frmSrv.GetDraft_R3(FormNeed);

        var yz = new YZRequest(context);
        var cacheName = yz.GetString("cacheName", "");
        var val = yz.GetString("newcocode");
        return new d1R3Required
        {
            success = true,
            Draft_R3 = _frmSrv.GetDraft_R3(val),
        };
    }
    class d1R3Required
    {
        public bool success { get; set; }
        //public string DestinationUserA { get; set; }
        //public string cosignusers { get; set; }
        public string Draft_R3 { get; set; }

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

    //public object GetNeedIdValueCache(HttpContext context)
    //{
    //    var yzReq = new YZRequest(context);
    //    var cacheName = yzReq.GetString("cacheName", "");
    //    var FormNeed = yzReq.GetString("newcocode");

    //    //TODO 依照傳遞過來的參數抓出對應的資料
    //    var dt = _frmSrv.GetR3TYPE(FormNeed);
    //    HttpContext.Current.Session[cacheName] = dt;
    //    return new FormNeedInfo
    //    {
    //        DTRequiredType = dt
    //    };
    //}
    //class FormNeedInfo
    //{
    //    //public bool success { get; set; }
    //    public DataTable DTRequiredType { get; set; }

    //}


    //public object GetCategoryIDR1DTValueCache(HttpContext context)
    //{
    //    var yzReq = new YZRequest(context);
    //    var cacheName = yzReq.GetString("cacheName", "");
    //    var FormNeed = yzReq.GetString("newcocode");

    //    //TODO 依照傳遞過來的參數抓出對應的資料
    //    var dt = _frmSrv.GetR1TYPE(FormNeed);
    //    HttpContext.Current.Session[cacheName] = dt;
    //    return new CategoryIDInfo
    //    {
    //        DTCategoryID = dt
    //    };
    //}
    //class CategoryIDInfo
    //{
    //    //public bool success { get; set; }
    //    public DataTable DTCategoryID { get; set; }

    //}
    public System.Data.DataTable GetFormNeedIdValCache(HttpContext context)
    {
        //ddlCategoryID的onclick使用，點選後充新撈取後面[設計、攝影項目]
        var yzReq = new YZRequest(context);
        var cacheName = yzReq.GetString("cacheName", "");
        var FormNeed = yzReq.GetString("newcocode");

        return _frmSrv.GetR3TYPE(FormNeed);

    }
    //public System.Data.DataTable rblFormNeedIdonclickUSE(HttpContext context)
    //{
    //    //ddlCategoryID的onclick使用，點選後充新撈取後面[設計、攝影項目]
    //    var yzReq = new YZRequest(context);
    //    //var cacheName = yzReq.GetString("cacheName", "");
    //    var val = yzReq.GetString("newcocode");

    //    //TODO 依照傳遞過來的參數抓出對應的資料
    //    //var dt = _frmSrv.GetEmpnoList(cocode);

    //    //return _frmSrv.GetR1TYPE(val);
    //    return _frmSrv.Get147r1(val);
    //}

    public object rblFormNeedIdonclickUSE(HttpContext context)
    {

        var yzReq = new YZRequest(context);
        var cacheName = yzReq.GetString("cacheName", "");
        var val = yzReq.GetString("newcocode");
        //return _frmSrv.Get147r1(val);
        return _frmSrv.GetR1TYPE(val);

    }
    public object GetDraftR1(HttpContext context)
    {

        var yzReq = new YZRequest(context);
        var cacheName = yzReq.GetString("cacheName", "");
        var val = yzReq.GetString("newcocode");
        //return _frmSrv.Get147r1(val);
        return _frmSrv.GetDraftR1(val);

    }

    //改
    public object GetR1draft(HttpContext context)
    {

        var yzReq = new YZRequest(context);
        //var cacheName = yzReq.GetString("cacheName", "");
        var val = yzReq.GetString("newcocode");
        //var val = yzReq.GetString("val", "");
        return new d1R1Required
        {
            success = true,
            Draft_R1 = _frmSrv.GetDraft_R1(val)
        };
    }
    class d1R1Required
    {
        public bool success { get; set; }
        public string Draft_R1 { get; set; }

    }




}
