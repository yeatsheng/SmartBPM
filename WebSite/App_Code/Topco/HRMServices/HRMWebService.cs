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
using BPM.Client;
using NPOI.OpenXmlFormats.Shared;
using Topco.DAL;
using HRMWebServiceModel;
using System.Reflection;
using System.Reflection.Emit;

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
        jsonResult = string.Empty;
        List<Dictionary<string, object>> input = new List<Dictionary<string, object>>();
        var Url = string.Format("{0}/{1}", _configSrv.GetSetting("HRWebServiceUrl"), "Efintegration.asmx");

        input = new List<Dictionary<string, object>>();

        input = inputData.Select(s =>
        {
            var properties = s.GetType().GetProperties();
            var dictionary = properties.ToDictionary(
                prop => prop.Name,
                prop => prop.GetValue(s)
            );
            return dictionary;
        }).ToList();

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
    /// <summary>
    /// GetCoWorkList
    /// </summary>
    /// <param name="inputData"></param>
    /// <param name="jsonResult"></param>
    /// <returns></returns>
    public IEnumerable<GetCoWorkListData> GetCoWorkList(string empno)
    {
        var jsonString = string.Empty;
        var inputData = new List<GetCoWorkListInput> { new GetCoWorkListInput { pEmpno = empno } };
        if (CallHRMWebService("GetCoWorkList", inputData, out jsonString))
        {
            var outputs = JsonConvert.DeserializeObject<List<HRMWebServiceOutput>>(jsonString);
            foreach (var output in outputs)
            {
                if (output.String[0].ToString() == "Y")
                {
                    var outputString = output.String[1].ToString();

                    // 反序列化為 JObject 來處理結果
                    var data = JsonConvert.DeserializeObject<JObject>(outputString)["Result"];
                    try
                    {
                        return new List<GetCoWorkListData> { data.ToObject<GetCoWorkListData>() };
                    }
                    catch (Exception)
                    {
                        return JsonConvert.DeserializeObject<JObject>(outputString)["Result"].ToObject<List<GetCoWorkListData>>();
                    }
                }
            }
        }
        return null;
    }
    /// <summary>
    /// GetAttendanceReasons
    /// </summary>
    /// <param name="inputData"></param>
    /// <param name="jsonResult"></param>
    /// <returns></returns>
    public IEnumerable<GetAttendanceReasonsData> GetAttendanceReasons(string cocode)
    {
        var jsonString = string.Empty;
        var inputData = new List<GetAttendanceReasonsInput> { new GetAttendanceReasonsInput { pCocode = cocode } };
        if (CallHRMWebService("GetAttendanceReasons", inputData, out jsonString))
        {
            var outputs = JsonConvert.DeserializeObject<List<HRMWebServiceOutput>>(jsonString);
            foreach (var output in outputs)
            {
                if (output.String[0].ToString() == "Y")
                {
                    var outputString = output.String[1].ToString();

                    if (outputString != "{}")
                    {
                        if (!outputString.Contains("["))
                        {
                            // 反序列化為 JObject 來處理結果
                            var data = JsonConvert.DeserializeObject<JObject>(outputString)["Result"];
                            return new List<GetAttendanceReasonsData> { data.ToObject<GetAttendanceReasonsData>() };
                        }

                        return JsonConvert.DeserializeObject<JObject>(outputString)["Result"].ToObject<List<GetAttendanceReasonsData>>();
                    }
                }
            }
        }

        return null;
    }
    /// <summary>
    /// GetAttendanceReasonData
    /// </summary>
    /// <param name="inputData"></param>
    /// <param name="jsonResult"></param>
    /// <returns></returns>
    public IEnumerable<GetAttendanceReasonDataData> GetAttendanceReasonData(string empno, string regdate, string classcode)
    {
        var jsonString = string.Empty;
        var inputData = new List<GetAttendanceReasonDataInput> { new GetAttendanceReasonDataInput { pEmpCode = empno, pRegStartDateTime = regdate, pClassCode = classcode } };
        if (CallHRMWebService("GetAttendanceReasonData", inputData, out jsonString))
        {
            var outputs = JsonConvert.DeserializeObject<List<HRMWebServiceOutput>>(jsonString);
            foreach (var output in outputs)
            {
                if (output.String[0].ToString() == "Y")
                {
                    var outputString = output.String[1].ToString();

                    if (outputString != "{}")
                    {
                        if (!outputString.Contains("["))
                        {
                            // 反序列化為 JObject 來處理結果
                            var data = JsonConvert.DeserializeObject<JObject>(outputString)["Result"];
                            return new List<GetAttendanceReasonDataData> { data.ToObject<GetAttendanceReasonDataData>() };
                        }

                        return JsonConvert.DeserializeObject<JObject>(outputString)["Result"].ToObject<List<GetAttendanceReasonDataData>>();
                    }
                }
            }
        }

        return null;
    }
    /// <summary>
    /// GetAvailableBusinessDate
    /// </summary>
    /// <param name="inputData"></param>
    /// <param name="jsonResult"></param>
    /// <returns></returns>
    public string GetAvailableBusinessDate(string employeeid, string openday, string regdates)
    {
        var jsonString = string.Empty;
        var inputData = new List<GetAvailableBusinessDateInput> { new GetAvailableBusinessDateInput { pEmployeeCode = employeeid, pBusinessDays = openday, pDate = regdates } };
        if (CallHRMWebService("GetAvailableBusinessDate", inputData, out jsonString))
        {
            var outputs = JsonConvert.DeserializeObject<List<HRMWebServiceOutput>>(jsonString);
            foreach (var output in outputs)
            {
                if (output.String[0].ToString() == "Y")
                {
                    return output.String[1].ToString();
                }
            }
        }

        return null;
    }
    /// <summary>
    /// GetEmployeeOvertimeType
    /// </summary>
    /// <param name="inputData"></param>
    /// <param name="jsonResult"></param>
    /// <returns></returns>
    public GetEmployeeOvertimeTypeData GetEmployeeOvertimeType(string employeeId, string regdate)
    {
        var jsonString = string.Empty;
        var inputData = new List<GetEmployeeOvertimeTypeInput> { new GetEmployeeOvertimeTypeInput { pEmployeeId = employeeId, pActualDate = regdate } };
        if (CallHRMWebService("GetEmployeeOvertimeType", inputData, out jsonString))
        {
            var outputs = JsonConvert.DeserializeObject<List<HRMWebServiceOutput>>(jsonString);
            foreach (var output in outputs)
            {
                if (output.String[0].ToString() == "Y")
                {
                    return new GetEmployeeOvertimeTypeData
                    {
                        OTTypeId = output.String[1].ToString(),
                        OTTypeCode = output.String[2].ToString(),
                        OTTypeName = output.String[3].ToString(),
                        IsSalesRank = output.String[4].ToString(),
                        AllownRestMinutes = output.String[5].ToString()
                    };
                }
            }
        }

        return null;
    }
    /// <summary>
    /// GetAttesterList
    /// </summary>
    /// <param name="inputData"></param>
    /// <param name="jsonResult"></param>
    /// <returns></returns>
    public IEnumerable<GetAttesterListData> GetAttesterList(string pCocode, string pHighLeader)
    {
        var jsonString = string.Empty;
        var inputData = new List<GetAttesterListInput> { new GetAttesterListInput { pCocode = pCocode, pHighLeader = pHighLeader } };
        if (CallHRMWebService("GetAttesterList", inputData, out jsonString))
        {
            var outputs = JsonConvert.DeserializeObject<List<HRMWebServiceOutput>>(jsonString);
            foreach (var output in outputs)
            {
                if (output.String[0].ToString() == "Y")
                {
                    var outputString = output.String[1].ToString();

                    if (outputString != "{}")
                    {
                        if (!outputString.Contains("["))
                        {
                            // 反序列化為 JObject 來處理結果
                            var data = JsonConvert.DeserializeObject<JObject>(outputString)["Result"];
                            return new List<GetAttesterListData> { data.ToObject<GetAttesterListData>() };
                        }

                        return JsonConvert.DeserializeObject<JObject>(outputString)["Result"].ToObject<List<GetAttesterListData>>();
                    }
                }
            }
        }

        return null;
    }
    public string GetAttendanceReasonCount(string reasonCdoe, string empno, string regStartYear, string regStartMonth)
    {
        var jsonString = string.Empty;
        var inputData = new List<GetAttendanceReasonCountInput> { new GetAttendanceReasonCountInput { pReasonCode = reasonCdoe, pEmpCode = empno, pRegStartYear = regStartYear, pRegStartMonth = regStartMonth } };
        if (CallHRMWebService("GetAttendanceReasonCount", inputData, out jsonString))
        {
            var outputs = JsonConvert.DeserializeObject<List<HRMWebServiceOutput>>(jsonString);
            foreach (var output in outputs)
            {
                if (output.String[0].ToString() == "Y")
                {
                    return output.String[1].ToString();
                }
            }
        }

        return "0";
    }
    public GetEmployeeDataData GetEmployeeData(string empno)
    {
        var jsonString = string.Empty;
        var inputData = new List<GetEmployeeDataInput> { new GetEmployeeDataInput { pEmployeeCode = empno } };
        if (CallHRMWebService("GetEmployeeData", inputData, out jsonString))
        {
            var outputs = JsonConvert.DeserializeObject<List<HRMWebServiceOutput>>(jsonString);
            foreach (var output in outputs)
            {
                if (output.String[0].ToString() == "Y")
                {
                    return JsonConvert.DeserializeObject<GetEmployeeDataOutput>(output.String[1].ToString()).EmployeeData;
                }
            }
        }

        return null;
    }
    public string IsHoliday(string empno, string regdate)
    {
        var jsonString = string.Empty;
        var inputData = new List<IsHolidayInput> { new IsHolidayInput { pEmpCode = empno, pDate = regdate } };
        if (CallHRMWebService("IsHoliday", inputData, out jsonString))
        {
            var outputs = JsonConvert.DeserializeObject<List<HRMWebServiceOutput>>(jsonString);
            foreach (var output in outputs)
            {
                if (output.String[0].ToString() == "Y")
                {
                    return output.String[1].ToString();
                }
            }
        }

        return "N";
    }
    public string IsStaff(string empno)
    {
        var jsonString = string.Empty;
        var inputData = new List<IsStaffInput> { new IsStaffInput { pEmpCode = empno } };
        if (CallHRMWebService("IsStaff", inputData, out jsonString))
        {
            var outputs = JsonConvert.DeserializeObject<List<HRMWebServiceOutput>>(jsonString);
            foreach (var output in outputs)
            {
                if (output.String[0].ToString() == "Y")
                {
                    return output.String[1].ToString();
                }
            }
        }

        return "N";
    }
    public string CheckATMonthClosed(string empno, string regdates, string regdatee)
    {
        if (string.IsNullOrEmpty(regdates) && string.IsNullOrEmpty(regdatee))
        {
            return "N";
        }
        var jsonString = string.Empty;
        var inputData = new List<CheckATMonthClosedInput> { new CheckATMonthClosedInput { pEmployeeCode = empno, pBeginDate = Convert.ToDateTime(regdates), pEndDate = Convert.ToDateTime(regdatee) } };
        if (CallHRMWebService("CheckATMonthClosed2", inputData, out jsonString))
        {
            var outputs = JsonConvert.DeserializeObject<List<HRMWebServiceOutput>>(jsonString);
            foreach (var output in outputs)
            {
                return output.String[0].ToString();
            }
        }

        return "N";
    }
    public string AddAttendanceCard(string employeeId, string regDate, string cocode, string classCode, string docNo, string machineCode, string attTypeId, string stateId)
    {
        var jsonString = string.Empty;
        var inputData = new List<AddAttendanceCardInput> { new AddAttendanceCardInput { pEmployeeId = employeeId, pDateTime = Convert.ToDateTime(regDate), pCorporationCode = cocode, pClassCode = classCode, pDocNo = docNo, pMachineCode = machineCode, pAttTypeId = attTypeId, pStateId = stateId } };
        if (CallHRMWebService("AddAttendanceCard_4", inputData, out jsonString))
        {
            var outputs = JsonConvert.DeserializeObject<List<HRMWebServiceOutput>>(jsonString);
            foreach (var output in outputs)
            {
                return output.String[0].ToString();
            }
        }

        return "N";
    }
    public string UpdateAttendanceCard(string stateId, string approveResultId, string forminstId)
    {
        var jsonString = string.Empty;
        var inputData = new List<UpdateAttendanceCardInput> { new UpdateAttendanceCardInput { pStateId = stateId, pApproveResultId = approveResultId, pDocNo = forminstId } };
        if (CallHRMWebService("UpdateAttendanceCard_4", inputData, out jsonString))
        {
            var outputs = JsonConvert.DeserializeObject<List<HRMWebServiceOutput>>(jsonString);
            foreach (var output in outputs)
            {
                return output.String[0].ToString();
            }
        }

        return "N";
    }
    public string HasAttendanceFullSalary(string empno)
    {
        var jsonString = string.Empty;
        var inputData = new List<HasAttendanceFullSalaryInput> { new HasAttendanceFullSalaryInput { pEmpCode = empno } };
        if (CallHRMWebService("HasAttendanceFullSalary", inputData, out jsonString))
        {
            var outputs = JsonConvert.DeserializeObject<List<HRMWebServiceOutput>>(jsonString);
            foreach (var output in outputs)
            {
                return output.String[1].ToString();
            }
        }

        return "N";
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
    /// <summary>
    /// CheckEmployeeAttendanceLeave
    /// </summary>
    /// <param name="inputData"></param>
    /// <param name="jsonResult"></param>
    /// <returns></returns>
    public bool CheckEmployeeAttendanceLeave(List<CheckEmployeeAttendanceLeave> inputData, out string jsonResult)
    {
        jsonResult = string.Empty;
        List<Dictionary<string, object>> input = new List<Dictionary<string, object>>();
        var Url = string.Format("{0}/{1}", _configSrv.GetSetting("HRWebServiceUrl"), "Efintegration.asmx");
        input = inputData.Select(x =>
        new Dictionary<string, object>
        {
            { "pEmployeeId",x.pEmployeeId },
            { "pBeginDate",x.pBeginDate},
            { "pBeginTime",x.pBeginTime},
            { "pEndDate",x.pEndDate },
            { "pEndTime",x.pEndTime}
        }).ToList();

        //呼叫WebService取得資料
        bool jsonType = _commonSrv.CallWebService(Url, "CheckEmployeeAttendanceLeave", input, SoapVersion.Ver12, out jsonResult);
        if (!jsonType) { _logSrv.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}：", "HRMWebService", "CheckEmployeeAttendanceLeave", "取得JSON失敗!!")); jsonResult = string.Empty; return false; }

        return jsonType;
    }
    /// <summary>
    /// GetDeptCount
    /// </summary>
    /// <param name="inputData"></param>
    /// <param name="jsonResult"></param>
    /// <returns></returns>
    public bool GetDeptCount(List<GetHighEducation> inputData, out string jsonResult)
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
        bool jsonType = _commonSrv.CallWebService(Url, "GetDeptCount", input, SoapVersion.Ver12, out jsonResult);
        if (!jsonType) { _logSrv.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}：", "HRMWebService", "GetDeptCount", "取得JSON失敗!!")); jsonResult = string.Empty; return false; }

        return jsonType;
    }
    /// <summary>
    /// GetDepartmentLeaveData
    /// </summary>
    /// <param name="inputData"></param>
    /// <param name="jsonResult"></param>
    /// <returns></returns>
    public bool GetDepartmentLeaveData(List<CheckEmployeeAttendanceLeave> inputData, out string jsonResult)
    {
        jsonResult = string.Empty;
        List<Dictionary<string, object>> input = new List<Dictionary<string, object>>();
        var Url = string.Format("{0}/{1}", _configSrv.GetSetting("HRWebServiceUrl"), "Efintegration.asmx");
        input = inputData.Select(x =>
        new Dictionary<string, object>
        {
            { "pEmployeeId",x.pEmployeeId },
            { "pBeginDate",x.pBeginDate},
            { "pBeginTime",x.pBeginTime},
            { "pEndDate",x.pEndDate },
            { "pEndTime",x.pEndTime}
        }).ToList();

        //呼叫WebService取得資料
        bool jsonType = _commonSrv.CallWebService(Url, "GetDepartmentLeaveData", input, SoapVersion.Ver12, out jsonResult);
        if (!jsonType) { _logSrv.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}：", "HRMWebService", "GetDepartmentLeaveData", "取得JSON失敗!!")); jsonResult = string.Empty; return false; }

        return jsonType;
    }
    /// <summary>
    /// GetDepartment
    /// </summary>
    /// <param name="inputData"></param>
    /// <param name="jsonResult"></param>
    /// <returns></returns>
    public bool GetDepartment(List<GetDepartment> inputData, out string jsonResult)
    {
        jsonResult = string.Empty;
        List<Dictionary<string, object>> input = new List<Dictionary<string, object>>();
        var Url = string.Format("{0}/{1}", _configSrv.GetSetting("HRWebServiceUrl"), "TSCIntegrationService.asmx");
        input = inputData.Select(x =>
        new Dictionary<string, object>
        {
            { "pDepartmentCode",x.pDepartmentCode },
            { "pStrWhere",x.pStrWhere }
        }).ToList();

        //呼叫WebService取得資料
        bool jsonType = _commonSrv.CallWebService(Url, "GetDepartment", input, SoapVersion.Ver12, out jsonResult);
        if (!jsonType) { _logSrv.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}：", "HRMWebService", "GetDepartment", "取得JSON失敗!!")); jsonResult = string.Empty; return false; }

        return jsonType;
    }
    /// <summary>
    /// SaveLeaveData_forBPM004
    /// </summary>
    /// <param name="inputData"></param>
    /// <param name="jsonResult"></param>
    /// <returns></returns>
    public bool SaveLeaveData_forBPM004(List<SaveLeaveData> inputData, out string jsonResult)
    {
        jsonResult = string.Empty;
        List<Dictionary<string, object>> input = new List<Dictionary<string, object>>();
        var Url = string.Format("{0}/{1}", _configSrv.GetSetting("HRWebServiceUrl"), "Efintegration.asmx");
        input = inputData.Select(x =>
        new Dictionary<string, object>
        {
            { "pAction",x.pAction },
            { "pXmlLeaveData",x.pXmlLeaveData }
        }).ToList();

        //呼叫WebService取得資料
        bool jsonType = _commonSrv.CallWebService(Url, "SaveLeaveData_forBPM004", input, SoapVersion.Ver12, out jsonResult);
        if (!jsonType) { _logSrv.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}：", "HRMWebService", "SaveLeaveData_forBPM004", "取得JSON失敗!!")); jsonResult = string.Empty; return false; }

        return jsonType;
    }
    /// <summary>
    /// SetLeaveApproveResult
    /// </summary>
    /// <param name="inputData"></param>
    /// <param name="jsonResult"></param>
    /// <returns></returns>
    public bool SetLeaveApproveResult(List<SetLeaveApproveResult> inputData, out string jsonResult)
    {
        jsonResult = string.Empty;
        List<Dictionary<string, object>> input = new List<Dictionary<string, object>>();
        var Url = string.Format("{0}/{1}", _configSrv.GetSetting("HRWebServiceUrl"), "Efintegration.asmx");
        input = inputData.Select(x =>
        new Dictionary<string, object>
        {
            { "pXml",x.pXml },
            { "pApproveEmployeeCode",x.pApproveEmployeeCode },
            { "pApproveStatus",x.pApproveStatus }
        }).ToList();

        //呼叫WebService取得資料
        bool jsonType = _commonSrv.CallWebService(Url, "SetLeaveApproveResult", input, SoapVersion.Ver12, out jsonResult);
        if (!jsonType) { _logSrv.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}：", "HRMWebService", "SetLeaveApproveResult", "取得JSON失敗!!")); jsonResult = string.Empty; return false; }

        return jsonType;
    }
    /// <summary>
    /// DoRollCall
    /// </summary>
    /// <param name="inputData"></param>
    /// <param name="jsonResult"></param>
    /// <returns></returns>
    public bool DoRollCall(List<DoRollCall> inputData, out string jsonResult)
    {
        jsonResult = string.Empty;
        List<Dictionary<string, object>> input = new List<Dictionary<string, object>>();
        var Url = string.Format("{0}/{1}", _configSrv.GetSetting("HRWebServiceUrl"), "Efintegration.asmx");
        input = inputData.Select(x =>
        new Dictionary<string, object>
        {
            { "pEmployeeId",x.pEmployeeId },
            { "pBeginDate",x.pBeginDate },
            { "pEndDate",x.pEndDate }
        }).ToList();

        //呼叫WebService取得資料
        bool jsonType = _commonSrv.CallWebService(Url, "DoRollCall", input, SoapVersion.Ver12, out jsonResult);
        if (!jsonType) { _logSrv.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}：", "HRMWebService", "DoRollCall", "取得JSON失敗!!")); jsonResult = string.Empty; return false; }

        return jsonType;
    }

    public IEnumerable<GetFormId_forBPM220Data> GetFormId_forBPM220(string formName, string empno)
    {
        var jsonString = string.Empty;
        var inputData = new List<GetFormId_forBPM220Input> { new GetFormId_forBPM220Input { pFormName = formName, pEmpNo = empno } };
        if (CallHRMWebService("GetFormId_forBPM220", inputData, out jsonString))
        {
            var outputs = JsonConvert.DeserializeObject<List<HRMWebServiceOutput>>(jsonString);
            foreach (var output in outputs)
            {
                if (output.String[0].ToString() == "Y")
                {
                    var outputString = output.String[1].ToString();

                    if (outputString != "{}")
                    {
                        if (!outputString.Contains("["))
                        {
                            // 反序列化為 JObject 來處理結果
                            var data = JsonConvert.DeserializeObject<JObject>(outputString)["Result"];
                            return new List<GetFormId_forBPM220Data> { data.ToObject<GetFormId_forBPM220Data>() };
                        }

                        return JsonConvert.DeserializeObject<JObject>(outputString)["Result"].ToObject<List<GetFormId_forBPM220Data>>();
                    }
                }
            }
        }

        return null;
    }
    public IEnumerable<GetDetailId_forBPM220Data> GetDetailId_forBPM220(string formName, string docNo)
    {
        var jsonString = string.Empty;
        var inputData = new List<GetDetailId_forBPM220Input> { new GetDetailId_forBPM220Input { pFormName = formName, pDocNo = docNo } };
        if (CallHRMWebService("GetDetailId_forBPM220", inputData, out jsonString))
        {
            var outputs = JsonConvert.DeserializeObject<List<HRMWebServiceOutput>>(jsonString);
            foreach (var output in outputs)
            {
                if (output.String[0].ToString() == "Y")
                {
                    var outputString = output.String[1].ToString();

                    if (outputString != "{}")
                    {
                        if (!outputString.Contains("["))
                        {
                            // 反序列化為 JObject 來處理結果
                            var data = JsonConvert.DeserializeObject<JObject>(outputString)["Result"];
                            return new List<GetDetailId_forBPM220Data> { data.ToObject<GetDetailId_forBPM220Data>() };
                        }

                        return JsonConvert.DeserializeObject<JObject>(outputString)["Result"].ToObject<List<GetDetailId_forBPM220Data>>();
                    }
                }
            }
        }

        return null;
    }
    public string SetRevokeResult(string formId, string sheetNo, string xmlRevokeData, string action, string approveEmployeeCode, string remark)
    {
        var jsonString = string.Empty;
        var inputData = new List<SetRevokeResultInput> { new SetRevokeResultInput { pFormId = formId, pSheetNo = sheetNo, pXmlRevokeData = xmlRevokeData, pAction = action, pApproveEmployeeCode = approveEmployeeCode, pRevokeRemark = remark } };
        if (CallHRMWebService("SetRevokeResult", inputData, out jsonString))
        {
            var outputs = JsonConvert.DeserializeObject<List<HRMWebServiceOutput>>(jsonString);
            foreach (var output in outputs)
            {
                return output.String[0].ToString();
            }
        }

        return "N";
    }
    public string DoRollCall(string employeeId, DateTime beginDate, DateTime endDate)
    {
        var jsonString = string.Empty;
        var inputData = new List<DoRollCallInput> { new DoRollCallInput { pEmployeeId = employeeId, pBeginDate = beginDate, pEndDate = endDate } };
        if (CallHRMWebService("DoRollCall", inputData, out jsonString))
        {
            var outputs = JsonConvert.DeserializeObject<List<HRMWebServiceOutput>>(jsonString);
            foreach (var output in outputs)
            {
                return output.String[0].ToString();
            }
        }

        return "N";
    }
}