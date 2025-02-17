<%@ WebHandler Language="C#" Class="eForm049" %>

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

public class eForm049 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly FRM049Service _frmSrv;
    private readonly IMsgService _msgSrv;
    private readonly ILogService _logSrv;

    public eForm049()
    {
        _dbSrv = new DbService();
        _frmSrv = new FRM049Service(_dbSrv);
        _msgSrv = new MsgService();
        _logSrv = new LogService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form049Data>();
        var result = new FRM049DestinationUser();
        var StationD = !string.IsNullOrEmpty( _frmSrv.GetAllUsersInStationD(formData, LoginUser)) ?  _frmSrv.GetAllUsersInStationD(formData, LoginUser) : ""; //階層主管關卡簽核人
        var UserD = StationD.Split(';').ToList();
        var LastUserD = _frmSrv.GetIsReportTo(formData, LoginUser) == "1" ? UserD[UserD.Count - 1] : null; //取得階層主管關卡最後一位簽核人

        switch (GetBPstation())
        {
            case "A":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData, LoginUser);
                result.DestinationUserC = _frmSrv.GetAllUsersInStationC(formData, LoginUser);
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData, LoginUser);
                break;
            case "B":
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData, LoginUser);
                    result.DestinationUserE = _frmSrv.GetAllUsersInStationE(formData, LoginUser);
                result.DestinationUserC = _frmSrv.GetAllUsersInStationC(formData, LoginUser);
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData, LoginUser);
                break;
            case "C":
                result.DestinationUserC = _frmSrv.GetAllUsersInStationC(formData, LoginUser);
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData, LoginUser);
                break;
            case "D":
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData, LoginUser);
                result.DestinationUserE = _frmSrv.GetAllUsersInStationE(formData, LoginUser);
                result.IsGoToGPChairman = _frmSrv.GetIsGoToGPChairman(formData, LoginUser);
                break;
            case "G":
            case "E":
                result.DestinationUserE = _frmSrv.GetAllUsersInStationE(formData, LoginUser);
                break;
            case "F":
            case "J":
            case "H":
            case "I":
            case "Finish":
                break;
            default:
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData, LoginUser);
                result.DestinationUserC = _frmSrv.GetAllUsersInStationC(formData, LoginUser);
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData, LoginUser);
                result.DestinationUserE = _frmSrv.GetAllUsersInStationE(formData, LoginUser);
                result.IsGoToGPChairman = _frmSrv.GetIsGoToGPChairman(formData, LoginUser);
                result.ReportToPreSigner = LastUserD;
                result.HasReportToBtn = _frmSrv.GetIsReportTo(formData, LoginUser);
                break;
        }

        return result;
    }

    private object SendRemindEmail(HttpContext context)
    {
        var formData = GetFormData<Form049Data>();
        var mailContent = GetEmailContent_049(formData);
        var receiver = _frmSrv.GetReceiver(formData);
        try
        {
            return new ResultData
            {
                success = _msgSrv.Send(new MessageModel
                {
                    CoCode = formData.APP_EFORM_COMMON.Cocode,
                    ExtKey = formData.APP_EFORM_COMMON.FormInstID,
                    MsgFormat = BodyFormat.Html,
                    XUser = YZAuthHelper.LoginUserAccount,
                    XDateTime = DateTime.Now,
                    SUser = YZAuthHelper.LoginUserAccount,
                    MsgStatus = RemindMessageStatus.Active,
                    MsgType = RemindType.EMail,
                    Category = "eForm049Reminder",
                    ExecDate = DateTime.Now,
                    Receiver = string.Join(";", receiver),
                    Subject = string.Format("職務異動通知_{0}", formData.FRM049.ChangeEmpName),
                    Body = mailContent.ToString()
                })
            };
        }
        catch (Exception ex)
        {
            _logSrv.Log(LogLevel.Information, ex, string.Format("發起職務異動簽呈通知失敗：{0} {1}",
               formData.APP_EFORM_COMMON.FormInstID, formData.APP_EFORM_COMMON.ApplyEmpNo));

            return new Result { success = false };
        }
    }

    public object GetAcEmp(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cocode = yz.GetString("CoCode");

        var uc = new UserControl();
        var ucAtcSelectEmp = uc.LoadControl("~/YZSoft/forms/CommonUILibrary/eform049/UcAtcSelectEmp.ascx");//載入對應的控件
        var ucType = ucAtcSelectEmp.GetType();//取得對應控件的型態
        var html = string.Empty;

        ucType.GetProperty("CoCode").SetValue(ucAtcSelectEmp, cocode, null);//設定控件的屬性
        ucAtcSelectEmp.DataBind();//控件綁定

        using (var myTextWriter = new StringWriter(new StringBuilder()))
        using (var myWriter = new HtmlTextWriter(myTextWriter))
        {
            ucAtcSelectEmp.RenderControl(myWriter);//輸出控件html格式
            html = myTextWriter.ToString();
        }

        return html;
    }

    public object GetAcInDept(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cocode = yz.GetString("CoCode");

        var uc = new UserControl();
        var ucAtcInDeptno = uc.LoadControl("~/YZSoft/forms/CommonUILibrary/eform049/UcAtcInDeptno.ascx");//載入對應的控件
        var ucType = ucAtcInDeptno.GetType();//取得對應控件的型態
        var html = string.Empty;

        ucType.GetProperty("CoCode").SetValue(ucAtcInDeptno, cocode, null);//設定控件的屬性
        ucAtcInDeptno.DataBind();//控件綁定

        using (var myTextWriter = new StringWriter(new StringBuilder()))
        using (var myWriter = new HtmlTextWriter(myTextWriter))
        {
            ucAtcInDeptno.RenderControl(myWriter);//輸出控件html格式
            html = myTextWriter.ToString();
        }

        return html;
    }

    public object GetAcInLeader(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cocode = yz.GetString("CoCode");

        var uc = new UserControl();
        var ucAtcInDeptno = uc.LoadControl("~/YZSoft/forms/CommonUILibrary/eform049/UcAtcInLeader.ascx");//載入對應的控件
        var ucType = ucAtcInDeptno.GetType();//取得對應控件的型態
        var html = string.Empty;

        ucType.GetProperty("CoCode").SetValue(ucAtcInDeptno, cocode, null);//設定控件的屬性
        ucAtcInDeptno.DataBind();//控件綁定

        using (var myTextWriter = new StringWriter(new StringBuilder()))
        using (var myWriter = new HtmlTextWriter(myTextWriter))
        {
            ucAtcInDeptno.RenderControl(myWriter);//輸出控件html格式
            html = myTextWriter.ToString();
        }

        return html;
    }

     public object GetEmpData(HttpContext context)
    {
        var yz = new YZRequest(context);
        var Cocode = yz.GetString("CoCode");
        var Empno = yz.GetString("EmpNo");
        var RespData = new RespData();

        var UserInfo_dt = _frmSrv.BindEmployee(Cocode,Empno);
        return new RespData
        {
            success = true,
            cocode = UserInfo_dt.Rows[0]["COCODE"].ToString(),
            coabbv = _frmSrv.GetCocodeDataTable(UserInfo_dt.Rows[0]["COCODE"].ToString()).Rows[0]["COABBV"].ToString(),
            deptno = UserInfo_dt.Rows[0]["DEPTNO"].ToString(),
            deptabbv = UserInfo_dt.Rows[0]["DEPTABBV"].ToString(),
            duty = UserInfo_dt.Rows[0]["DutyScript"].ToString(),
            dclass=UserInfo_dt.Rows[0]["DCLASS"].ToString(),
            //dclassname = PageLangs.Get("eform049_DCLASS" + UserInfo_dt.Rows[0]["DCLASS"].ToString(), _frmSrv.GetDClassNamec(Convert.ToInt32(UserInfo_dt.Rows[0]["DCLASS"].ToString())) + "職等"),
            leader = UserInfo_dt.Rows[0]["LEADER"].ToString(),
            leadername = !string.IsNullOrEmpty(UserInfo_dt.Rows[0]["LEADER"].ToString()) ? _frmSrv.GetEmpName(UserInfo_dt.Rows[0]["COCODE"].ToString(), UserInfo_dt.Rows[0]["LEADER"].ToString()) : "",
            jobtype = GetSafeString(UserInfo_dt.Rows[0]["Job_Type"].ToString()),
            jobtypename = PageLangs.Get("eform049_JOBTYPE" +  GetSafeString(UserInfo_dt.Rows[0]["Job_Type"].ToString()), _frmSrv.GetJobTypeNamec(Convert.ToInt32(GetSafeInt(UserInfo_dt.Rows[0]["Job_Type"].ToString()))))           
        };
    }

    // 處理 DBNull 或 null 的方法
    private string GetSafeString(object value)
    {
        if (value == null || value == DBNull.Value)
            return string.Empty;
        return value.ToString();
    }
    private int GetSafeInt(string value)
    {
        int result = 0;
        if (string.IsNullOrEmpty(value))
            return result;

        bool isValid = int.TryParse(value, out result);
        if (!isValid)
            return 0; // 無法轉換時回傳預設值
        return result;
    }

    public object GetLeader(HttpContext context)
    {
        var yz = new YZRequest(context);
        var Cocode = yz.GetString("CoCode");
        var Deptno = yz.GetString("DeptNo");
        var RespData = new RespData();

        var dt = _frmSrv.GetDeptnoDataTable(Cocode,Deptno);
        return new RespData
        {
            success = true,
            leader = dt.Rows[0]["LEADER"].ToString(),
            leadername = dt.Rows[0]["EMPNAMEC"].ToString()
        };
    }
    private StringBuilder GetEmailContent_049(Form049Data formData)
    {
        StringBuilder _sb = new StringBuilder();
        //您好，<br/> 以下是職務異動內容：
        _sb.Append("您好，<br/> 以下是職務異動內容：");
        _sb.Append("<table width=\"500\" height=\"150\" border=\"1\" bordercolor=\"#666666\" cellpadding=\"0\" cellspacing=\"0\" style=\"font-size:12px\">");
        _sb.Append("<tr width=\"115\">");
        //申請人員
        _sb.Append("<td width=\"120\" bgcolor=\"#F1F1F1\">申請人員</td>");
        _sb.Append("<td width=\"125\">" + formData.APP_EFORM_COMMON.ApplyEmpName + "</td>");
        //申請單號
        _sb.Append("<td width=\"120\" bgcolor=\"#F1F1F1\">申請單號</td>");
        _sb.Append("<td width=\"125\">" + formData.APP_EFORM_COMMON.FormInstID + "</td>");
        _sb.Append("</tr>");

        _sb.Append("<tr>");
        //申請單位
        _sb.Append("<td bgcolor=\"#F1F1F1\">申請單位</td>");
        _sb.Append("<td>" + formData.APP_EFORM_COMMON.ApplyDeptName + "</td>");
        //申請日期
        _sb.Append("<td bgcolor=\"#F1F1F1\">申請日期</td>");
        _sb.Append("<td>" + formData.APP_EFORM_COMMON.ApplyDate.FormatString() + "</td>");
        _sb.Append("</tr>");

        _sb.Append("<tr>");
        //異動人員
        _sb.Append("<td bgcolor=\"#F1F1F1\">異動人員</td>");
        _sb.Append("<td colspan=\"3\">" + formData.FRM049.ChangeEmpName + "</td>");
        _sb.Append("</tr>");

        _sb.Append("<tr>");
        //異動說明(原因)
        _sb.Append("<td bgcolor=\"#F1F1F1\">異動說明(原因)</td>");
        _sb.Append("<td colspan=\"3\">" + formData.FRM049.ChangeReason + "</td>");
        _sb.Append("</tr>");

        _sb.Append("<tr>");
        //異動生效日
        _sb.Append("<td bgcolor=\"#F1F1F1\">異動生效日</td>");
        _sb.Append("<td colspan=\"3\">" + formData.FRM049.EffectDate.FormatString() + "</td>");
        _sb.Append("</tr>");


        _sb.Append("</table>");

        _sb.Append("<br />");

        _sb.Append("<table width=\"500\" height=\"210\" border=\"1\" bordercolor=\"#666666\" cellpadding=\"0\" cellspacing=\"0\" style=\"font-size:12px\">");
        //異動資訊Title
        _sb.Append("<tr>");
        _sb.Append("<td width=\"120\" bgcolor=\"#F1F1F1\">&nbsp;</td>");
        _sb.AppendFormat("<td width=\"190\" bgcolor=\"#F1F1F1\" style=\"text-align: center;\">異動前</td>");
        _sb.AppendFormat("<td width=\"190\" bgcolor=\"#F1F1F1\" style=\"text-align: center;\">異動後</td>");
        _sb.Append("</tr>");

        //單位
        _sb.Append("<tr>");
        _sb.AppendFormat("<td width=\"120\" bgcolor=\"#F1F1F1\">部門別：</td>");
        _sb.AppendFormat("<td width=\"190\" >{0} {1}</td>", formData.FRM049.OutCocodeName, formData.FRM049.OutDeptName);
        _sb.AppendFormat("<td width=\"190\" >{0} {1}</td>", formData.FRM049.NewCocodeName, formData.FRM049.NewDeptName);
        _sb.Append("</tr>");

        //上層主管
        _sb.Append("<tr>");
        _sb.AppendFormat("<td width=\"120\" bgcolor=\"#F1F1F1\">上層主管</td>");
        _sb.AppendFormat("<td width=\"190\" >{0}</td>", formData.FRM049.OutLeaderEmpName);
        _sb.AppendFormat("<td width=\"190\" >{0}</td>", formData.FRM049.NewLeaderEmpName);
        _sb.Append("</tr>");

        //職稱
        _sb.Append("<tr>");
        _sb.AppendFormat("<td width=\"120\" bgcolor=\"#F1F1F1\">職稱</td>");
        _sb.AppendFormat("<td width=\"190\" >{0}</td>", formData.FRM049.OutDutyScript);
        _sb.AppendFormat("<td width=\"190\" >{0}</td>", formData.FRM049.NewDutyScript);
        _sb.Append("</tr>");

        //職等
        _sb.Append("<tr>");
        _sb.AppendFormat("<td width=\"120\" bgcolor=\"#F1F1F1\">職等</td>");
        _sb.AppendFormat("<td width=\"190\" >{0}</td>", _frmSrv.GetDClassNamec(Convert.ToInt16(formData.FRM049.OutDClass))+"職等");
        _sb.AppendFormat("<td width=\"190\" >{0}</td>", _frmSrv.GetDClassNamec(Convert.ToInt16(formData.FRM049.NewDClass))+"職等");
        _sb.Append("</tr>");

        //職務類別
        _sb.Append("<tr>");
        _sb.AppendFormat("<td width=\"120\" bgcolor=\"#F1F1F1\">職務類別</td>");
        _sb.AppendFormat("<td width=\"190\" >{0}</td>", formData.FRM049.OutJobTypeName);
        _sb.AppendFormat("<td width=\"190\" >{0}</td>", formData.FRM049.NewJobTypeName);
        _sb.Append("</tr>");

        _sb.Append("<tr>");
        //注意事項
        _sb.Append("<td height=\"39\" bgcolor=\"#F1F1F1\">注意事項</td>");
        _sb.Append("<td colspan=\"3\">");

        //是否薪資異動(
        _sb.Append("是否薪資異動(");
        _sb.Append(formData.FRM049.IsPayrollChanged == true ? "是" : "否");
        _sb.Append(")<br/>");
        //是否屬海外長期派駐(
        _sb.Append("是否屬海外長期派駐(");
        _sb.Append(formData.FRM049.IsLongTermOversea == true ? "是" : "否");
        _sb.Append(")<br/>");
        _sb.Append("</td>");
        _sb.Append("</tr>");

        _sb.Append("</table>");

        return _sb;
    }
}

class ResultData
{
    public bool success { get; set; }
    public string msg { get; set; }
}

class RespData
{
    public bool success { get; set; }
    public string cocode { get; set; }
    public string coabbv { get; set; }
    public string deptno { get; set; }
    public string deptabbv { get; set; }
    public string duty { get; set; }
    public string dclass { get; set; }
    public string dclassname { get; set; }
    public string leader { get; set; }
    public string leadername { get; set; }
    public string jobtype { get; set; }
    public string jobtypename { get; set; }
}