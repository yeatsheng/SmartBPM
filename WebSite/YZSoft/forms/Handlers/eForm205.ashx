<%@ WebHandler Language="C#" Class="eForm205" %>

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

public class eForm205 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly IEncryptService _encryptSrv;
    private readonly IConfigService _configSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private readonly ILogService _logSrv;
    private readonly FRM205Service _frmSrv;

    public eForm205()
    {
        _dbSrv = new DbService();
        _encryptSrv = new EncryptService();
        _configSrv = new ConfigService();
        _bpmClientSrv = new BPMClientService();
        _logSrv = new LogService();
        _frmSrv = new FRM205Service(_dbSrv);
    }
    public object GetDefaultCosignUsers(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cocode = yz.GetString("CoCode");
        var dfCosignUsers = "";
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = @"select distinct EmpNo, EmpName from FRM205_R2 where Cocode in (@cocode, '*')";
            var sqlParams = new
            {
                cocode = cocode
            };
            IEnumerable<CosignUser> cosignUsers = ee.Query<CosignUser>(sql, sqlParams);
            List<string> lstUsers = new List<string>();
            foreach (var cosignUser in cosignUsers)
            {
                lstUsers.Add(cosignUser.EmpNo);
            }
            dfCosignUsers = "'" + string.Join(",", lstUsers) + "'";
        }
        return new RespData
        {
            success = true,
            cosignusers = dfCosignUsers
        };
    }
    class RespData
    {
        public bool success { get; set; }
        public string cosignusers { get; set; }
    }

    public void SetAssistListCache(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var cacheName = yzReq.GetString("cacheName", "");
        var cocode = yzReq.GetString("CoCode", "A");

        //TODO 依照傳遞過來的參數抓出對應的資料
        var dt = new System.Data.DataTable();
        dt.Columns.Add("deptname", typeof(string));
        dt.Columns.Add("empno", typeof(int));
        dt.Columns.Add("empnamec", typeof(string));
        dt.Rows.Add("Sales", 1, "John");
        dt.Rows.Add("Marketing", 2, "Jane");

        HttpContext.Current.Session[cacheName] = dt;
    }
}
