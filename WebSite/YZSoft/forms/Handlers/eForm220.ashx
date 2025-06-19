<%@ WebHandler Language="C#" Class="eForm220" %>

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
using System.Xml;
using System.Xml.Linq;

public class eForm220 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly IEncryptService _encryptSrv;
    private readonly IConfigService _configSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private readonly ILogService _logSrv;
    private readonly FRM220Service _frmSrv;

    public eForm220()
    {
        _dbSrv = new DbService();
        _encryptSrv = new EncryptService();
        _configSrv = new ConfigService();
        _bpmClientSrv = new BPMClientService();
        _logSrv = new LogService();
        _frmSrv = new FRM220Service(_dbSrv);
    }
    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form220Data>();
        var result = new FRM220DestinationUser();
        var bpStation = GetBPstation();
        var forminstid = formData.APP_EFORM_COMMON.FormInstID;
        var essno = formData.FRM220.EssNo;
        var empno = formData.FRM220.EmpCode;

        switch (bpStation)
        {
            default:
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                break;
        }

        var dtStartDate = new DateTime();
        var dtEndDate = new DateTime();
        if (formData.FRM220_D1.Any())
        {
            var dts = new List<DateTime>();
            foreach (var model in formData.FRM220_D1)
            {
                dts.Add(DateTime.Parse(string.Format("{0} {1}:00", model.leave_date, model.begin_time)));
                if (!string.IsNullOrEmpty(model.end_time))
                {
                    dts.Add(DateTime.Parse(string.Format("{0} {1}:00", model.leave_date, model.end_time)));
                }
            }
            dtStartDate = dts.Min();
            dtEndDate = dts.Max();
            result.earliest_detail_date = string.Format("{0}({1}) {2}", dts.Min().ToString("yyyy/MM/dd"), _frmSrv.GetWeekByDate(dts.Min().ToString("yyyy/MM/dd")), dts.Min().ToString("HH:mm"));
            result.latest_detail_date = string.Format("{0}({1}) {2}", dts.Max().ToString("yyyy/MM/dd"), _frmSrv.GetWeekByDate(dts.Max().ToString("yyyy/MM/dd")), dts.Max().ToString("HH:mm"));
        }

        result.CallHRMResult = "Y";
        //簽核
        if (bpStation == "A")
        {
            //由階層主管關卡歸檔
            var destinationUsers = result.DestinationUserA.Split(';');
            var lastUser = destinationUsers.Any() ? destinationUsers[destinationUsers.Length - 1] : string.Empty;
            //歸檔
            if (LoginUser.UserID == lastUser)
            {
                var efFormId = GetBPMFormID(formData.FRM220.FormName);
                foreach (var frm220d1 in formData.FRM220_D1)
                {
                    var revokeData = ConvertSetRevokeResultXML(new SetRevokeResultSchema
                    {
                        ef_form_id = efFormId,
                        ef_sheet_no = forminstid,
                        detail = frm220d1
                    });
                    //1. 更新撤銷狀態SetRevokeResult 
                    if (_frmSrv.SetRevokeResult(efFormId, forminstid, revokeData, "Agree", formData.APP_EFORM_COMMON.XUser, formData.FRM220.remark) == "N" && result.CallHRMResult == "Y")
                    {
                        result.CallHRMResult = "N";
                    }
                    _logSrv.Log(LogLevel.Information, string.Format("Call SetRevokeResult, forminstid= {0}, revokeData= {1}", forminstid, revokeData));
                }
                //2. 自動點名DoRollCall 
                var mBeginDate = Convert.ToDateTime(formData.FRM220.leave_begin_date.Substring(0, 10));
                var mEndDate = !string.IsNullOrEmpty(formData.FRM220.leave_end_date) ? Convert.ToDateTime(formData.FRM220.leave_end_date.Substring(0, 10)) : mBeginDate;
                if (formData.FRM220_D1.Any())
                {
                    _frmSrv.DoRollCall(formData.FRM220_D1.First().Employeeid, mBeginDate, mEndDate);
                }
                //3. 取消請假單 刪除EF與K2代理
                if (formData.FRM220.FormName == "請假單")
                {
                    var allCancelForms = _frmSrv.GetCancelForms("004", empno);
                    if (allCancelForms.Where(w => w.formInstID == essno).Any())
                    {
                        var cancelForm = allCancelForms.Where(w => w.formInstID == essno).First();
                        if (cancelForm.startDate == result.earliest_detail_date && cancelForm.endDate == result.latest_detail_date)
                        {
                            //刪除代理設定
                            if (_frmSrv.DeleteDelegation_K2(essno, empno))
                            {
                                _logSrv.Log(LogLevel.Information, string.Format("刪除代理設定(K2)完成, forminstid= {0}, empno= {1}", essno, empno));
                            }
                            if (_frmSrv.DeleteDelegation_EasyFlow(essno, empno))
                            {
                                _logSrv.Log(LogLevel.Information, string.Format("刪除代理設定(EasyFlow)完成, forminstid= {0}, empno= {1}", essno, empno));
                            }
                        }
                        else
                        {
                            var cancelFormDatetimeList = GetDatetimeListByStartAndEnd(cancelForm.dtStartDate, cancelForm.dtEndDate);
                            foreach (var frm220d1 in formData.FRM220_D1)
                            {
                                if (cancelFormDatetimeList.Where(w => w.ToString("yyyy/MM/dd") == frm220d1.leave_date).Any())
                                {
                                    cancelFormDatetimeList.Remove(cancelFormDatetimeList.Where(w => w.ToString("yyyy/MM/dd") == frm220d1.leave_date).First());
                                }
                            }

                            if (_frmSrv.UpdateDelegation_K2(essno, empno, cancelFormDatetimeList.Min().ToString("yyyy/MM/dd HH:mm:ss"), cancelFormDatetimeList.Max().ToString("yyyy/MM/dd HH:mm:ss")))
                            {
                                _logSrv.Log(LogLevel.Information, string.Format("更新代理設定(K2)完成, forminstid= {0}, empno= {1}, startdate= {2}, startdate= {3}", essno, empno, dtStartDate.ToString("yyyyMMdd HH:mm:ss"), dtEndDate.ToString("yyyyMMdd HH:mm:ss")));
                            }
                            if (_frmSrv.UpdateDelegation_EasyFlow(essno, empno, cancelFormDatetimeList.Min().ToString("yyyyMMddHHmmss"), cancelFormDatetimeList.Max().ToString("yyyyMMddHHmmss")))
                            {
                                _logSrv.Log(LogLevel.Information, string.Format("更新代理設定(Easyflow)完成, forminstid= {0}, empno= {1}, startdate= {2}, startdate= {3}", essno, empno, dtStartDate.ToString("yyyyMMdd HH:mm:ss"), dtEndDate.ToString("yyyyMMdd HH:mm:ss")));
                            }
                        }
                    }
                }
            }
        }

        return result;
    }
    public object UpdateFormData(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form220Data>();
        var result = new FRM220DestinationUser();
        var bpStation = GetBPstation();
        var forminstid = formData.APP_EFORM_COMMON.FormInstID;

        //開始關卡
        if (bpStation == "")
        {
            var efFormId = GetBPMFormID(formData.FRM220.FormName);
            foreach (var frm220d1 in formData.FRM220_D1)
            {
                var revokeData = ConvertSetRevokeResultXML(new SetRevokeResultSchema
                {
                    ef_form_id = efFormId,
                    ef_sheet_no = forminstid,
                    detail = frm220d1
                });
                //1. 更新撤銷狀態SetRevokeResult
                _frmSrv.SetRevokeResult(efFormId, forminstid, revokeData, "Create", formData.APP_EFORM_COMMON.ApplyEmpNo, formData.FRM220.remark);
            }
        }

        return result;
    }
    public object RecedeApplyHandle(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form220Data>();
        var bpStation = GetBPstation();
        var forminstid = formData.APP_EFORM_COMMON.FormInstID;

        foreach (var frm220d1 in formData.FRM220_D1)
        {
            var efFormId = GetBPMFormID(formData.FRM220.FormName);
            var revokeData = ConvertSetRevokeResultXML(new SetRevokeResultSchema
            {
                ef_form_id = efFormId,
                ef_sheet_no = forminstid,
                detail = frm220d1
            });
            //1. 更新撤銷狀態SetRevokeResult
            _frmSrv.SetRevokeResult(efFormId, forminstid, revokeData, "Disagree", formData.FRM220.EmpCode, formData.FRM220.remark);
        }

        return true;
    }


    public object ValidateFormData(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form220Data>();
        var result = new FRM220Vaildation
        {
            attendanceClosed = "Y"
        };
        var cocode = formData.APP_EFORM_COMMON.Cocode;
        var empno = formData.FRM220.EmpCode;

        //判斷考勤是否關帳
        foreach (var model in formData.FRM220_D1)
        {
            if (_frmSrv.CheckATMonthClosed(empno, model.leave_date, model.leave_date) == "N")
            {
                result.attendanceClosed = "N";
                break;
            }
        }

        //檢核[員工]所屬公司別
        var formCorp = string.Empty;
        if (_frmSrv.IsMatcheCorp(cocode, empno, out formCorp))
        {
            result.MathchedCorp = "Y";
        }
        else
        {
            result.MathchedCorp = "N";
        }


        return result;
    }

    public object GetCancelForms(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var empno = yzReq.GetString("empno");
        var formtype = yzReq.GetString("formtype");
        List<CancelForm> result = new List<CancelForm>();
        if (formtype != "All")
        {
            result = _frmSrv.GetCancelForms(formtype, empno).ToList();
        }
        else
        {
            result = _frmSrv.GetCancelForms("000", empno).ToList();
        }

        return result;
    }
    public object GetCancelRecords(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formName = yzReq.GetString("formname");
        var formInstID = yzReq.GetString("forminstid");
        if (!string.IsNullOrEmpty(formInstID))
        {
            return _frmSrv.GetFRM220_D1ByEssNo(formName, formInstID).Select(s =>
            {
                switch (s.class_code)
                {
                    case "1":
                        s.class_code_text = "上班";
                        break;
                    case "2":
                        s.class_code_text = "下班";
                        break;
                    case "3":
                        s.class_code_text = "休息開始";
                        break;
                    case "4":
                        s.class_code_text = "休息結束";
                        break;
                    default:
                        break;
                }
                return s;
            });
        }

        return null;
    }
    public string ConvertSetRevokeResultXML(SetRevokeResultSchema data)
    {
        return ObjectToXml(new
        {
            ef_form_id = data.ef_form_id,
            ef_sheet_no = data.ef_sheet_no,
            leave_date = data.detail.leave_date.Replace("/", ""),
            begin_time = !string.IsNullOrEmpty(data.detail.begin_time) ? data.detail.begin_time.Replace(":", "") : "",
            end_time = !string.IsNullOrEmpty(data.detail.end_time) ? data.detail.end_time.Replace(":", "") : "",
            hours = data.detail.hours,
            leave_unit = data.detail.leave_unit,
            class_code = data.detail.class_code,
            hrm_source_form_id = data.detail.hrm_source_form_id,
            hrm_source_form_detail_id = data.detail.hrm_source_form_detail_id,
            hrm_at_type_id = data.detail.hrm_at_type_id,
            Employeeid = data.detail.Employeeid,
        });
    }

    public string ObjectToXml<T>(T data, string tableName = "Table1")
    {
        // 建立DataSet和DataTable
        System.Data.DataSet ds = new System.Data.DataSet("NewDataSet");
        System.Data.DataTable dt = new System.Data.DataTable(tableName);

        // 加入固定欄位
        dt.Columns.Add("ef_form_id", typeof(string));
        dt.Columns.Add("ef_sheet_no", typeof(string));
        dt.Columns.Add("leave_date", typeof(string));
        dt.Columns.Add("begin_time", typeof(string));
        dt.Columns.Add("end_time", typeof(string));
        dt.Columns.Add("hours", typeof(string));
        dt.Columns.Add("leave_unit", typeof(string));
        dt.Columns.Add("class_code", typeof(string));
        dt.Columns.Add("hrm_source_form_id", typeof(string));
        dt.Columns.Add("hrm_source_form_detail_id", typeof(string));
        dt.Columns.Add("hrm_at_type_id", typeof(string));
        dt.Columns.Add("Employeeid", typeof(string));

        // 將資料加入DataTable
        System.Data.DataRow row = dt.NewRow();
        var properties = typeof(T).GetProperties();
        foreach (var prop in properties)
        {
            if (dt.Columns.Contains(prop.Name))
            {
                row[prop.Name] = prop.GetValue(data) ?? DBNull.Value;
            }
        }
        dt.Rows.Add(row);
        ds.Tables.Add(dt);

        // 建立MemoryStream來處理UTF-8編碼
        using (MemoryStream ms = new MemoryStream())
        {
            // 設定XML編碼為UTF-8
            var settings = new XmlWriterSettings
            {
                Encoding = Encoding.UTF8,
                Indent = true,
                OmitXmlDeclaration = false
            };

            using (var xw = XmlWriter.Create(ms, settings))
            {
                // 寫入XML宣告
                xw.WriteStartDocument();
                xw.WriteStartElement("DataSet");

                // 寫入Schema
                xw.WriteStartElement("xs", "schema", "http://www.w3.org/2001/XMLSchema");
                xw.WriteAttributeString("id", "NewDataSet");
                xw.WriteAttributeString("xmlns", "");
                xw.WriteAttributeString("xmlns", "xs", null, "http://www.w3.org/2001/XMLSchema");
                xw.WriteAttributeString("xmlns", "msdata", null, "urn:schemas-microsoft-com:xml-msdata");

                // Schema Root Element
                xw.WriteStartElement("xs", "element", null);
                xw.WriteAttributeString("name", "NewDataSet");
                xw.WriteAttributeString("msdata", "IsDataSet", null, "true");
                xw.WriteAttributeString("msdata", "UseCurrentLocale", null, "true");

                // ComplexType
                xw.WriteStartElement("xs", "complexType", null);
                xw.WriteStartElement("xs", "choice", null);
                xw.WriteAttributeString("minOccurs", "0");
                xw.WriteAttributeString("maxOccurs", "unbounded");

                // Table Element
                xw.WriteStartElement("xs", "element", null);
                xw.WriteAttributeString("name", tableName);

                xw.WriteStartElement("xs", "complexType", null);
                xw.WriteStartElement("xs", "sequence", null);

                // 寫入固定欄位定義            
                xw.WriteStartElement("xs", "element", null);
                xw.WriteAttributeString("name", "ef_form_id");
                xw.WriteAttributeString("type", "xs:string");
                xw.WriteAttributeString("minOccurs", "0");
                xw.WriteEndElement();

                xw.WriteStartElement("xs", "element", null);
                xw.WriteAttributeString("name", "ef_sheet_no");
                xw.WriteAttributeString("type", "xs:string");
                xw.WriteAttributeString("minOccurs", "0");
                xw.WriteEndElement();

                xw.WriteStartElement("xs", "element", null);
                xw.WriteAttributeString("name", "leave_date");
                xw.WriteAttributeString("type", "xs:string");
                xw.WriteAttributeString("minOccurs", "0");
                xw.WriteEndElement();

                xw.WriteStartElement("xs", "element", null);
                xw.WriteAttributeString("name", "begin_time");
                xw.WriteAttributeString("type", "xs:string");
                xw.WriteAttributeString("minOccurs", "0");
                xw.WriteEndElement();

                xw.WriteStartElement("xs", "element", null);
                xw.WriteAttributeString("name", "end_time");
                xw.WriteAttributeString("type", "xs:string");
                xw.WriteAttributeString("minOccurs", "0");
                xw.WriteEndElement();

                xw.WriteStartElement("xs", "element", null);
                xw.WriteAttributeString("name", "hours");
                xw.WriteAttributeString("type", "xs:string");
                xw.WriteAttributeString("minOccurs", "0");
                xw.WriteEndElement();

                xw.WriteStartElement("xs", "element", null);
                xw.WriteAttributeString("name", "leave_unit");
                xw.WriteAttributeString("type", "xs:string");
                xw.WriteAttributeString("minOccurs", "0");
                xw.WriteEndElement();

                xw.WriteStartElement("xs", "element", null);
                xw.WriteAttributeString("name", "class_code");
                xw.WriteAttributeString("type", "xs:string");
                xw.WriteAttributeString("minOccurs", "0");
                xw.WriteEndElement();

                xw.WriteStartElement("xs", "element", null);
                xw.WriteAttributeString("name", "hrm_source_form_id");
                xw.WriteAttributeString("type", "xs:string");
                xw.WriteAttributeString("minOccurs", "0");
                xw.WriteEndElement();

                xw.WriteStartElement("xs", "element", null);
                xw.WriteAttributeString("name", "hrm_source_form_detail_id");
                xw.WriteAttributeString("type", "xs:string");
                xw.WriteAttributeString("minOccurs", "0");
                xw.WriteEndElement();

                xw.WriteStartElement("xs", "element", null);
                xw.WriteAttributeString("name", "hrm_at_type_id");
                xw.WriteAttributeString("type", "xs:string");
                xw.WriteAttributeString("minOccurs", "0");
                xw.WriteEndElement();

                xw.WriteStartElement("xs", "element", null);
                xw.WriteAttributeString("name", "Employeeid");
                xw.WriteAttributeString("type", "xs:string");
                xw.WriteAttributeString("minOccurs", "0");
                xw.WriteEndElement();

                // 結束Schema定義
                xw.WriteEndElement(); // sequence
                xw.WriteEndElement(); // complexType
                xw.WriteEndElement(); // element (table)
                xw.WriteEndElement(); // choice
                xw.WriteEndElement(); // complexType
                xw.WriteEndElement(); // element (root)
                xw.WriteEndElement(); // schema

                // 寫入diffgram
                xw.WriteStartElement("diffgr", "diffgram", "urn:schemas-microsoft-com:xml-diffgram-v1");
                xw.WriteAttributeString("xmlns", "msdata", null, "urn:schemas-microsoft-com:xml-msdata");

                xw.WriteStartElement("NewDataSet");

                // 寫入資料列
                xw.WriteStartElement("Table1");
                xw.WriteAttributeString("diffgr", "id", null, tableName + "1");
                xw.WriteAttributeString("msdata", "rowOrder", null, "0");
                xw.WriteAttributeString("diffgr", "hasChanges", null, "inserted");

                foreach (System.Data.DataColumn col in dt.Columns)
                {
                    if (!row.IsNull(col))
                    {
                        xw.WriteStartElement(col.ColumnName);
                        xw.WriteString(row[col].ToString());
                        xw.WriteEndElement();
                    }
                }

                xw.WriteEndElement(); // tableName
                xw.WriteEndElement(); // NewDataSet
                xw.WriteEndElement(); // diffgram
                xw.WriteEndElement(); // DataSet
                xw.Flush();
            }

            // 將MemoryStream轉換為string
            ms.Position = 0;
            using (StreamReader sr = new StreamReader(ms, Encoding.UTF8))
            {
                return sr.ReadToEnd();
            }
        }
    }
    public string GetBPMFormID(string formName)
    {
        _logSrv.Log(LogLevel.Information, string.Format("Call GetBPMFormID, formName= {0}", formName));
        if (formName == "請假單")
        {
            return "BPM004";
        }
        if (formName == "出勤補登單")
        {
            return "BPM008";
        }
        if (formName == "加班單(多人多時段)")
        {
            return "BPM009";
        }
        return formName;
    }
    private List<DateTime> GetDatetimeListByStartAndEnd(DateTime start, DateTime end)
    {
        // 檢查輸入參數
        if (end < start)
        {
            throw new ArgumentException("結束日期不能早於開始日期");
        }

        var dateList = new List<DateTime>();

        // 遍歷每一天並加入清單中
        for (var date = start.Date; date <= end.Date; date = date.AddDays(1))
        {
            dateList.Add(date);
        }

        return dateList;
    }
}