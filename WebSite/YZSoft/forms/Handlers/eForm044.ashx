<%@ WebHandler Language="C#" Class="eForm044" %>

using System;
using System.Web;
using Topco.DAL.Services.DB;
using System.Collections.Generic;
using Newtonsoft.Json;
using Topco.DAL.Services.Encrypt;
using System.Linq;
using System.Text;
using Topco.DAL;

using System.IO;
using System.Web.UI;
using System.Web.SessionState;

using Topco.Utility.Services;
using System.Data; // 必須包含，否則 DataRow 和 DataTable 無法使用
//using System.Data.DataSetExtensions; // 必須包含，否則 AsEnumerable 無法使用（如果有用 LINQ 查詢）
//using System.Linq; // 如果有用 LINQ 方法，需包含此命名空間


public class eForm044 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly IEncryptService _encryptSrv;
    private readonly IConfigService _configSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private readonly ILogService _logSrv;
    private readonly FRM044Service _frmSrv;

    public eForm044()
    {
        _dbSrv = new DbService();
        _encryptSrv = new EncryptService();
        _configSrv = new ConfigService();
        _bpmClientSrv = new BPMClientService();
        _logSrv = new LogService();
        _frmSrv = new FRM044Service(_dbSrv);
    }
    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form044Data>();
        var result = new FRM044DestinationUser();
        //var StationD = !string.IsNullOrEmpty( _frmSrv.GetAllUsersInStationD(formData, LoginUser)) ?  _frmSrv.GetAllUsersInStationD(formData, LoginUser) : ""; //階層主管關卡簽核人
        //var UserD = StationD.Split(';').ToList();
        //var LastUserD = _frmSrv.GetIsReportTo(formData, LoginUser) == "1" ? UserD[UserD.Count - 1] : null; //取得階層主管關卡最後一位簽核人

        switch (GetBPstation())
        {

            default:
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);

                break;
        }

        return result;
    }

    //public object DoTransaction(HttpContext context)
    //{
    //    var yzReq = new YZRequest(context);
    //    var formData = yzReq.GetFromPostData<Form044Data>();
    //    var result = new FRM044DestinationUser();
    //    var bpStation = GetBPstation();
    //    result.BpStation = bpStation;

    //    return new RespData
    //    {
    //        success = true,
    //        DestinationUserA = _frmSrv.GetAllUsersInStationA(formData),
    //        //cosignusers = _frmSrv.GetAllUsersInStationB(formData),
    //    };
    //}
    //class RespData
    //{
    //    public bool success { get; set; }
    //    public string DestinationUserA { get; set; }
    //    //public string cosignusers { get; set; }

    //}

    //public object GetEmpData(HttpContext context)
    //{
    //    var yz = new YZRequest(context);
    //    var Cocode = yz.GetString("CoCode");
    //    var Empno = yz.GetString("EmpNo");
    //    var RespData = new RespData();

    //    var UserInfo_dt = _frmSrv.BindEmployee(Cocode,Empno);
    //    return new RespData
    //    {
    //        success = true,
    //        cocode = UserInfo_dt.Rows[0]["COCODE"].ToString(),
    //        coabbv = _frmSrv.GetCocodeDataTable(UserInfo_dt.Rows[0]["COCODE"].ToString()).Rows[0]["COABBV"].ToString(),
    //        //deptno = UserInfo_dt.Rows[0]["DEPTNO"].ToString(),
    //        //deptabbv = UserInfo_dt.Rows[0]["DEPTABBV"].ToString(),
    //        //duty = UserInfo_dt.Rows[0]["DutyScript"].ToString(),
    //        //dclass=UserInfo_dt.Rows[0]["DCLASS"].ToString(),
    //        ////dclassname = PageLangs.Get("eform049_DCLASS" + UserInfo_dt.Rows[0]["DCLASS"].ToString(), _frmSrv.GetDClassNamec(Convert.ToInt32(UserInfo_dt.Rows[0]["DCLASS"].ToString())) + "職等"),
    //        //leader = UserInfo_dt.Rows[0]["LEADER"].ToString(),
    //        //leadername = !string.IsNullOrEmpty(UserInfo_dt.Rows[0]["LEADER"].ToString()) ? _frmSrv.GetEmpName(UserInfo_dt.Rows[0]["COCODE"].ToString(), UserInfo_dt.Rows[0]["LEADER"].ToString()) : "",
    //        //jobtype = UserInfo_dt.Rows[0]["Job_Type"].ToString(),
    //        //jobtypename = PageLangs.Get("eform049_JOBTYPE" + UserInfo_dt.Rows[0]["Job_Type"].ToString(), _frmSrv.GetJobTypeNamec(Convert.ToInt32(UserInfo_dt.Rows[0]["Job_Type"].ToString())))
    //    };
    //}

    //取得公司別
    public object GetCOABBV(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var cocode = yzReq.GetString("COCODE");

        // 使用 service 方法取得 DataTable
        var dataTable = _frmSrv.GetCocodeDataTable(cocode);

        // 確認 DataTable 中是否有資料並取出 COABBV 欄位的值
        string coabbv = string.Empty;
        if (dataTable.Rows.Count > 0)
        {
            coabbv = dataTable.Rows[0]["COABBV"].ToString();
        }

        return new BookingInfo
        {
            success = true,
            COABBV = coabbv
        };
    }

    class BookingInfo
    {
        public bool success { get; set; }
        public string COABBV { get; set; }
    }
    //取得復職職務類別
    public object GetBackDutyType(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var cocode = yzReq.GetString("COCODE");
        var dutyno = yzReq.GetString("DUTYNO");

        // 使用 service 方法取得 DataTable
        var dataTable = _frmSrv.GetBackBackDutyTypeDT(cocode, dutyno); //duty_type

        if (dataTable.Rows.Count > 0)
        {
            var result = new List<object>();

            foreach (DataRow row in dataTable.Rows)
            {
                result.Add(new
                {
                    DUTY_TYPE = row["DUTY_TYPE"].ToString(),

                });
            }

            return new
            {
                success = true,
                data = result
            };
        }
        else
        {
            return new
            {
                success = false,
                message = "沒有資料"
            };
        }

    }

    //取得復職職稱
    public object GetBackDutyNo(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var cocode = yzReq.GetString("COCODE");
        var duty_type = yzReq.GetString("duty_type");

        // 使用 service 方法取得 DataTable
        var dataTable = _frmSrv.GetBackDutyNoDataTable(cocode, duty_type); //duty_type

        if (dataTable.Rows.Count > 0)
        {
            var result = new List<object>();

            foreach (DataRow row in dataTable.Rows)
            {
                result.Add(new
                {
                    DUTYNO = row["DUTYNO"].ToString(),
                    DUTYNAME = row["DUTYNAME"].ToString(),
                    NEWTYPE = row["NEWTYPE"].ToString()
                });
            }

            return new
            {
                success = true,
                data = result
            };
        }
        else
        {
            return new
            {
                success = false,
                message = "沒有資料"
            };
        }

    }

    //取得復職職等
    public object GetBackDClass(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var cocode = yzReq.GetString("COCODE");
        var dutyno = yzReq.GetString("DUTYNO");
        // 使用 service 方法取得 DataTable
        var dataTable = _frmSrv.GetBackDClassDataTable(cocode,dutyno);

        // 確認 DataTable 中是否有資料並取出 COABBV 欄位的值
        string RANK = string.Empty;
        if (dataTable.Rows.Count > 0)
        {
            RANK = dataTable.Rows[0]["RANK"].ToString();
        }

        return new BackDClassInfo
        {
            success = true,
            RANK = RANK
        };
    }

    class BackDClassInfo
    {
        public bool success { get; set; }
        public string RANK { get; set; }
    }

    public object GetEligibleEmpNo(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cocode = yz.GetString("cocode");
        var empno = yz.GetString("empno");
        string existenceResult = _frmSrv.GetIsEligibleEmpNo(empno, cocode);

        return new
        {
            success = true,
            result = existenceResult, // "Y" 或 "N"
        };
    }

    //public object GetBackDutyNo(HttpContext context)
    //{
    //    var yzReq = new YZRequest(context);
    //    var cocode = yzReq.GetString("COCODE");
    //    var isactive = yzReq.GetString("isactive");
    //    // 使用 service 方法取得 DataTable
    //    var dataTable = _frmSrv.GetBackDutyNoDataTable(cocode,isactive);

    //    // 確認 DataTable 中是否有資料並取出 dutyno 欄位的值
    //    string dutyno = string.Empty;
    //        string dutyname = string.Empty;
    //    if (dataTable.Rows.Count > 0)
    //    {
    //        dutyno = dataTable.Rows[0]["DUTYNO"].ToString();
    //            dutyname = dataTable.Rows[0]["DUTYNAME"].ToString();
    //    }

    //    return new dutynoInfo
    //    {
    //        success = true,
    //        DUTYNO = dutyno,
    //        DUTYNAME = dutyname
    //    };
    //}

    //class dutynoInfo
    //{
    //    public bool success { get; set; }
    //    public string DUTYNO { get; set; }
    //        public string DUTYNAME { get; set; }
    //}


}
