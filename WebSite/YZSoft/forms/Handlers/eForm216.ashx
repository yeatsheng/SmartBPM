<%@ WebHandler Language="C#" Class="eForm216" %>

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


public class eForm216 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly IEncryptService _encryptSrv;
    private readonly IConfigService _configSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private readonly ILogService _logSrv;
    private readonly FRM216Service _frmSrv;

    public eForm216()
    {
        _dbSrv = new DbService();
        _encryptSrv = new EncryptService();
        _configSrv = new ConfigService();
        _bpmClientSrv = new BPMClientService();
        _logSrv = new LogService();
        _frmSrv = new FRM216Service(_dbSrv);
    }
    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form216Data>();
        var result = new FRM216DestinationUser();
        var bpStation = GetBPstation();
        result.BpStation = bpStation;

        return new RespData
        {
            success = true,
            DestinationUserD = _frmSrv.GetAllUsersInStationD(formData),
            cosignusers = _frmSrv.GetAllUsersInStationB(formData),
        };
    }

    class RespData
    {
        public bool success { get; set; }
        public string DestinationUserD { get; set; }
        public string cosignusers { get; set; }

    }

    public object GetProdCompanyTOProdDept(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var cacheName = yzReq.GetString("cacheName", "");
        var val = yzReq.GetString("newcocode");
        DataTable prodDeptDataTable = _frmSrv.GetProdDept(val);

        // 将 DataTable 转换为 List
        var prodDeptList = new List<ProdDeptItem>();
        foreach (DataRow row in prodDeptDataTable.Rows)
        {
            prodDeptList.Add(new ProdDeptItem
            {
                StoredValue = row["StoredValue"].ToString(),
                DisplayValue = row["DisplayValue"].ToString()
            });
        }

        return new d1R1Required
        {
            success = true,
            newProdDept = prodDeptList
        };
    }
    class d1R1Required
    {
        public bool success { get; set; }
        public List<ProdDeptItem> newProdDept { get; set; }
    }

    class ProdDeptItem
    {
        public string StoredValue { get; set; }
        public string DisplayValue { get; set; }
    }


}
