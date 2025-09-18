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


    public object GetAtMonth(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cocode = yz.GetString("cocode", "");
        var year = yz.GetString("year", "");
        var month = yz.GetString("month", "");

        var dt = _frmSrv.GetAtMonth(cocode, year, month);

        if (dt == null || dt.Rows.Count == 0)
        {
            return new { success = false, message = "無資料" };
        }

        // 只需要回傳 IsClose true/false (若要同時回 BeginDate / EndDate 也可保留)
        var list = new List<object>();
        foreach (DataRow row in dt.Rows)
        {
            // IsClose 是 "true" 或 "false"
            bool isCloseBool = string.Equals(row["IsClose"].ToString().Trim(), "true", StringComparison.OrdinalIgnoreCase);

            list.Add(new
            {
                BeginDate = row["BeginDate"],
                EndDate   = row["EndDate"],
                IsClose   = isCloseBool
            });
        }

        return new
        {
            success = true,
            data = list
        };
    }


    public object GetWSMonthlyLeaveDataSummary(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cocode = yz.GetString("cocode", "");
        var year = yz.GetString("year", "");
        var month = yz.GetString("month", "");

        var dt = _frmSrv.GetMonthlyLeaveDataSUM(cocode, year, month);

        if (dt == null || dt.Rows.Count == 0)
        {
            return new { success = false, message = "無資料" };
        }

        var list = new List<object>();


        foreach (DataRow row in dt.Rows)
        {
            if (IsAllZero(row)) continue; // 檢查欄未全部為0即跳過
            // 1取姓名
            string empName = row["EMPNAMEC"].ToString().Trim();

            // 取LastWorkDate
            string lastWorkDate = row["LastWorkDate"].ToString().Trim(); // WebService 回傳值

            string G_DEPTNO = row["G_DEPTNO"].ToString().Trim();
            // 判斷是否為預設在職日「9999-12-31…」
            if (!string.IsNullOrEmpty(lastWorkDate) &&
                !lastWorkDate.StartsWith("12/31/9999"))
            {
                // 把 yyyy-MM-dd 取前 10 碼，再去掉 -
                string yyyymmdd = lastWorkDate.Substring(0, 10).Replace("-", ""); // 20250422
                empName += "(" + yyyymmdd + "離職)";

                //empName += $"({yyyymmdd}離職)";   // 附加標示
            }


            list.Add(new
            {
                deptabbv = row["DEPTABBV"].ToString().Trim(),
                empno = row["EMPNO"].ToString().Trim(),
                empnamec = row["EMPNAMEC"].ToString().Trim(),

                // 非 ABS 開頭：保留原本 Trim()
                abs01 = ToDecimal(row["ABS01"]).ToString("0.00"),
                abs02 = ToDecimal(row["ABS02"]).ToString("0.00"),
                abs18 = ToDecimal(row["ABS18"]).ToString("0.00"),
                abs040 = ToDecimal(row["ABS040"]).ToString("0.00"),

                // ABS 開頭：轉為 Decimal 再 ToString("0.00")
                abs028 = ToDecimal(row["ABS028"]).ToString("0.00"),
                abs048 = ToDecimal(row["ABS048"]).ToString("0.00"),

                // 特殊計算欄位
                abs042 = (
                    ToDecimal(row["ABS042"]) +
                    ToDecimal(row["ABS043"]) +
                    ToDecimal(row["ABS034"]) +
                    ToDecimal(row["ABS035"])
                ).ToString("0.00"),
                //maternityWithoutSalary = (
                //    ToDecimal(row["ABS042"]) +
                //    ToDecimal(row["ABS043"]) +
                //    ToDecimal(row["ABS034"]) +
                //    ToDecimal(row["ABS035"])
                //).ToString("0.00"),

                // 其餘 ABS 開頭照改
                abs07 = ToDecimal(row["ABS07"]).ToString("0.00"),
                abs057 = ToDecimal(row["ABS057"]).ToString("0.00"),
                abs058 = ToDecimal(row["ABS058"]).ToString("0.00"),
                abs059 = ToDecimal(row["ABS059"]).ToString("0.00"),
                abs061 = ToDecimal(row["ABS061"]).ToString("0.00"),
                abs098 = ToDecimal(row["ABS098"]).ToString("0.00"),
                abs03 = ToDecimal(row["ABS03"]).ToString("0.00"),
                abs04 = ToDecimal(row["ABS04"]).ToString("0.00"),
                abs19 = ToDecimal(row["ABS19"]).ToString("0.00"),
                abs041 = ToDecimal(row["ABS041"]).ToString("0.00"),

                //// 特殊合計欄位
                //abs08 = (
                //    ToDecimal(row["ABS11"]) +
                //    ToDecimal(row["ABS037"]) +
                //    ToDecimal(row["ABS038"]) +
                //    ToDecimal(row["ABS039"])
                //).ToString("0.00"),
                abs08 = ToDecimal(row["ABS08"]).ToString("0.00"),//特休


                // 加入新增欄位（也都是 ToDecimal）
                abs024 = ToDecimal(row["ABS024"]).ToString("0.00"),
                //abs11 = ToDecimal(row["ABS11"]).ToString("0.00"),
                abs11 = (
                    ToDecimal(row["ABS11"]) +
                    ToDecimal(row["ABS037"]) +
                    ToDecimal(row["ABS038"]) +
                    ToDecimal(row["ABS039"])
                ).ToString("0.00"), //喪假

                abs09 = ToDecimal(row["ABS09"]).ToString("0.00"),
                abs10 = ToDecimal(row["ABS10"]).ToString("0.00"),
                abs033 = ToDecimal(row["ABS033"]).ToString("0.00"),
                abs029 = ToDecimal(row["ABS029"]).ToString("0.00"),
                abs12 = ToDecimal(row["ABS12"]).ToString("0.00"),
                abs032 = ToDecimal(row["ABS032"]).ToString("0.00"),
                abs026 = ToDecimal(row["ABS026"]).ToString("0.00"),
                abs049 = ToDecimal(row["ABS049"]).ToString("0.00"),

                abs05 = ToDecimal(row["ABS05"]).ToString("0.00"),
                abs06 = ToDecimal(row["ABS06"]).ToString("0.00"),
                abs14 = ToDecimal(row["ABS14"]).ToString("0.00"),
                abs15 = ToDecimal(row["ABS15"]).ToString("0.00"),
                abs16 = ToDecimal(row["ABS16"]).ToString("0.00"),
                abs050 = ToDecimal(row["ABS050"]).ToString("0.00"),
                abs051 = ToDecimal(row["ABS051"]).ToString("0.00"),
                abs044 = ToDecimal(row["ABS044"]).ToString("0.00"),
                abs045 = ToDecimal(row["ABS045"]).ToString("0.00"),
                abs046 = ToDecimal(row["ABS046"]).ToString("0.00"),
                //abs047 = ToDecimal(row["ABS047"]).ToString("0.00")
                abs047= "0.00",
                abs036 = ToDecimal(row["ABS036"]).ToString("0.00"),

                new_pay_hrs = ToDecimal(row["NEW_PAY_HRS"]).ToString("0.00"),
                ottype4_abs014 = ToDecimal(row["OTTYPE4_ABS014"]).ToString("0.00"),
                ottype4_abs015 = ToDecimal(row["OTTYPE4_ABS015"]).ToString("0.00"),
                ottype4_abs016 = ToDecimal(row["OTTYPE4_ABS016"]).ToString("0.00"),
                ottype4_abs052 = ToDecimal(row["OTTYPE4_ABS052"]).ToString("0.00"),
                ottype4_abs053 = ToDecimal(row["OTTYPE4_ABS053"]).ToString("0.00"),
                ottype4_abs044 = ToDecimal(row["OTTYPE4_ABS044"]).ToString("0.00"),
                ottype4_abs045 = ToDecimal(row["OTTYPE4_ABS045"]).ToString("0.00"),
                ottype4_abs046 = ToDecimal(row["OTTYPE4_ABS046"]).ToString("0.00"),
                //ottype4_abs047 = ToDecimal(row["OTTYPE4_ABS047"]).ToString("0.00"),
                ottype4_abs047 = "0.00",

                deptno = row["DEPTNO"].ToString().Trim(),
                dutyno = row["DUTYNO"].ToString().Trim(),
                dclass = row["DCLASS"].ToString().Trim(),
                dlevel = row["DLEVEL"].ToString().Trim(),
                signcode = row["SIGNCODE"].ToString().Trim(),
                fullabs = row["FULLABS"].ToString().Trim(),
                gender = row["GENDER"].ToString().Trim(),
                educode = row["EDUCODE"].ToString().Trim(),
                workyears = row["WORKYEARS"].ToString().Trim(),
                location = row["LOCATION"].ToString().Trim(),
                io = row["IO"].ToString().Trim(),
                //ym = row["YM"].ToString().Trim(),
                lastWorkDate = row["LastWorkDate"].ToString().Trim(),
                g_deptno = row["G_DEPTNO"].ToString().Trim(),


                ABS043 = ToDecimal(row["ABS043"]).ToString("0.00"),
                ABS034 = ToDecimal(row["ABS034"]).ToString("0.00"),
                ABS035 = ToDecimal(row["ABS035"]).ToString("0.00"),
                ABS037 = ToDecimal(row["ABS037"]).ToString("0.00"),
                ABS038 = ToDecimal(row["ABS038"]).ToString("0.00"),
                ABS039 = ToDecimal(row["ABS039"]).ToString("0.00"),
            });
        }

        return new
        {
            success = true,
            data = list
        };
    }

    // 🔹 加在 class 裡（和 GetWSMonthlyLeaveDataSummary 同層）
    private bool IsAllZero(DataRow row)
    {
        string[] valueCols = new[]{
            "ABS01","ABS02","ABS18","ABS040","ABS028","ABS048",
            "ABS042","ABS043","ABS08","ABS034","ABS035","ABS07","ABS057",
            "ABS058","ABS059","ABS061","ABS098","ABS03","ABS04",
            "ABS19","ABS041","ABS11","ABS037","ABS038","ABS039",
            "ABS024","ABS09","ABS10","ABS033","ABS029","ABS12",
            "ABS032","ABS026","ABS049","ABS05","ABS06","ABS14",
            "ABS15","ABS16","ABS050","ABS051","ABS044","ABS045",
            "ABS046","ABS036","NEW_PAY_HRS","OTTYPE4_ABS014",
            "OTTYPE4_ABS015","OTTYPE4_ABS016","OTTYPE4_ABS052",
            "OTTYPE4_ABS053","OTTYPE4_ABS044","OTTYPE4_ABS045",
            "OTTYPE4_ABS046"
        };//ABS047、OTTYPE4_ABS047

        foreach (string col in valueCols)
        {
            if (ToDecimal(row[col]) != 0)
                return false;
        }

        return true;
    }
    private static decimal ToDecimal(object obj)
    {
        if (obj == DBNull.Value || obj == null)
            return 0m;

        decimal val = 0m;
        decimal.TryParse(obj.ToString(), out val);
        return val;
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
    public object FinishHandle(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form135Data>();
        var result = new FRM135DestinationUser();
        //result.DestinationFinish=_frmSrv.SetDataStationFinish(formData);
        DataTable dt = _frmSrv.FinishDHR211(formData);

        return dt;
    }



}