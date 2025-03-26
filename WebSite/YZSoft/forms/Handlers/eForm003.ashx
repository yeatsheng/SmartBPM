<%@ WebHandler Language="C#" Class="eForm003" %>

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
using System;
using System.Data;

public class eForm003 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly IEncryptService _encryptSrv;
    private readonly IConfigService _configSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private readonly ILogService _logSrv;
    private readonly FRM003Service _frmSrv;

    public eForm003()
    {
        _dbSrv = new DbService();
        _encryptSrv = new EncryptService();
        _configSrv = new ConfigService();
        _bpmClientSrv = new BPMClientService();
        _logSrv = new LogService();
        _frmSrv = new FRM003Service(_dbSrv);
    }
    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form003Data>();
        var result = new FRM003DestinationUser();
        var bpStation = GetBPstation();
        result.BpStation = bpStation;

        return new RespData
        {
            success = true,
            DestinationUserA = _frmSrv.GetAllUsersInStationA(formData),
            cosignusers = _frmSrv.GetAllUsersInStationB(formData),
        };
    }
    class RespData
    {
        public bool success { get; set; }
        public string DestinationUserA { get; set; }
        public string cosignusers { get; set; }

    }


    public object GetAllDateD1(HttpContext context)
    {
        try
        {
            var yzReq = new YZRequest(context);
            var FORMINSTID = yzReq.GetString("FORMINSTID");
            var cocode = yzReq.GetString("COCODE");

            var dt = _frmSrv.GetallDateD1(cocode, FORMINSTID);

            if (dt != null && dt.Rows.Count > 0)
            {
                DataRow row = dt.Rows[0];
                return new AllD1Info
                {
                    success = true,
                    TaskID = row["TaskID"] != DBNull.Value ? row["TaskID"].ToString() : string.Empty,
                    DocSeq = row["DocSeq"] != DBNull.Value ? row["DocSeq"].ToString() : string.Empty,
                    CoCode = row["CoCode"] != DBNull.Value ? row["CoCode"].ToString() : string.Empty,
                    FormInstID = row["FormInstID"] != DBNull.Value ? row["FormInstID"].ToString() : string.Empty,
                    SubClassName = row["SubClassName"] != DBNull.Value ? row["SubClassName"].ToString() : string.Empty,
                    SubClassTime = row["SubClassTime"] != DBNull.Value ? row["SubClassTime"].ToString() : string.Empty
                };
            }
            else
            {
                return new AllD1Info
                {
                    success = false,
                    TaskID = "",
                    DocSeq = "",
                    CoCode = "",
                    FormInstID = "",
                    SubClassName = "",
                    SubClassTime = ""
                };
            }
        }
        catch (Exception ex)
        {
            context.Response.StatusCode = 500;
            return new
            {
                success = false,
                errorMessage = ex.Message,
                stackTrace = ex.StackTrace
            };
        }
    }
    class AllD1Info
    {
        public bool success { get; set; }
        public string TaskID { get; set; }
            public string DocSeq { get; set; }
        public string CoCode { get; set; }
        public string FormInstID { get; set; }
        public string SubClassName { get; set; }
        public string SubClassTime { get; set; }

    }


    //    public object GetAllDateD1(HttpContext context)
    //{
    //    try
    //    {
    //        var yzReq = new YZRequest(context);
    //        var FORMINSTID = yzReq.GetString("FORMINSTID");
    //        var cocode = yzReq.GetString("COCODE");

    //        var dt = _frmSrv.GetallDateD1(cocode, FORMINSTID);

    //        if (dt != null && dt.Rows.Count > 0)
    //        {
    //            var list = new List<AllD1Info>();

    //            foreach (DataRow row in dt.Rows)
    //            {
    //                list.Add(new AllD1Info
    //                {
    //                    success = true,
    //                    DocSeq = row["DocSeq"] != DBNull.Value ? row["DocSeq"].ToString() : string.Empty,
    //                    CoCode = row["CoCode"] != DBNull.Value ? row["CoCode"].ToString() : string.Empty,
    //                    FormInstID = row["FormInstID"] != DBNull.Value ? row["FormInstID"].ToString() : string.Empty,
    //                    SubClassName = row["SubClassName"] != DBNull.Value ? row["SubClassName"].ToString() : string.Empty,
    //                    SubClassTime = row["SubClassTime"] != DBNull.Value ? row["SubClassTime"].ToString() : string.Empty
    //                });
    //            }

    //            return list;
    //        }
    //        else
    //        {
    //            return new { success = false, message = "查無資料" };
    //        }
    //    }
    //    catch (Exception ex)
    //    {
    //        context.Response.StatusCode = 500;
    //        return new
    //        {
    //            success = false,
    //            errorMessage = ex.Message,
    //            stackTrace = ex.StackTrace
    //        };
    //    }
    //}

    //class AllD1Info
    //{
    //    public bool success { get; set; }
    //    public string DocSeq { get; set; }
    //    public string CoCode { get; set; }
    //    public string FormInstID { get; set; }
    //    public string SubClassName { get; set; }
    //    public string SubClassTime { get; set; }
    //}



    //public object GetAllDateD1(HttpContext context)
    //{
    //    var yzReq = new YZRequest(context);
    //    var FORMINSTID = yzReq.GetString("FORMINSTID");
    //    var cocode = yzReq.GetString("COCODE");

    //    var dt = _frmSrv.GetallDateD1(cocode, FORMINSTID);

    //    if (dt != null && dt.Rows.Count > 0)
    //    {
    //        DataRow row = dt.Rows[0];
    //        return new AllD1Info
    //        {
    //            success = true,
    //            TaskID = row["TaskID"] != null ? row["TaskID"].ToString() : string.Empty,
    //            CoCode = row["CoCode"] != null ? row["CoCode"].ToString() : string.Empty,
    //            FormInstID = row["FormInstID"] != null ? row["FormInstID"].ToString() : string.Empty,
    //            SubClassName = row["SubClassName"] != null ? row["SubClassName"].ToString() : string.Empty,
    //            SubClassTime = row["SubClassTime"] != null ? row["SubClassTime"].ToString() : string.Empty,

    //        };
    //    }
    //    else
    //    {
    //        return new AllD1Info
    //        {
    //            success = false
    //        };
    //    }
    //}


    public object GetAllDate(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var FORMINSTID = yzReq.GetString("FORMINSTID");
        var cocode = yzReq.GetString("COCODE");

        var dt = _frmSrv.GetallDate(cocode, FORMINSTID);

        if (dt != null && dt.Rows.Count > 0)
        {
            DataRow row = dt.Rows[0];
            return new AllInfo
            {
                success = true,
                TaskID = row["TaskID"] != null ? row["TaskID"].ToString() : string.Empty,
                CoCode = row["CoCode"] != null ? row["CoCode"].ToString() : string.Empty,
                FormInstID = row["FormInstID"] != null ? row["FormInstID"].ToString() : string.Empty,
                DestinationUserD = row["DestinationUserD"] != null ? row["DestinationUserD"].ToString() : string.Empty,
                DestinationUserH = row["DestinationUserH"] != null ? row["DestinationUserH"].ToString() : string.Empty,
                ClassName = row["ClassName"] != null ? row["ClassName"].ToString() : string.Empty,
                DestinationUserC = row["DestinationUserC"] != null ? row["DestinationUserC"].ToString() : string.Empty,
                Unit = row["Unit"] != null ? row["Unit"].ToString() : string.Empty,
                Area = row["Area"] != null ? row["Area"].ToString() : string.Empty,
                AreaName = row["AreaName"] != null ? row["AreaName"].ToString() : string.Empty,
                ClassCategory = row["ClassCategory"] != null ? row["ClassCategory"].ToString() : string.Empty,
                SClassDate = row["SClassDate"] != null ? row["SClassDate"].ToString() : string.Empty,
                EClassDate = row["EClassDate"] != null ? row["EClassDate"].ToString() : string.Empty,
                SClassTime = row["SClassTime"] != null ? row["SClassTime"].ToString() : string.Empty,
                EClassTime = row["EClassTime"] != null ? row["EClassTime"].ToString() : string.Empty,
                ClassLocation = row["ClassLocation"] != null ? row["ClassLocation"].ToString() : string.Empty,
                ExitTime = row["ExitTime"] != null ? row["ExitTime"].ToString() : string.Empty,
                ClassTime = row["ClassTime"] != null ? row["ClassTime"].ToString() : string.Empty,
                ClassAmt = row["ClassAmt"] != null ? row["ClassAmt"].ToString() : string.Empty,
                YearSubsidy = row["YearSubsidy"] != null ? row["YearSubsidy"].ToString() : string.Empty,
                ApplySubsidy = row["ApplySubsidy"] != null ? row["ApplySubsidy"].ToString() : string.Empty,
                ApprovedSubsidy = row["ApprovedSubsidy"] != null ? row["ApprovedSubsidy"].ToString() : string.Empty,
                AccumulatedSubsidy = row["AccumulatedSubsidy"] != null ? row["AccumulatedSubsidy"].ToString() : string.Empty,
                ClassType = row["ClassType"] != null ? row["ClassType"].ToString() : string.Empty,
                ClassTypeDesc = row["ClassTypeDesc"] != null ? row["ClassTypeDesc"].ToString() : string.Empty,
                ClassTypeOtherDesc = row["ClassTypeOtherDesc"] != null ? row["ClassTypeOtherDesc"].ToString() : string.Empty,
                CreditsEarned = row["CreditsEarned"] != null ? row["CreditsEarned"].ToString() : string.Empty,
                LearningGoals = row["LearningGoals"] != null ? row["LearningGoals"].ToString() : string.Empty,
                QuitScript = row["QuitScript"] != null ? row["QuitScript"].ToString() : string.Empty,
                IsToHRAdmin = row["IsToHRAdmin"] != null ? row["IsToHRAdmin"].ToString() : string.Empty,
                DestinationUserB = row["DestinationUserB"] != null ? row["DestinationUserB"].ToString() : string.Empty,
                DestinationUserG = row["DestinationUserG"] != null ? row["DestinationUserG"].ToString() : string.Empty,
                XUserB = row["XUserB"] != null ? row["XUserB"].ToString() : string.Empty,
                XUserG = row["XUserG"] != null ? row["XUserG"].ToString() : string.Empty,
                XUserH = row["XUserH"] != null ? row["XUserH"].ToString() : string.Empty,
                XUserC = row["XUserC"] != null ? row["XUserC"].ToString() : string.Empty,
                FrmUpdateDate = row["FrmUpdateDate"] != null ? row["FrmUpdateDate"].ToString() : string.Empty,
                XUserD = row["XUserD"] != null ? row["XUserD"].ToString() : string.Empty
            };
        }
        else
        {
            return new AllInfo
            {
                success = false
            };
        }
    }
    class AllInfo
    {
        public bool success { get; set; }
        public string TaskID { get; set; }
        public string CoCode { get; set; }
        public string FormInstID { get; set; }
        public string DestinationUserD { get; set; }
        public string DestinationUserH { get; set; }
        public string ClassName { get; set; }
        public string DestinationUserC { get; set; }
        public string Unit { get; set; }
        public string Area { get; set; }
        public string AreaName { get; set; }
        public string ClassCategory { get; set; }
        public string SClassDate { get; set; }
        public string EClassDate { get; set; }
        public string SClassTime { get; set; }
        public string EClassTime { get; set; }
        public string ClassLocation { get; set; }
        public string ExitTime { get; set; }
        public string ClassTime { get; set; }
        public string ClassAmt { get; set; }
        public string YearSubsidy { get; set; }
        public string ApplySubsidy { get; set; }
        public string ApprovedSubsidy { get; set; }
        public string AccumulatedSubsidy { get; set; }
        public string ClassType { get; set; }
        public string ClassTypeDesc { get; set; }
        public string ClassTypeOtherDesc { get; set; }
        public string CreditsEarned { get; set; }
        public string LearningGoals { get; set; }
        public string QuitScript { get; set; }
        public string IsToHRAdmin { get; set; }
        public string DestinationUserB { get; set; }
        public string DestinationUserG { get; set; }
        public string XUserB { get; set; }
        public string XUserG { get; set; }
        public string XUserH { get; set; }
        public string XUserC { get; set; }
        public string FrmUpdateDate { get; set; }
        public string XUserD { get; set; }
    }

    public object GetSDate(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var FORMINSTID = yzReq.GetString("FORMINSTID");
        var cocode = yzReq.GetString("COCODE");


        return new BookingInfo
        {
            success = true,
            SbookingDate = _frmSrv.GetSDate(cocode,FORMINSTID),
            EbookingDate = _frmSrv.GetEDate(cocode,FORMINSTID),
            AreaId = _frmSrv.GetEArea(cocode,FORMINSTID)
        };
    }
    class BookingInfo
    {
        public bool success { get; set; }
        public string SbookingDate { get; set; }
        public string EbookingDate { get; set; }
        public string AreaId { get; set; }
    }




}
