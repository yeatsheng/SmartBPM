<%@ WebHandler Language="C#" Class="eForm101" %>

using System;
using System.Web;
using Topco.DAL.Services.DB;
using System.Collections.Generic;
using Newtonsoft.Json;
using Topco.DAL.Services.Encrypt;
using System.Linq;
using System.Text;
using Topco.DAL;
using Topco.Utility.Services;
using System.Net;
using System.Net.Http;



public class eForm101 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly IEncryptService _encryptSrv;
    private readonly IConfigService _configSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private readonly ILogService _logSrv;
    private readonly IMsgService _msgSrv;
    private readonly FRM101Service _frmSrv;
    private readonly ProcessService _processSrv;

    public eForm101()
    {
        _dbSrv = new DbService();
        _encryptSrv = new EncryptService();
        _configSrv = new ConfigService();
        _bpmClientSrv = new BPMClientService();
        _logSrv = new LogService();
        _msgSrv = new MsgService();
        _frmSrv = new FRM101Service(_dbSrv);
        _processSrv = new ProcessService();
    }
    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form101Data>();
        var result = new FRM101DestinationUser();
        var bpStation = GetBPstation();
        result.BpStation = bpStation;

        return new RespData
        {
            success = true,
            DestinationUserA = _frmSrv.GetAllUsersInStationA(formData),
            DestinationUserB = _frmSrv.GetAllUsersInStationB(formData),
        };
    }
    class RespData
    {
        public bool success { get; set; }
        public string DestinationUserA { get; set; }
        public string DestinationUserB { get; set; }

    }

    public object GetEmpName(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cacheName = yz.GetString("cacheName", "");
        var val = yz.GetString("newcocode");
        var cocode = yz.GetString("cocode");
        return new d1EmpName
        {
            success = true,
            EmpName = _frmSrv.GetRemitEmpName(val,cocode),
        };
    }
    class d1EmpName
    {
        public bool success { get; set; }
        public string EmpName { get; set; }
    }

    public object GetDeptName(HttpContext context)
    {
        var yz = new YZRequest(context);
        var ym = yz.GetString("ym", "");
        var pCocode = yz.GetString("pCocode", "");

        using (var client = new HttpClient())
        {
            try
            {
                // 呼叫 service 登入
                _frmSrv.SetHttpClientLogin(client, "ap_admin", "ap_admin");

                // 這裡你可以繼續呼叫其他 API，例如查詢部門名稱
                string deptName = _frmSrv.GetRemitDept(ym, pCocode);

                return new d1DeptName
                {
                    success = true,
                    DeptName = deptName
                };
            }
            catch (Exception ex)
            {
                return new d1DeptName
                {
                    success = false,
                    DeptName = "錯誤：" + ex.Message
                };
            }
        }
    }

    class d1DeptName
    {
        public bool success { get; set; }
        public string DeptName { get; set; }
    }

    //public object GetDeptName(HttpContext context)
    //{
    //    var yz = new YZRequest(context);
    //    var cacheName = yz.GetString("cacheName", "");
    //    //var val = yz.GetString("newcocode");
    //    //var cocode = yz.GetString("cocode");
    //    var ym = yz.GetString("ym", "");
    //    var pCocode = yz.GetString("pCocode", "");

    //    return new d1DeptName
    //    {
    //        success = true,
    //        //DeptName = _frmSrv.GetRemitDept(ym,pCocode),
    //        DeptName = _frmSrv.SetHttpClientLogin(ym,pCocode),

    //    };
    //}
    //class d1DeptName
    //{
    //    public bool success { get; set; }
    //    public string DeptName { get; set; }
    //}


    


}