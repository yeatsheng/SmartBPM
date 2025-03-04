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
    /// 傳入欲呼叫HRM API名稱與Model, out結果json
    /// </summary>
    /// <typeparam name="T"></typeparam>
    /// <param name="functionName"></param>
    /// <param name="inputData"></param>
    /// <param name="jsonResult"></param>
    /// <returns></returns>
    public bool CallHRMWebService<T>(string functionName, List<T> inputData, out string jsonResult)
    {
        var properties = typeof(T).GetProperties();
        jsonResult = string.Empty;
        List<Dictionary<string, object>> input = new List<Dictionary<string, object>>();
        var Url = string.Format("{0}/{1}", _configSrv.GetSetting("HRWebServiceUrl"), "Efintegration.asmx");

        input = new List<Dictionary<string, object>>();
        foreach (var property in properties)
        {
            foreach (var data in inputData)
            {
                input.Add(new Dictionary<string, object> { { property.Name, property.GetValue(data) } });
            }
        }

        //呼叫WebService取得資料
        bool jsonType = _commonSrv.CallWebService(Url, functionName, input, SoapVersion.Ver12, out jsonResult);
        if (!jsonType) { _logSrv.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}：", "HRMWebService", functionName, "取得JSON失敗!!")); jsonResult = string.Empty; return false; }

        return jsonType;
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
    //還沒做
    public bool GetCoWorkList(List<GetCoWorkList> inputData, out string jsonResult)
    {
        return CallHRMWebService("GetCoWorkList", inputData, out jsonResult);
    }
    /// <summary>
    /// GetAttendanceReasons
    /// </summary>
    /// <param name="inputData"></param>
    /// <param name="jsonResult"></param>
    /// <returns></returns>
    public bool GetAttendanceReasons(List<GetAttendanceReasons> inputData, out string jsonResult)
    {
        return CallHRMWebService("GetAttendanceReasons", inputData, out jsonResult);
    }
    /// <summary>
    /// GetAttendanceReasonData
    /// </summary>
    /// <param name="inputData"></param>
    /// <param name="jsonResult"></param>
    /// <returns></returns>
    public bool GetAttendanceReasonData(List<GetAttendanceReasonData> inputData, out string jsonResult)
    {
        return CallHRMWebService("GetAttendanceReasonData", inputData, out jsonResult);
    }
    /// <summary>
    /// GetAvailableBusinessDate
    /// </summary>
    /// <param name="inputData"></param>
    /// <param name="jsonResult"></param>
    /// <returns></returns>
    public bool GetAvailableBusinessDate(List<GetAvailableBusinessDate> inputData, out string jsonResult)
    {
        return CallHRMWebService("GetAvailableBusinessDate", inputData, out jsonResult);
    }
    /// <summary>
    /// GetEmployeeOvertimeType
    /// </summary>
    /// <param name="inputData"></param>
    /// <param name="jsonResult"></param>
    /// <returns></returns>
    public bool GetEmployeeOvertimeType(List<GetEmployeeOvertimeType> inputData, out string jsonResult)
    {
        return CallHRMWebService("GetEmployeeOvertimeType", inputData, out jsonResult);
    }
    /// <summary>
    /// GetAttesterList
    /// </summary>
    /// <param name="inputData"></param>
    /// <param name="jsonResult"></param>
    /// <returns></returns>
    //還沒做
    public bool GetAttesterList(List<GetAttesterList> inputData, out string jsonResult)
    {
        return CallHRMWebService("GetAttesterList", inputData, out jsonResult);
    }
    public bool GetAttendanceReasonCount(List<GetAttendanceReasonCount> inputData, out string jsonResult)
    {
        return CallHRMWebService("GetAttendanceReasonCount", inputData, out jsonResult);
    }
}