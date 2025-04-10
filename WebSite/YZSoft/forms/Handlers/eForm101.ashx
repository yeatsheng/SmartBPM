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
using Topco.WebUserControls.AutoComplete;
using System.Data;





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

    //public object GetDetailVal(HttpContext context)
    //{
    //    var yz = new YZRequest(context);
    //    var ym = yz.GetString("ym", "");
    //    var pCocode = yz.GetString("pCocode", "");

    //    try
    //    {
    //        // 呼叫 service 登入
    //        _frmSrv.SetHttpClientLogin("ap_admin", "ap_admin");

    //        // 呼叫服務取得資料
    //        var dt = _frmSrv.GetReportInformation(ym, pCocode);

    //        if (dt.Rows.Count > 0)
    //        {
    //            return new d1MyReportDetail
    //            {
    //                success = true,
    //                deptabbv = dt.Rows[0]["deptabbv"].ToString(),
    //                deptno = dt.Rows[0]["deptno"].ToString(),
    //                empno = dt.Rows[0]["empno"].ToString(),
    //                empnamec = dt.Rows[0]["empnamec"].ToString(),
    //                less_cnts = dt.Rows[0]["less_cnts"].ToString(),
    //                lacklist = dt.Rows[0]["lacklist"].ToString(),
    //                report_type = dt.Rows[0]["report_type"].ToString(),
    //                //cocode = dt.Rows[0]["cocode"].ToString(),
    //                //ym = dt.Rows[0]["ym"].ToString()
    //            };
    //        }
    //        else
    //        {
    //            return new d1MyReportDetail
    //            {
    //                success = false,
    //                deptabbv = "查無資料"
    //            };
    //        }



    //        //string Deptabbv = _frmSrv.GetReportInformation(ym, pCocode);

    //        //return new d1MyReportDetail
    //        //{
    //        //    success = true,
    //        //    deptabbv = Deptabbv, //00253

    //        //};
    //    }
    //    catch (Exception ex)
    //    {
    //        return new d1MyReportDetail
    //        {
    //            success = false,
    //            deptabbv = "錯誤：" + ex.Message
    //        };
    //    }
    //}


    public object GetDetailVal(HttpContext context)
    {
        var yz = new YZRequest(context);
        var ym = yz.GetString("ym", "");
        var pCocode = yz.GetString("pCocode", "");

        try
        {
            _frmSrv.SetHttpClientLogin("ap_admin", "ap_admin");
            var dt = _frmSrv.GetReportInformation(ym, pCocode);

            if (dt.Rows.Count > 0)
            {
                var detailList = new List<d1MyReportDetail>();

                foreach (DataRow row in dt.Rows)
                {
                    detailList.Add(new d1MyReportDetail
                    {
                        deptabbv = row["deptabbv"].ToString(),
                        deptno = row["deptno"].ToString(),
                        empno = row["empno"].ToString(),
                        empnamec = row["empnamec"].ToString(),
                        less_cnts = row["less_cnts"].ToString(),
                        lacklist = row["lacklist"].ToString(),
                        report_type = row["report_type"].ToString(),
                    });
                }

                return new d1MyReportDetailResult
                {
                    success = true,
                    data = detailList
                };
            }
            else
            {
                return new d1MyReportDetailResult
                {
                    success = false,
                    data = new List<d1MyReportDetail>() // 回傳空清單
                };
            }
        }
        catch (Exception ex)
        {
            return new
            {
                success = false,
                message = "錯誤：" + ex.Message
            };
        }
    }
    public class d1MyReportDetail
    {
        public string deptabbv { get; set; }
        public string deptno { get; set; }
        public string empno { get; set; }
        public string empnamec { get; set; }
        public string less_cnts { get; set; }
        public string lacklist { get; set; }
        public string report_type { get; set; }
    }
    class d1MyReportDetailResult
    {
        public bool success { get; set; }
        public List<d1MyReportDetail> data { get; set; }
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