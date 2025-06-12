using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using Topco.DAL.Services.DB;
using Topco.Utility.Extends;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;
using System.Web.UI.WebControls;
using Newtonsoft.Json.Linq;
using iTextSharp.text;
using BPM.Client;
using NPOI.OpenXmlFormats.Shared;
using Topco.DAL;

/// <summary>
/// HRMWebService 的摘要描述
/// </summary> 
public class HRMWebService
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    private readonly CommonService _commonSrv;
    private readonly WebServiceHelper _webSer;
    private readonly ConfigService _configSrv;
    public HRMWebService()
    {
        _procSrv = new ProcessService();
        _logSrv = new LogService();
        _commonSrv = new CommonService();
        _webSer = new WebServiceHelper();
        _configSrv = new ConfigService();
    }

    /// <summary>
    /// AddSalaryVarItem
    /// </summary>
    /// <param name="inputData"></param>
    /// <param name="jsonResult"></param>
    /// <returns></returns>
    public bool AddSalaryVarItem(List<AddSalaryVarItemModel> inputData, out string jsonResult)
    {
        jsonResult = string.Empty;
        List<Dictionary<string, object>> input = new List<Dictionary<string, object>>();
        var Url = string.Format("{0}/{1}", _configSrv.GetSetting("HRWebServiceUrl"), "Efintegration.asmx");
        input = inputData.Select(x =>
        new Dictionary<string, object>
        {
            { "pCocode",x.pCocode },
            { "pEmpCode",x.pEmpCode },
            { "pYM",x.pYM },
            { "pDpc_no",x.pDoc_no },
            { "pDoc_type",x.pDoc_type },
            { "pKeyValue",x.pKeyValue }
        }).ToList();

        //呼叫WebService取得資料
        bool jsonType = _commonSrv.CallWebService(Url, "AddSalaryVarItem", input, SoapVersion.Ver12, out jsonResult);
        if (!jsonType) { _logSrv.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}：", "HRMWebService", "AddSalaryVarItem", "取得JSON失敗!!")); jsonResult = string.Empty; return false; }

        return jsonType;
    }
    /// <summary>
    /// AddSalaryDSB021
    /// </summary>
    /// <param name="inputData"></param>
    /// <param name="jsonResult"></param>
    /// <returns></returns>
    public bool AddSalaryDSB021(List<AddSalaryDSB021> inputData, out string jsonResult)
    {
        jsonResult = string.Empty;
        List<Dictionary<string, object>> input = new List<Dictionary<string, object>>();
        var Url = string.Format("{0}/{1}", _configSrv.GetSetting("SBWebServiceUrl"), "Efintegration_SB.asmx");
        input = inputData.Select(x =>
        new Dictionary<string, object>
        {
            { "pCocode",x.pCocode },
            { "pEmpCode",x.pEmpCode },
            { "pEmpDept",x.pEmpDept},
            { "pYM",x.pYM },
            { "pDoc_type",x.pDoc_type},
            { "pDoc_no",x.pDoc_no},
            { "pKeyValue",x.pKeyValue }
        }).ToList();

        //呼叫WebService取得資料
        bool jsonType = _commonSrv.CallWebService(Url, "AddSalaryDSB021", input, SoapVersion.Ver12, out jsonResult);
        if (!jsonType) { _logSrv.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}：", "HRMWebService", "AddSalaryDSB021", "取得JSON失敗!!")); jsonResult = string.Empty; return false; }

        return jsonType;
    }
    /// <summary>
    /// GetEmployee
    /// </summary>
    /// <param name="inputData"></param>
    /// <param name="jsonResult"></param>
    /// <returns></returns>
    public bool GetEmployee(List<GetEmployeeModel> inputData, out string jsonResult)
    {
        jsonResult = string.Empty;
        List<Dictionary<string, object>> input = new List<Dictionary<string, object>>();
        var Url = string.Format("{0}/{1}", _configSrv.GetSetting("HRWebServiceUrl"), "TSCIntegrationService.asmx");
        input = inputData.Select(x =>
        new Dictionary<string, object>
        {
            { "pEmployeeCode",x.pEmployeeCode },
            { "pStrWhere",x.pStrWhere }
        }).ToList();

        //呼叫WebService取得資料
        bool jsonType = _commonSrv.CallWebService(Url, "GetEmployee", input, SoapVersion.Ver12, out jsonResult);
        if (!jsonType) { _logSrv.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}：", "HRMWebService", "GetEmployee", "取得JSON失敗!!")); jsonResult = string.Empty; return false; }

        return jsonType;
    }
    /// <summary>
    /// GetHighEducation
    /// </summary>
    /// <param name="inputData"></param>
    /// <param name="jsonResult"></param>
    /// <returns></returns>
    public bool GetHighEducation(List<GetHighEducation> inputData, out string jsonResult)
    {
        jsonResult = string.Empty;
        List<Dictionary<string, object>> input = new List<Dictionary<string, object>>();
        var Url = string.Format("{0}/{1}", _configSrv.GetSetting("HRWebServiceUrl"), "Efintegration.asmx");
        input = inputData.Select(x =>
        new Dictionary<string, object>
        {
            { "pEmpCode",x.pEmpCode }
        }).ToList();

        //呼叫WebService取得資料
        bool jsonType = _commonSrv.CallWebService(Url, "GetHighEducation", input, SoapVersion.Ver12, out jsonResult);
        if (!jsonType) { _logSrv.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}：", "HRMWebService", "GetHighEducation", "取得JSON失敗!!")); jsonResult = string.Empty; return false; }

        return jsonType;
    }
    /// <summary>
    /// GetEmployeeLeaveInfo_forBPM004
    /// </summary>
    /// <param name="inputData"></param>
    /// <param name="jsonResult"></param>
    /// <returns></returns>
    public bool GetEmployeeLeaveInfo_forBPM004(List<GetEmployeeLeave> inputData, out string jsonResult)
    {
        jsonResult = string.Empty;
        List<Dictionary<string, object>> input = new List<Dictionary<string, object>>();
        var Url = string.Format("{0}/{1}", _configSrv.GetSetting("HRWebServiceUrl"), "Efintegration.asmx");
        input = inputData.Select(x =>
        new Dictionary<string, object>
        {
            { "pEmployeeId",x.pEmployeeId },
            { "pDate",x.pDate}
        }).ToList();

        //呼叫WebService取得資料
        bool jsonType = _commonSrv.CallWebService(Url, "GetEmployeeLeaveInfo_forBPM004", input, SoapVersion.Ver12, out jsonResult);
        if (!jsonType) { _logSrv.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}：", "HRMWebService", "GetEmployeeLeaveInfo_forBPM004", "取得JSON失敗!!")); jsonResult = string.Empty; return false; }

        return jsonType;
    }
    /// <summary>
    /// GetAttendanceOTAdjust
    /// </summary>
    /// <param name="inputData"></param>
    /// <param name="jsonResult"></param>
    /// <returns></returns>
    public bool GetAttendanceOTAdjust(List<GetHighEducation> inputData, out string jsonResult)
    {
        jsonResult = string.Empty;
        List<Dictionary<string, object>> input = new List<Dictionary<string, object>>();
        var Url = string.Format("{0}/{1}", _configSrv.GetSetting("HRWebServiceUrl"), "Efintegration.asmx");
        input = inputData.Select(x =>
        new Dictionary<string, object>
        {
            { "pEmpCode",x.pEmpCode }
        }).ToList();

        //呼叫WebService取得資料
        bool jsonType = _commonSrv.CallWebService(Url, "GetAttendanceOTAdjust", input, SoapVersion.Ver12, out jsonResult);
        if (!jsonType) { _logSrv.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}：", "HRMWebService", "GetAttendanceOTAdjust", "取得JSON失敗!!")); jsonResult = string.Empty; return false; }

        return jsonType;
    }
    /// <summary>
    /// GetCoWorkList
    /// </summary>
    /// <param name="inputData"></param>
    /// <param name="jsonResult"></param>
    /// <returns></returns>
    public bool GetCoWorkList(List<GetCoWorkList> inputData, out string jsonResult)
    {
        jsonResult = string.Empty;
        List<Dictionary<string, object>> input = new List<Dictionary<string, object>>();
        var Url = string.Format("{0}/{1}", _configSrv.GetSetting("HRWebServiceUrl"), "Efintegration.asmx");
        input = inputData.Select(x =>
        new Dictionary<string, object>
        {
            { "pEmpno",x.pEmpno }
        }).ToList();

        //呼叫WebService取得資料
        bool jsonType = _commonSrv.CallWebService(Url, "GetCoWorkList", input, SoapVersion.Ver12, out jsonResult);
        if (!jsonType) { _logSrv.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}：", "HRMWebService", "GetCoWorkList", "取得JSON失敗!!")); jsonResult = string.Empty; return false; }

        return jsonType;
    }
    /// <summary>
    /// GetEmployeeData
    /// </summary>
    /// <param name="inputData"></param>
    /// <param name="jsonResult"></param>
    /// <returns></returns>
    public bool GetEmployeeData(List<GetEmployeeData> inputData, out string jsonResult)
    {
        jsonResult = string.Empty;
        List<Dictionary<string, object>> input = new List<Dictionary<string, object>>();
        var Url = string.Format("{0}/{1}", _configSrv.GetSetting("HRWebServiceUrl"), "Efintegration.asmx");
        input = inputData.Select(x =>
        new Dictionary<string, object>
        {
            { "pEmployeeCode",x.pEmployeeCode }
        }).ToList();

        //呼叫WebService取得資料
        bool jsonType = _commonSrv.CallWebService(Url, "GetEmployeeData", input, SoapVersion.Ver12, out jsonResult);
        if (!jsonType) { _logSrv.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}：", "HRMWebService", "GetEmployeeData", "取得JSON失敗!!")); jsonResult = string.Empty; return false; }

        return jsonType;
    }
    /// <summary>
    /// GetLeaveType
    /// </summary>
    /// <param name="inputData"></param>
    /// <param name="jsonResult"></param>
    /// <returns></returns>
    public bool GetLeaveType(List<GetEmployeeData> inputData, out string jsonResult)
    {
        jsonResult = string.Empty;
        List<Dictionary<string, object>> input = new List<Dictionary<string, object>>();
        var Url = string.Format("{0}/{1}", _configSrv.GetSetting("HRWebServiceUrl"), "Efintegration.asmx");
        input = inputData.Select(x =>
        new Dictionary<string, object>
        {
            { "pEmployeeCode",x.pEmployeeCode }
        }).ToList();

        //呼叫WebService取得資料
        bool jsonType = _commonSrv.CallWebService(Url, "GetLeaveType", input, SoapVersion.Ver12, out jsonResult);
        if (!jsonType) { _logSrv.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}：", "HRMWebService", "GetLeaveType", "取得JSON失敗!!")); jsonResult = string.Empty; return false; }

        return jsonType;
    }
    /// <summary>
    /// CalculateLeaveHours
    /// </summary>
    /// <param name="inputData"></param>
    /// <param name="jsonResult"></param>
    /// <returns></returns>
    public bool CalculateLeaveHours(List<CalculateLeaveHours> inputData, out string jsonResult)
    {
        jsonResult = string.Empty;
        List<Dictionary<string, object>> input = new List<Dictionary<string, object>>();
        var Url = string.Format("{0}/{1}", _configSrv.GetSetting("HRWebServiceUrl"), "Efintegration.asmx");
        input = inputData.Select(x =>
        new Dictionary<string, object>
        {
            { "pEmployeeId",x.pEmployeeId },
            { "pLeaveTypeId",x.pLeaveTypeId },
            { "pBeginDate",x.pBeginDate },
            { "pBeginTime",x.pBeginTime },
            { "pEndDate",x.pEndDate },
            { "pEndTime",x.pEndTime },
            { "pCompany",x.pCompany },
            { "pLanguage",x.pLanguage }
        }).ToList();

        //呼叫WebService取得資料
        bool jsonType = _commonSrv.CallWebService(Url, "CalculateLeaveHours", input, SoapVersion.Ver12, out jsonResult);
        if (!jsonType) { _logSrv.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}：", "HRMWebService", "CalculateLeaveHours", "取得JSON失敗!!")); jsonResult = string.Empty; return false; }

        return jsonType;
    }
    /// <summary>
    /// CalculateOTRestHours
    /// </summary>
    /// <param name="inputData"></param>
    /// <param name="jsonResult"></param>
    /// <returns></returns>
    public bool CalculateOTRestHours(List<CalculateLeaveHours> inputData, out string jsonResult)
    {
        jsonResult = string.Empty;
        List<Dictionary<string, object>> input = new List<Dictionary<string, object>>();
        var Url = string.Format("{0}/{1}", _configSrv.GetSetting("HRWebServiceUrl"), "Efintegration.asmx");
        input = inputData.Select(x =>
        new Dictionary<string, object>
        {
            { "pEmployeeId",x.pEmployeeId },
            { "pBeginDate",x.pBeginDate },
            { "pBeginTime",x.pBeginTime },
            { "pEndDate",x.pEndDate },
            { "pEndTime",x.pEndTime },
            { "pCompany",x.pCompany },
            { "pLanguage",x.pLanguage }
        }).ToList();

        //呼叫WebService取得資料
        bool jsonType = _commonSrv.CallWebService(Url, "CalculateOTRestHours", input, SoapVersion.Ver12, out jsonResult);
        if (!jsonType) { _logSrv.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}：", "HRMWebService", "CalculateOTRestHours", "取得JSON失敗!!")); jsonResult = string.Empty; return false; }

        return jsonType;
    }
    /// <summary>
    /// GetRecentBusinessDay
    /// </summary>
    /// <param name="inputData"></param>
    /// <param name="jsonResult"></param>
    /// <returns></returns>
    public bool GetRecentBusinessDay(List<GetEmployeeAttendance> inputData, out string jsonResult)
    {
        jsonResult = string.Empty;
        List<Dictionary<string, object>> input = new List<Dictionary<string, object>>();
        var Url = string.Format("{0}/{1}", _configSrv.GetSetting("HRWebServiceUrl"), "Efintegration.asmx");
        input = inputData.Select(x =>
        new Dictionary<string, object>
        {
            { "pEmployeeId",x.pEmployeeId },
            { "pDate",x.pDate}
        }).ToList();

        //呼叫WebService取得資料
        bool jsonType = _commonSrv.CallWebService(Url, "GetRecentBusinessDay", input, SoapVersion.Ver12, out jsonResult);
        if (!jsonType) { _logSrv.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}：", "HRMWebService", "GetRecentBusinessDay", "取得JSON失敗!!")); jsonResult = string.Empty; return false; }

        return jsonType;
    }
    /// <summary>
    /// GetEmployeeAttendanceRank
    /// </summary>
    /// <param name="inputData"></param>
    /// <param name="jsonResult"></param>
    /// <returns></returns>
    public bool GetEmployeeAttendanceRank(List<GetEmployeeAttendance> inputData, out string jsonResult)
    {
        jsonResult = string.Empty;
        List<Dictionary<string, object>> input = new List<Dictionary<string, object>>();
        var Url = string.Format("{0}/{1}", _configSrv.GetSetting("HRWebServiceUrl"), "Efintegration.asmx");
        input = inputData.Select(x =>
        new Dictionary<string, object>
        {
            { "pEmployeeId",x.pEmployeeId },
            { "pDate",x.pDate}
        }).ToList();

        //呼叫WebService取得資料
        bool jsonType = _commonSrv.CallWebService(Url, "GetEmployeeAttendanceRank", input, SoapVersion.Ver12, out jsonResult);
        if (!jsonType) { _logSrv.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}：", "HRMWebService", "GetEmployeeAttendanceRank", "取得JSON失敗!!")); jsonResult = string.Empty; return false; }

        return jsonType;
    }
    /// <summary>
    /// GetEmployeeAttendanceRank
    /// </summary>
    /// <param name="inputData"></param>
    /// <param name="jsonResult"></param>
    /// <returns></returns>
    public bool GetEmployeeAttendanceRankRest(List<GetEmployeeAttendance> inputData, out string jsonResult)
    {
        jsonResult = string.Empty;
        List<Dictionary<string, object>> input = new List<Dictionary<string, object>>();
        var Url = string.Format("{0}/{1}", _configSrv.GetSetting("HRWebServiceUrl"), "Efintegration.asmx");
        input = inputData.Select(x =>
        new Dictionary<string, object>
        {
            { "pEmployeeId",x.pEmployeeId },
            { "pDate",x.pDate}
        }).ToList();

        //呼叫WebService取得資料
        bool jsonType = _commonSrv.CallWebService(Url, "GetEmployeeAttendanceRankRest", input, SoapVersion.Ver12, out jsonResult);
        if (!jsonType) { _logSrv.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}：", "HRMWebService", "GetEmployeeAttendanceRankRest", "取得JSON失敗!!")); jsonResult = string.Empty; return false; }

        return jsonType;
    }
    /// <summary>
    /// GetAgentList
    /// </summary>
    /// <param name="inputData"></param>
    /// <param name="jsonResult"></param>
    /// <returns></returns>
    public bool GetAgentList(List<GetAgentList> inputData, out string jsonResult)
    {
        jsonResult = string.Empty;
        List<Dictionary<string, object>> input = new List<Dictionary<string, object>>();
        var Url = string.Format("{0}/{1}", _configSrv.GetSetting("HRWebServiceUrl"), "Efintegration.asmx");
        input = inputData.Select(x =>
        new Dictionary<string, object>
        {
            { "pEmpCode",x.pEmpCode },
            { "pCoCode",x.pCoCode},
            { "pDeptNo",x.pDeptNo}
        }).ToList();

        //呼叫WebService取得資料
        bool jsonType = _commonSrv.CallWebService(Url, "GetAgentList", input, SoapVersion.Ver12, out jsonResult);
        if (!jsonType) { _logSrv.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}：", "HRMWebService", "GetAgentList", "取得JSON失敗!!")); jsonResult = string.Empty; return false; }

        return jsonType;
    }
    /// <summary>
    /// GetAvailableBusinessDate
    /// </summary>
    /// <param name="inputData"></param>
    /// <param name="jsonResult"></param>
    /// <returns></returns>
    public bool GetAvailableBusinessDate(List<GetAvailableBusinessDate> inputData, out string jsonResult)
    {
        jsonResult = string.Empty;
        List<Dictionary<string, object>> input = new List<Dictionary<string, object>>();
        var Url = string.Format("{0}/{1}", _configSrv.GetSetting("HRWebServiceUrl"), "Efintegration.asmx");
        input = inputData.Select(x =>
        new Dictionary<string, object>
        {
            { "pEmployeeCode",x.pEmployeeCode },
            { "pBusinessDays",x.pBusinessDays},
            { "pDate",x.pDate}
        }).ToList();

        //呼叫WebService取得資料
        bool jsonType = _commonSrv.CallWebService(Url, "GetAvailableBusinessDate", input, SoapVersion.Ver12, out jsonResult);
        if (!jsonType) { _logSrv.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}：", "HRMWebService", "GetAvailableBusinessDate", "取得JSON失敗!!")); jsonResult = string.Empty; return false; }

        return jsonType;
    }
    /// <summary>
    /// CheckContinuousLeaveDateTime
    /// </summary>
    /// <param name="inputData"></param>
    /// <param name="jsonResult"></param>
    /// <returns></returns>
    public bool CheckContinuousLeaveDateTime(List<CheckContinuousLeaveDateTime> inputData, out string jsonResult)
    {
        jsonResult = string.Empty;
        List<Dictionary<string, object>> input = new List<Dictionary<string, object>>();
        var Url = string.Format("{0}/{1}", _configSrv.GetSetting("HRWebServiceUrl"), "Efintegration.asmx");
        input = inputData.Select(x =>
        new Dictionary<string, object>
        {
            { "pEmployeeId",x.pEmployeeId },
            { "pDateTime1",x.pDateTime1},
            { "pDateTime2",x.pDateTime2}
        }).ToList();

        //呼叫WebService取得資料
        bool jsonType = _commonSrv.CallWebService(Url, "CheckContinuousLeaveDateTime", input, SoapVersion.Ver12, out jsonResult);
        if (!jsonType) { _logSrv.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}：", "HRMWebService", "CheckContinuousLeaveDateTime", "取得JSON失敗!!")); jsonResult = string.Empty; return false; }

        return jsonType;
    }
}