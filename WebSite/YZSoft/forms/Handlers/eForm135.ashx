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
        };
    }
    class RespData
    {
        public bool success { get; set; }
        public string DestinationUserA { get; set; }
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

                // 非 ABS 開頭：保留原本 Trim()
                abs01 = ToDecimal(row["ABS01"]).ToString("0.00"),
                abs02 = ToDecimal(row["ABS02"]).ToString("0.00"),
                abs18 = ToDecimal(row["ABS18"]).ToString("0.00"),
                abs040 = ToDecimal(row["ABS040"]).ToString("0.00"),

                // ABS 開頭：轉為 Decimal 再 ToString("0.00")
                abs028 = ToDecimal(row["ABS028"]).ToString("0.00"),
                abs048 = ToDecimal(row["ABS048"]).ToString("0.00"),

                // 特殊計算欄位
                maternityWithoutSalary = (
                    ToDecimal(row["ABS042"]) +
                    ToDecimal(row["ABS043"]) +
                    ToDecimal(row["ABS034"]) +
                    ToDecimal(row["ABS035"])
                ).ToString("0.00"),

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

                // 特殊合計欄位
                abs08 = (
                    ToDecimal(row["ABS11"]) +
                    ToDecimal(row["ABS037"]) +
                    ToDecimal(row["ABS038"]) +
                    ToDecimal(row["ABS039"])
                ).ToString("0.00"),

                // 加入新增欄位（也都是 ToDecimal）
                abs024 = ToDecimal(row["ABS024"]).ToString("0.00"),
                abs11 = ToDecimal(row["ABS11"]).ToString("0.00"),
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

            });


            //list.Add(new
            //{
            //    deptabbv = row["DEPTABBV"].ToString().Trim(),
            //    empno = row["EMPNO"].ToString().Trim(),
            //    empnamec = row["EMPNAMEC"].ToString().Trim(),
            //    abs01 = row["ABS01"].ToString().Trim(),
            //    abs02 = row["ABS02"].ToString().Trim(),
            //    abs18 = row["ABS18"].ToString().Trim(),
            //    abs040 = row["ABS040"].ToString().Trim(),
            //    abs028 = row["ABS028"].ToString().Trim(),
            //    abs048 = row["ABS048"].ToString().Trim(),
            //    // MaternityWithoutSalary 是合計：abs042 + abs043 + abs034 + abs035
            //    maternityWithoutSalary = (
            //        ToDecimal(row["ABS042"]) +
            //        ToDecimal(row["ABS043"]) +
            //        ToDecimal(row["ABS034"]) +
            //        ToDecimal(row["ABS035"])
            //    ).ToString("0.##"),
            //    abs07 = row["ABS07"].ToString().Trim(),
            //    abs057 = row["ABS057"].ToString().Trim(),
            //    abs058 = row["ABS058"].ToString().Trim(),
            //    abs059 = row["ABS059"].ToString().Trim(),
            //    abs061 = row["ABS061"].ToString().Trim(),
            //    abs098 = row["ABS098"].ToString().Trim(),
            //    abs03 = row["ABS03"].ToString().Trim(),
            //    abs04 = row["ABS04"].ToString().Trim(),
            //    abs19 = row["ABS19"].ToString().Trim(),
            //    abs041 = row["ABS041"].ToString().Trim(),



            //    abs08 = (
            //        ToDecimal(row["ABS11"]) +
            //        ToDecimal(row["ABS037"]) +
            //        ToDecimal(row["ABS038"]) +
            //        ToDecimal(row["ABS039"])
            //    ).ToString("0.##"),
            //    abs024 = row["ABS024"].ToString().Trim(),
            //    abs11 = row["ABS11"].ToString().Trim(),
            //    abs09 = row["ABS09"].ToString().Trim(),
            //    abs10 = row["ABS10"].ToString().Trim(),
            //    abs033 = row["ABS033"].ToString().Trim(),
            //    abs029 = row["ABS029"].ToString().Trim(),
            //    abs12 = row["ABS12"].ToString().Trim(),
            //    abs032 = row["ABS032"].ToString().Trim(),
            //    abs026 = row["ABS026"].ToString().Trim(),
            //    abs049 = row["ABS049"].ToString().Trim()
            //});
        }

        return new
        {
            success = true,
            data = list
        };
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



            DataTable dt = _frmSrv.SetDataStationFinish(formData);
            return dt;

        //return result;
    }

}