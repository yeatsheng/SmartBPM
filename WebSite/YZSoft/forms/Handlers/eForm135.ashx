<%@ WebHandler Language="C#" Class="eForm135" %>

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
using Topco.WebUserControls.AutoComplete;
using System.Data;





public class eForm135 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly IEncryptService _encryptSrv;
    private readonly IConfigService _configSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private readonly ILogService _logSrv;
    private readonly IMsgService _msgSrv;
    private readonly FRM135Service _frmSrv;
    private readonly ProcessService _processSrv;

    public eForm135()
    {
        _dbSrv = new DbService();
        _encryptSrv = new EncryptService();
        _configSrv = new ConfigService();
        _bpmClientSrv = new BPMClientService();
        _logSrv = new LogService();
        _msgSrv = new MsgService();
        _frmSrv = new FRM135Service(_dbSrv);
        _processSrv = new ProcessService();
    }
    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form135Data>();
        var result = new FRM135DestinationUser();
        var bpStation = GetBPstation();
        result.BpStation = bpStation;

        return new RespData
        {
            success = true,
            DestinationUserD = _frmSrv.GetAllUsersInStationD(formData),
        };
    }
    class RespData
    {
        public bool success { get; set; }
        public string DestinationUserD { get; set; }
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
    public object GetworkingAgeBeginDate(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cocode = yz.GetString("cocode", "");
        var year = yz.GetString("year", "");
        var month = yz.GetString("month", "");

        var dt = _frmSrv.GetEmployType(cocode, year, month);

        if (dt == null || dt.Rows.Count == 0)
        {
            return new { success = false, message = "無資料" };
        }

        var list = new List<object>();

        foreach (DataRow row in dt.Rows)
        {
            list.Add(new
            {
                deptabbv = row["DEPTABBV"].ToString().Trim(),
                empno = row["EMPNO"].ToString().Trim(),
                empnamec = row["EMPNAMEC"].ToString().Trim(),
                abs01 = row["ABS01"].ToString().Trim(),
                abs02 = row["ABS02"].ToString().Trim(),
                abs18 = row["ABS18"].ToString().Trim(),
                abs040 = row["ABS040"].ToString().Trim(),


abs028 = row["ABS028"].ToString().Trim(),
abs048 = row["ABS048"].ToString().Trim(),
// MaternityWithoutSalary 是合計：abs042 + abs043 + abs034 + abs035
maternityWithoutSalary = (
    ToDecimal(row["ABS042"]) +
    ToDecimal(row["ABS043"]) +
    ToDecimal(row["ABS034"]) +
    ToDecimal(row["ABS035"])
).ToString("0.##"),
abs07 = row["ABS07"].ToString().Trim(),
abs057 = row["ABS057"].ToString().Trim(),
abs058 = row["ABS058"].ToString().Trim(),
abs059 = row["ABS059"].ToString().Trim(),
abs061 = row["ABS061"].ToString().Trim(),
abs098 = row["ABS098"].ToString().Trim(),
abs03 = row["ABS03"].ToString().Trim(),
abs04 = row["ABS04"].ToString().Trim(),
abs19 = row["ABS19"].ToString().Trim()



            });
        }

        return new
        {
            success = true,
            data = list
        };
    }

    private decimal ToDecimal(object value)
    {
        if (value == null || value == DBNull.Value) return 0;
        decimal result;
        return decimal.TryParse(value.ToString(), out result) ? result : 0;
    }


    //範例
    public object GetLeader(HttpContext context)
    {
        var yz = new YZRequest(context);
        var Cocode = yz.GetString("CoCode");
        var Deptno = yz.GetString("DeptNo");
        var RespData = new RespData22();

        //GetReportInformation =>改成DATATABLE

        var dt = _frmSrv.GetDeptnoDataTable(Cocode,Deptno);
        return new RespData22
        {
            success = true,
            leader = dt.Rows[0]["LEADER"].ToString(),
            leadername = dt.Rows[0]["EMPNAMEC"].ToString()
        };
    }
    class RespData22{
        public bool success { get; set; }
        public string cocode { get; set; }
        public string coabbv { get; set; }
        public string deptno { get; set; }
        public string deptabbv { get; set; }
        public string duty { get; set; }
        public string dclass { get; set; }
        public string dclassname { get; set; }
        public string leader { get; set; }
        public string leadername { get; set; }
        public string jobtype { get; set; }
        public string jobtypename { get; set; }
    }




}