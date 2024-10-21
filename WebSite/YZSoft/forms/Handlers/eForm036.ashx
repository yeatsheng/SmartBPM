<%@ WebHandler Language="C#" Class="eForm036" %>

using System;
using System.Web;
using System.Text;
using System.IO;
using System.Web.UI;
using System.Web.SessionState;
using System.Collections.Generic;
using System.Linq;
using Topco.DAL.Services.DB;
using Topco.Utility.Services;
using Newtonsoft.Json;
using System.Data;

public class eForm036 : YZServiceHandler
{
    private readonly FRM036Service _frmSrv;
    private readonly IMsgService _msgSrv;

    public eForm036()
    {
        _frmSrv = new FRM036Service(_dbSrv);
        _msgSrv = new MsgService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form036Data>();
        var result = new FRM036DestinationUser();
        var bpStation = GetBPstation();
        //新增工作計畫、工作夥伴資料
        if (bpStation == "C" && !string.IsNullOrEmpty(formData.FRM036.ReceiveEmpNo))
        {
            _frmSrv.InsertPlan(formData,LoginUser);
        }

        switch (bpStation)
        {
            case "":
                result.MisAdminBpRoleId = _frmSrv.GetMisAdminBpRoleId(formData);
                if (new List<string> { "2", "1", "4" }.Any(x => formData.FRM036.SystemId == x))
                {
                    //WEB_ERP成本中心主管
                    if (new List<string> { "1" }.Any(x => formData.FRM036.SystemId == x))
                    {
                        result.CDeptNoLeadersD = _frmSrv.GetCDeptNoLeadersD(formData);
                        result.CDeptNoLeaders = _frmSrv.GetCDeptNoLeaders(formData);
                    }
                    result.OriSignUsers = _frmSrv.GetOriSignUsers(formData);
                    result.OriSupervisor = _frmSrv.GetOriSupervisor(formData);
                    result.OriSignUsersD = _frmSrv.GetOriSignUsersD(formData);
                    result.DestinationUserF = _frmSrv.GetAllUsersInStationF(formData);
                }
                else
                {
                    result.OriSupervisor = _frmSrv.GetOriSupervisor(formData);
                }
                result.DestinationUserE = _frmSrv.GetAllUsersInStationE(formData);
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                break;
            case "I":
                result.OriSupervisor = _frmSrv.GetOriSupervisor(formData);
                result.DestinationUserE = _frmSrv.GetAllUsersInStationE(formData);
                if (new List<string> { "2", "1", "4" }.Any(x => formData.FRM036.SystemId == x))
                {
                    result.DestinationUserF = _frmSrv.GetAllUsersInStationF(formData);
                }
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                break;
            case "E":
                result.OriSupervisor = _frmSrv.GetOriSupervisor(formData);
                if (new List<string> { "2", "1", "4" }.Any(x => formData.FRM036.SystemId == x))
                {
                    result.DestinationUserF = _frmSrv.GetAllUsersInStationF(formData);
                }
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                break;
            default:
                break;
        }

        return result;
    }

    public object GetFormData(HttpContext context)
    {
        var yz = new YZRequest(context);
        var Type = yz.GetString("Type");
        var Cocode = yz.GetString("CoCode");
        var Empno = yz.GetString("EmpNo");
        var FormID=yz.GetString("FormID");
        var StartDate=yz.GetString("StartDate");
        var EndDate = yz.GetString("EndDate");
        var FormInstID = yz.GetString("FormInstID");
        var Date = yz.GetString("Date");
        var Systemsubid = yz.GetString("Systemsubid");

        var dt = _frmSrv.GetFormData(Type,  Cocode, Empno, FormID, Convert.ToDateTime(StartDate), Convert.ToDateTime(EndDate), FormInstID, Convert.ToDateTime(Date),Systemsubid);
        return dt;
    }
    public object GetControl(HttpContext context)
    {
        var yz = new YZRequest(context);
        var Cocode = yz.GetString("CoCode");
        var SystemId = yz.GetString("SystemId");
        var SystemSubId=yz.GetString("SystemSubId");

        var dt = _frmSrv.GetControl(Cocode, SystemId, SystemSubId);
        DataColumn dc = new DataColumn();
        dc.ColumnName = "ChangeColumnNameN";
        dt.Columns.Add(dc);
        foreach (DataRow row in dt.Rows)
        {
            row["ChangeColumnNameN"] = PageLangs.Get(row["ChangeColumnKey"].ToString(), row["ChangeColumnName"].ToString());
        }

        return dt;
    }

    public object GetDocType(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cocode = yz.GetString("CoCode");
        var empno = yz.GetString("Empno");
        var systemid = yz.GetString("SystemId");

        var uc = new UserControl();
        var ucAtcDocType = uc.LoadControl("~/YZSoft/forms/CommonUILibrary/eform036/UcAtcDocType.ascx");//載入對應的控件
        var ucType = ucAtcDocType.GetType();//取得對應控件的型態
        var html = string.Empty;

        ucType.GetProperty("CoCode").SetValue(ucAtcDocType, cocode, null);//設定控件的屬性
        ucType.GetProperty("Empno").SetValue(ucAtcDocType, empno, null);//設定控件的屬性
        ucType.GetProperty("SystemId").SetValue(ucAtcDocType, systemid, null);//設定控件的屬性
        ucAtcDocType.DataBind();//控件綁定

        using (var myTextWriter = new StringWriter(new StringBuilder()))
        using (var myWriter = new HtmlTextWriter(myTextWriter))
        {
            ucAtcDocType.RenderControl(myWriter);//輸出控件html格式
            html = myTextWriter.ToString();
        }

        return html;
    }
    public object GetCostCentre(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cocode = yz.GetString("CoCode");

        var uc = new UserControl();
        var ucAtcCostCentre = uc.LoadControl("~/YZSoft/forms/CommonUILibrary/eform036/UcAtcCostCentre.ascx");//載入對應的控件
        var ucType = ucAtcCostCentre.GetType();//取得對應控件的型態
        var html = string.Empty;

        ucType.GetProperty("CoCode").SetValue(ucAtcCostCentre, cocode, null);//設定控件的屬性
        ucAtcCostCentre.DataBind();//控件綁定

        using (var myTextWriter = new StringWriter(new StringBuilder()))
        using (var myWriter = new HtmlTextWriter(myTextWriter))
        {
            ucAtcCostCentre.RenderControl(myWriter);//輸出控件html格式
            html = myTextWriter.ToString();
        }

        return html;
    }
    public object GetReportNo(HttpContext context)
    {
        return _frmSrv.GetReportNo(LoginUser.CoCode, LoginUser.UserID, "", "2","NEW");
    }
    public object GetWorkData(HttpContext context)
    {
        var yz = new YZRequest(context);
        var json = yz.GetPostData();
        var data = JsonConvert.DeserializeObject<PostData>(json);
        var cocode = data.CoCode;
        var empno = data.EmpNo;
        var docdate = data.DocDate;
        var projno = data.ProjNo;
        var reportno = data.ReportNo;
        var dt = _frmSrv.GetWorkData(cocode, empno, docdate, projno, reportno, LoginUser);
        return dt;
    }
    public object CheckIsSignUsers(HttpContext context)
    {
        var yz = new YZRequest(context);
        var EmpNo = yz.GetString("EmpNo");
        var formData = GetFormData<Form036Data>();
        var result = new CheckIsSignUsers();
        result.D1DocSeq = _frmSrv.CheckIsSignUsers(formData, EmpNo);
        return result;
    }
    #region 已註解程式
    //public object GetProjects(HttpContext context)
    //{
    //    var yz = new YZRequest(context);
    //    var QueryDate = yz.GetString("QueryDate");
    //    var Type = yz.GetString("Type");
    //    return _frmSrv.GetProjects(LoginUser, QueryDate, Type);
    //}
    //public object GetWorkItems(HttpContext context)
    //{
    //    return _frmSrv.GetWorkItems(LoginUser);
    //}
    //public object GetWorkTypes(HttpContext context)
    //{
    //    var yz = new YZRequest(context);
    //    var WorkItemNo = yz.GetString("WorkItemNo");
    //    var ProjNo = yz.GetString("ProjNo");
    //    return _frmSrv.GetWorkTypes(LoginUser,WorkItemNo,ProjNo);
    //}
    //public object ChangeReportData(HttpContext context)
    //{
    //    var formData = GetFormData<Form036Data>();
    //    return new Result
    //    {
    //        success = _frmSrv.ChangeReportData(formData, LoginUser)
    //    };
    //}
    #endregion
}

public class PostData
{
    public string CoCode { get; set; }

    public string EmpNo { get; set; }

    public string DocDate { get; set; }

    public string ProjNo { get; set; }

    public string ReportNo { get; set; }
}
public class CheckIsSignUsers
{
    public string D1DocSeq { get; set; }
}