using BPM.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Reflection;
using System.Reflection.Emit;
using System.Web;
using System.Windows.Forms;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;

/// <summary>
/// FRM220Service 的摘要描述
/// </summary>
public class FRM220Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly HRMWebService _hrmSrv;
    private readonly ILogService _logSrv;
    private const string FORM_ID = "220";
    public FRM220Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
        _hrmSrv = new HRMWebService();
        _logSrv = new LogService();
    }
    /// <summary>
    /// 取得原表單簽核歷程的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationA(Form220Data formData)
    {
        var listNextUsers = new List<string>();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = @"select NodeName, HandlerAccount from TOPCO_BPM.dbo.APP_EFORM_COMMON c inner join BPMDB.dbo.BPMInstProcSteps s on c.TaskID = s.TaskID where c.FormInstID = @formInstID and s.HumanStep = 1 and AutoProcess = '0' and s.OwnerPositionID is not null";
            var sqlParas = new
            {
                formInstID = formData.FRM220.EssNo,
            };

            var dt = ee.ExecuteDataTable(sql, sqlParas);
            if (dt != null)
            {
                foreach (DataRow dr in dt.Rows)
                {
                    if (!listNextUsers.Contains(dr["HandlerAccount"].ToString()) && !string.IsNullOrEmpty(dr["HandlerAccount"].ToString()))
                    {
                        listNextUsers.Add(dr["HandlerAccount"].ToString());
                    }
                }
            }
        }
        if (listNextUsers.Count == 0)
        {
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EasyFlowConnString))
            {
                var sql = @"select resdd008 from resdd where resdd001 = @formType and resdd002 = @formInstID order by resdd003";

                var formType = string.Empty;
                if (formData.FRM220.FormName == "請假單")
                {
                    formType = "ODMES007";
                }
                if (formData.FRM220.FormName == "加班單(多人多時段)")
                {
                    formType = "ODMES008";
                }
                if (formData.FRM220.FormName == "出勤補登單")
                {
                    formType = "ODMES205";
                }

                var sqlParas = new
                {
                    formInstID = formData.FRM220.EssNo,
                    formType = formType
                };

                var dt = ee.ExecuteDataTable(sql, sqlParas);
                if (dt != null)
                {
                    foreach (DataRow dr in dt.Rows)
                    {
                        if (!listNextUsers.Contains(dr["resdd008"].ToString()) && !string.IsNullOrEmpty(dr["resdd008"].ToString()))
                        {
                            listNextUsers.Add(dr["resdd008"].ToString());
                        }
                    }
                }
            }
        }
        return string.Join(";", listNextUsers);
    }

    #region 處理K2代理
    public bool AddDelegation_K2(string forminstid, string empno, string startdate, string enddate)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
        {
            var sql = @"insert into APP_DELEGATION (CoCode, EmpNo, SysID, BPID, SetFrom, DelegateCoCode, DelegateEmpNo, DelegateStartDate, DelegateEndDate, Status, XDatetime)
select CoCode, EmpNo, SysID, BPID, SetFrom, DelegateCoCode, DelegateEmpNo, @startdate, @enddate, Status, GETDATE() from APP_DELEGATION where EmpNo = @empno and SetFrom like '%' + @forminstid + '%'";
            var sqlParas = new
            {
                forminstid = forminstid,
                empno = empno,
                startdate = startdate,
                enddate = enddate
            };

            return ee.Execute(sql, sqlParas) > 0;
        }
    }
    public bool UpdateDelegation_K2(string forminstid, string empno, string startdate, string enddate)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
        {
            var sql = @"update APP_DELEGATION set DelegateStartDate = @startdate, DelegateEndDate = @enddate, XDatetime = GETDATE() where EmpNo = @empno and SetFrom like '%' + @forminstid + '%'";
            var sqlParas = new
            {
                forminstid = forminstid,
                empno = empno,
                startdate = startdate,
                enddate = enddate
            };

            return ee.Execute(sql, sqlParas) > 0;
        }
    }
    public bool DeleteDelegation_K2(string forminstid, string empno)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
        {
            var sql = @"update APP_DELEGATION set Status = '1', XDatetime = GETDATE() where EmpNo = @empno and SetFrom like '%' + @forminstid + '%'";
            var sqlParas = new
            {
                forminstid = forminstid,
                empno = empno
            };

            return ee.Execute(sql, sqlParas) > 0;
        }
    }

    #endregion

    #region 處理EasyFlow代理

    public bool AddDelegation_EasyFlow(string forminstid, string empno, string startdate, string enddate)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EasyFlowConnString))
        {
            var sql = @"insert into resck
select resck001, resck002, resck003, @resck004, @resck005, resck006, '', resck008, resck009, 'EFNETDB', CREATOR, '0000', @CREATE_DATE, '1', '1', '1' from resck where resck009 like '%' + @forminstid + '%' and resck001 = @empno";
            var sqlParas = new
            {
                resck004 = startdate,
                resck005 = enddate,
                CREATE_DATE = DateTime.Now.ToString("yyyyMMdd"),
                forminstid = forminstid,
                empno = empno
            };

            return ee.Execute(sql, sqlParas) > 0;
        }
    }
    public bool UpdateDelegation_EasyFlow(string forminstid, string empno, string startdate, string enddate)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EasyFlowConnString))
        {
            var sql = @"update resck set resck004 = @startdate, resck005 = @enddate where resck001 = @empno and resck009 like '%' + @forminstid + '%'";
            var sqlParas = new
            {
                forminstid = forminstid,
                empno = empno,
                startdate = startdate,
                enddate = enddate,
            };

            return ee.Execute(sql, sqlParas) > 0;
        }
    }
    public bool DeleteDelegation_EasyFlow(string forminstid, string empno)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EasyFlowConnString))
        {
            var sql = @"delete from resck where resck009 like '%' + @forminstid + '%' and resck001 = @empno";
            var sqlParas = new
            {
                forminstid = forminstid,
                empno = empno
            };

            return ee.Execute(sql, sqlParas) > 0;
        }
    }
    #endregion
    public DataTable GetEmployees(string cocode, string empno, string empname)
    {
        if (new List<string> { "J07", "J10", "J17" }.Contains(cocode))
        {
            var emplst = _hrmSrv.GetCoWorkList(empno);
            return ConvertToDataTable(emplst);
        }
        else
        {
            DataTable dt = new DataTable();
            dt.Columns.Add("empno");
            dt.Columns.Add("empname");
            DataRow dr = dt.NewRow();
            dr["empno"] = empno;
            dr["empname"] = empname;
            dt.Rows.Add(dr);
            dt.AcceptChanges();
            return dt;
        }
    }
    public IEnumerable<CancelForm> GetCancelForms(string formType, string empno)
    {
        var cancelForms = _hrmSrv.GetFormId_forBPM220(formType, empno);

        if (cancelForms != null)
        {
            return cancelForms.Select(s => new CancelForm
            {
                formName = s.FormName,
                formInstID = s.EssNo,
                startDate = !string.IsNullOrEmpty(s.leave_begin_date) ? string.Format("{0}({1}) {2}", s.leave_begin_date.Split(' ')[0], GetWeekByDate(s.leave_begin_date.Split(' ')[0]), s.leave_begin_date.Split(' ')[1]) : s.leave_begin_date,
                dtStartDate = !string.IsNullOrEmpty(s.leave_begin_date) ? Convert.ToDateTime(s.leave_begin_date) : new DateTime(),
                endDate = !string.IsNullOrEmpty(s.leave_end_date) ? string.Format("{0}({1}) {2}", s.leave_end_date.Split(' ')[0], GetWeekByDate(s.leave_end_date.Split(' ')[0]), s.leave_end_date.Split(' ')[1]) : s.leave_end_date,
                dtEndDate = !string.IsNullOrEmpty(s.leave_end_date) ? Convert.ToDateTime(s.leave_end_date) : new DateTime(),
                reason = s.Remark
            });
        }
        else
        {
            return new List<CancelForm>();
        }
    }
    public string SetRevokeResult(string formId, string sheetNo, string xmlRevokeData, string action, string approveEmployeeCode, string remark)
    {
        return _hrmSrv.SetRevokeResult(formId, sheetNo, xmlRevokeData, action, approveEmployeeCode, remark);
    }
    public string DoRollCall(string employeeId, DateTime beginDate, DateTime endDate)
    {
        return _hrmSrv.DoRollCall(employeeId, beginDate, endDate);
    }
    public string CheckATMonthClosed(string empno, string startdate, string enddate)
    {
        return _hrmSrv.CheckATMonthClosed(empno, startdate, enddate);
    }
    public bool IsMatcheCorp(string cocode, string empno, out string empCorpAbbv)
    {
        var hrmEmpData = _hrmSrv.GetEmployeeData(empno);
        empCorpAbbv = hrmEmpData.CorporationName;
        return cocode == hrmEmpData.CorporationCode.Replace("XX", "");
    }
    public IEnumerable<FRM220_D1> GetFRM220_D1ByEssNo(string formtype, string essNo)
    {
        switch (formtype)
        {
            case "請假單":
                formtype = "004";
                break;
            case "加班單(多人多時段)":
                formtype = "009";
                break;
            case "出勤補登單":
                formtype = "008";
                break;
            default:
                break;
        }
        var cancelRecords = _hrmSrv.GetDetailId_forBPM220(formtype, essNo);

        if (cancelRecords != null)
        {
            return cancelRecords.Select(s => new FRM220_D1
            {
                EmpCode = s.EmpCode,
                EmpNamec = s.EmpNamec,
                at_type_name = s.at_type_name,
                leave_date = s.leave_date.ToString("yyyy/MM/dd"),
                begin_time = s.begin_time,
                end_time = s.end_time,
                hours = s.Hours.ToString("0.00"),
                leave_unit = s.leave_unit,
                week = GetWeekByDate(s.leave_date.ToString("yyyy/MM/dd")),
                class_code = s.ClassCode,
                hrm_source_form_id = s.hrm_source_form_id,
                hrm_source_form_detail_id = s.hrm_source_form_detail_id,
                hrm_at_type_id = s.hrm_at_type_id,
                Employeeid = s.EmployeeId
            });
        }
        return new List<FRM220_D1>();
    }
    public DataTable ConvertToDataTable<T>(IEnumerable<T> models)
    {
        DataTable table = new DataTable();

        if (models.Any())
        {
            PropertyInfo[] properties = typeof(T).GetProperties();

            foreach (var property in properties)
            {
                table.Columns.Add(property.Name);
            }
            foreach (var model in models)
            {
                DataRow row = table.NewRow();
                foreach (var property in properties)
                {
                    row[property.Name] = property.GetValue(model);
                }
                table.Rows.Add(row);
            }
        }

        return table;
    }
    public string GetWeekByDate(string date)
    {
        if (!string.IsNullOrEmpty(date))
        {
            DateTime dt = new DateTime();
            DateTime.TryParse(date, out dt);
            if (dt != null)
            {
                string[] weekdays = new string[] { "日", "一", "二", "三", "四", "五", "六" };

                return weekdays[(int)dt.DayOfWeek];
            }
        }
        return "";
    }
}