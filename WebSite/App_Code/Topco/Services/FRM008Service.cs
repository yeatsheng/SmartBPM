using HRMWebServiceModel;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Reflection;
using System.Web;
using System.Web.UI.WebControls;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;

/// <summary>
/// FRM006Service 的摘要描述
/// </summary>
public class FRM008Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "008";
    public FRM008Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }
    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationF(Form008Data formData)
    {
        var bpChainId = "supers-6";
        var applicantAdmRank = 9;
        var regdays = 1;
        var isDelay = false;
        var isStaff = false;
        var appendChairman = false;
        switch (formData.APP_EFORM_COMMON.Cocode)
        {
            case "H":
                if (applicantAdmRank > 6)
                {
                    if (regdays <= 1)
                    {
                        bpChainId = "supers-6";
                    }
                    if (regdays >= 2 && regdays <= 5)
                    {
                        bpChainId = "supers-5";
                    }
                    if (5 < regdays)
                    {
                        bpChainId = "supers-3";
                    }
                }
                if (4 <= applicantAdmRank && applicantAdmRank <= 6)
                {
                    if (regdays > 3)
                    {
                        bpChainId = "supers-0";
                    }
                }
                if (1 <= applicantAdmRank && applicantAdmRank <= 3)
                {
                    if (regdays > 3)
                    {
                        bpChainId = "supers-0";
                    }
                }
                break;
            case "M":
                if (applicantAdmRank > 6)
                {
                    if (regdays > 3 || isDelay)
                    {
                        bpChainId = "supers-3";
                    }
                    else if (regdays <= 3)
                    {
                        bpChainId = "supers-4";
                    }
                }
                if (applicantAdmRank == 5 || applicantAdmRank == 6)
                {
                    bpChainId = "supers-3";
                }
                if (applicantAdmRank <= 4)
                {
                    bpChainId = "supers-1";
                }
                break;
            case "T":
            case "Z":
                if (isDelay)
                {
                    bpChainId = "supers-3";
                }
                else
                {
                    bpChainId = "supers-5";
                }
                break;
            case "P":
                if (applicantAdmRank > 6)
                {
                    bpChainId = "supers-3";
                }
                if (applicantAdmRank == 5 || applicantAdmRank == 6)
                {
                    if (regdays > 3)
                    {
                        if (isStaff)
                        {
                            bpChainId = "supers-0";
                        }
                        else
                        {
                            bpChainId = "supers-2";
                        }
                    }
                    else if (regdays <= 3)
                    {
                        bpChainId = "supers-3";
                    }
                }
                if (applicantAdmRank <= 4)
                {
                    bpChainId = "supers-0";
                    appendChairman = true;
                }
                break;
            default:
                if (applicantAdmRank > 6)
                {
                    if (regdays <= 1)
                    {
                        bpChainId = "supers-6";
                    }
                    if (regdays > 1 && regdays <= 3)
                    {
                        bpChainId = "supers-5";
                    }
                    if (regdays > 3 && regdays <= 5)
                    {
                        bpChainId = "supers-4";
                    }
                    if (regdays > 5)
                    {
                        bpChainId = "supers-3";
                    }
                }
                if (applicantAdmRank == 5 || applicantAdmRank == 6)
                {
                    if (regdays <= 3)
                    {
                        if (isStaff)
                        {
                            bpChainId = "supers-4";
                        }
                        else
                        {
                            bpChainId = "supers-3";
                        }
                    }
                    if (regdays > 3)
                    {
                        if (isStaff)
                        {
                            bpChainId = "supers-0";
                        }
                        else
                        {
                            bpChainId = "supers-2";
                        }
                    }
                }
                if (applicantAdmRank <= 4)
                {
                    bpChainId = "supers-0";
                    appendChairman = true;
                }

                break;
        }



        if (isDelay)
        {
            if (new List<string> { "supers-6", "supers-5", "supers-4"}.Contains(bpChainId))
            {
                bpChainId = "supers-3";
            }
        }

        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);

        if (appendChairman)
        {
            var chairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman");//公司董事長
            nextUsers += chairman;
        }

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    public string GetOpenDay(string cocode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = @"select openday from FRM008_R1 where cocode = @cocode";
            var sqlParams = new
            {
                cocode = cocode
            };
            return Convert.ToString(ee.ExecuteScalar(sql, sqlParams));
        }
    }
    public DataTable GetCoWorkList(string empno)
    {
        var hrmSrv = new HRMWebService();
        var emplst = hrmSrv.GetCoWorkList(empno);
        return ConvertToDataTable(emplst);
    }
    public DataTable GetAttesterList(string cocode, string includeHigh)
    {
        cocode = cocode.Length == 3 ? cocode : cocode.ToUpper() + "XX";
        var hrmSrv = new HRMWebService();
        var attesterList = hrmSrv.GetAttesterList(cocode, includeHigh);
        return ConvertToDataTable(attesterList);
    }
    public bool CheckDuplicateRegdate(string cocode, string deptno, string empno, string regdates, string regdatee)
    {
        cocode = cocode.Length == 3 ? cocode : cocode.ToUpper() + "XX";
        var hrmSrv = new HRMWebService();
        var attendanceReasonDatas = hrmSrv.GetAttendanceReasonData(cocode, empno, regdates, regdatee);
        if (true)
        {
            return true;
        }
        return false;
    }
    public List<ListItem> GetHours()
    {
        var returnValues = new List<ListItem>();
        for (int i = 0; i < 24; i++)
        {
            returnValues.Add(new ListItem { Value = i.ToString("00"), Text = i.ToString("00") });
        }
        return returnValues;
    }
    public List<ListItem> GetMinutes()
    {
        var returnValues = new List<ListItem>();
        for (int i = 0; i < 60; i++)
        {
            returnValues.Add(new ListItem { Value = i.ToString("00"), Text = i.ToString("00") });
        }
        return returnValues;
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
}