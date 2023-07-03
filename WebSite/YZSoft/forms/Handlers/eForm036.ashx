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

public class eForm036 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly FRM036Service _frmSrv;
    private readonly IMsgService _msgSrv;
    private readonly ILogService _logSrv;

    public eForm036()
    {
        _dbSrv = new DbService();
        _frmSrv = new FRM036Service(_dbSrv);
        _msgSrv = new MsgService();
        _logSrv = new LogService();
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
            case "E":
                result.DestinationUserE = _frmSrv.GetAllUsersInStationE(formData);
                result.DestinationUserF = _frmSrv.GetAllUsersInStationF(formData);
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.OriSignUsers = _frmSrv.GetOriSignUsers(formData);
                result.OriSignUsersD = _frmSrv.GetOriSignUsersD(formData);
                result.OriSupervisor = _frmSrv.GetOriSupervisor(formData);
                break;
            case "F":
                result.DestinationUserF = _frmSrv.GetAllUsersInStationF(formData);
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.OriSignUsers = _frmSrv.GetOriSignUsers(formData);
                result.OriSignUsersD = _frmSrv.GetOriSignUsersD(formData);
                result.OriSupervisor = _frmSrv.GetOriSupervisor(formData);
                break;
            case "A":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                break;
            case "Finish":
                break;
            default:
                result.DestinationUserE = _frmSrv.GetAllUsersInStationE(formData);
                result.DestinationUserF = _frmSrv.GetAllUsersInStationF(formData);
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.MisAdminBpRoleId = _frmSrv.GetMisAdminBpRoleId(formData);
                result.OriSignUsers = _frmSrv.GetOriSignUsers(formData);
                result.OriSignUsersD = _frmSrv.GetOriSignUsersD(formData);
                result.OriSupervisor = _frmSrv.GetOriSupervisor(formData);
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

        var dt = _frmSrv.GetFormData(Type, Cocode, Empno, FormID, Convert.ToDateTime(StartDate), Convert.ToDateTime(EndDate), FormInstID, Convert.ToDateTime(Date),Systemsubid);
        return dt;
    }
    public object GetControl(HttpContext context)
    {
        var yz = new YZRequest(context);
        var Cocode = yz.GetString("CoCode");
        var SystemId = yz.GetString("SystemId");
        var SystemSubId=yz.GetString("SystemSubId");

        var dt = _frmSrv.GetControl(Cocode, SystemId, SystemSubId);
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
        return _frmSrv.GetReportNo(LoginUser.CoCode, LoginUser.UserID, "", "2");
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
        var dt = _frmSrv.GetWorkData(cocode, empno, docdate, projno, LoginUser);
        return dt;
    }
    public object GetProjects(HttpContext context)
    {
        var yz = new YZRequest(context);
        var QueryDate = yz.GetString("QueryDate");
        return _frmSrv.GetProjects(LoginUser, QueryDate);
    }
    public object GetWorkItems(HttpContext context)
    {
        return _frmSrv.GetWorkItems(LoginUser);
    }
    public object GetWorkTypes(HttpContext context)
    {
        var yz = new YZRequest(context);
        var WorkItemNo = "";
        if (LoginUser.CoCode.Equals("H"))
            WorkItemNo = yz.GetString("WorkItemNo");
        return _frmSrv.GetWorkTypes(LoginUser,WorkItemNo);
    }
    public object ChangeReportData(HttpContext context)
    {
        var formData = GetFormData<Form036Data>();
        return new Result
        {
            success = _frmSrv.ChangeReportData(formData, LoginUser)
        };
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
}

public class PostData
{
    public string CoCode { get; set; }

    public string EmpNo { get; set; }

    public string DocDate { get; set; }

    public string ProjNo { get; set; }
}
public class CheckIsSignUsers
{
    public string D1DocSeq { get; set; }
}