<%@ WebHandler Language="C#" Class="eForm031" %>

using System;
using System.Web;
using System.Text;
using System.IO;
using System.Web.UI;
using System.Web.SessionState;
using System.Collections.Generic;
using System.Linq;
using Topco.DAL;
using Topco.DAL.Services.DB;
using Topco.Utility.Services;

public class eForm031 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly FRM031Service _frmSrv;
    private readonly IMsgService _msgSrv;
    private readonly ILogService _logSrv;

    public eForm031()
    {
        _dbSrv = new DbService();
        _frmSrv = new FRM031Service(_dbSrv);
        _msgSrv = new MsgService();
        _logSrv = new LogService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form031Data>();
        var result = new FRM031DestinationUser();
        var bpStation = GetBPstation();
        result.BpStation = bpStation;
        //新增工作計畫、工作夥伴資料
        if (bpStation == "C" && !string.IsNullOrEmpty(formData.FRM031.ReceiveEmpNo))
        {
            _frmSrv.InsertPlan(formData, LoginUser);
            //_frmSrv.InsertPlanParter(formData, LoginUser);
            //_frmSrv.InsertPlanDetail();
        }

        switch (bpStation)
        {
            case "":
                result.DestinationUserH = _frmSrv.GetAllUsersInStationH(formData);
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                result.DestinationUserF = _frmSrv.GetAllUsersInStationF(formData);
                result.MisAdminBpRoleId = _frmSrv.GetMisAdminBpRoleId(formData);
                break;
            case "H":
            case "A":
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                result.DestinationUserF = _frmSrv.GetAllUsersInStationF(formData);
                break;
            case "B":
            case "E":
                result.DestinationUserF = _frmSrv.GetAllUsersInStationF(formData);
                break;
            case "F":
                break;

        }



        return result;
    }

    private object SendRemindEmail(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = GetFormData<Form031Data>();
        var tid = yzReq.GetString("tid");
        var mailContent = GetEmailContent(formData, tid);
        try
        {
            return new Result
            {
                success = _msgSrv.Send(new MessageModel
                {
                    CoCode = formData.APP_EFORM_COMMON.Cocode,
                    ExtKey = formData.APP_EFORM_COMMON.FormInstID,
                    MsgFormat = BodyFormat.Html,
                    XUser = YZAuthHelper.LoginUserAccount,
                    XDateTime = DateTime.Now,
                    SUser = LoginUser.UserID,
                    MsgStatus = RemindMessageStatus.Active,
                    MsgType = RemindType.EMail,
                    Category = "eForm031Reminder",
                    ExecDate = DateTime.Now,
                    Receiver = formData.APP_EFORM_COMMON.ApplyEmpNo,
                    CcReceiver = formData.FRM031.ReceiveEmpNo,
                    Subject = string.Format("【通知】電腦程式需求單({0}) - 專案進度更新", formData.APP_EFORM_COMMON.FormInstID),
                    Body = mailContent.ToString()
                })
            };
        }
        catch (Exception ex)
        {
            _logSrv.Log(LogLevel.Information, ex, string.Format("發起電腦程式需求單通知失敗：{0} {1}",
               formData.APP_EFORM_COMMON.FormInstID, formData.APP_EFORM_COMMON.ApplyEmpNo));

            return new Result { success = false };
        }
    }
    private StringBuilder GetEmailContent(Form031Data formData, string tid)
    {
        var _configSrv = new ConfigService();
        var frm031_d1 = formData.FRM031_D1;
        var count = frm031_d1.Count;
        var efdate = Convert.ToDateTime(frm031_d1[0].ExpfinishDateD).FormatString();
        var efhour = Convert.ToString(frm031_d1[0].ExpfinishHourD);
        var actdate = !string.IsNullOrEmpty(frm031_d1[0].ActfinishDateD) ? Convert.ToDateTime(frm031_d1[0].ActfinishDateD).FormatString() : "";
        var delidate = !string.IsNullOrEmpty(frm031_d1[0].DeliveryDateD) ? Convert.ToDateTime(frm031_d1[0].DeliveryDateD).FormatString() : "";
        if (count > 1 && frm031_d1[1].ExpfinishDateD != frm031_d1[0].ExpfinishDateD)
        {
            efdate = "<span style=\"text-decoration: line-through;\">" + Convert.ToDateTime(frm031_d1[1].ExpfinishDateD).FormatString() + "</span> -> <span style=\"Color:red;\">" + Convert.ToDateTime(frm031_d1[0].ExpfinishDateD).FormatString() + "</span>";
        }
        if (count > 1 && frm031_d1[1].ExpfinishHourD != frm031_d1[0].ExpfinishHourD)
        {
            efhour = "<span style=\"text-decoration: line-through;\">" + frm031_d1[1].ExpfinishHourD + "</span> -> <span style=\"Color:red;\">" + frm031_d1[0].ExpfinishHourD + "</span>";
        }
        if (count > 1 && frm031_d1[1].ActfinishDateD != frm031_d1[0].ActfinishDateD)
        {
            if (string.IsNullOrEmpty(frm031_d1[0].ActfinishDateD))
                actdate = Convert.ToDateTime(frm031_d1[1].ActfinishDateD).FormatString();
            else if (string.IsNullOrEmpty(frm031_d1[1].ActfinishDateD))
                actdate = Convert.ToDateTime(frm031_d1[0].ActfinishDateD).FormatString();
            else
                actdate = "<span style=\"text-decoration: line-through;\">" + Convert.ToDateTime(frm031_d1[1].ActfinishDateD).FormatString() + "</span> -> <span style=\"Color:red;\">" + Convert.ToDateTime(frm031_d1[0].ActfinishDateD).FormatString() + "</span>";
        }
        if (count > 1 && frm031_d1[1].DeliveryDateD != frm031_d1[0].DeliveryDateD)
        {
            if (string.IsNullOrEmpty(frm031_d1[0].DeliveryDateD))
                delidate = Convert.ToDateTime(frm031_d1[1].DeliveryDateD).FormatString();
            else if (string.IsNullOrEmpty(frm031_d1[1].DeliveryDateD))
                delidate = Convert.ToDateTime(frm031_d1[0].DeliveryDateD).FormatString();
            else
                delidate = "<span style=\"text-decoration: line-through;\">" + Convert.ToDateTime(frm031_d1[1].DeliveryDateD).FormatString() + "</span> -> <span style=\"Color:red;\">" + Convert.ToDateTime(frm031_d1[0].DeliveryDateD).FormatString() + "</span>";
        }
        var formurl = "<a href=\"" + _configSrv.GetSetting("PreSiteURL") + "/BPM/yzsoft/forms/Read.aspx?tid=" + tid + "\" style=\"Color:Blue;\" target=\"_blank\">電腦程式需求單</a>";
        var updatelist = frm031_d1[0].UpdateList;
        updatelist = updatelist.Replace(" ", "&nbsp;");
        updatelist = updatelist.Replace("\r\n", "<br>");
        updatelist = updatelist.Replace("\n", "<br>");
        updatelist = updatelist.Replace("\n\r", "<br>");
        updatelist = updatelist.Replace("\r", "<br>");

        StringBuilder _sb = new StringBuilder();
        _sb.Append("本郵件為電子表單系統自動通知，請勿回覆，謝謝!<br>");
        _sb.Append("<br>");
        _sb.Append("長官您好! 通知您以下訊息：<br>");
        _sb.Append("<br>");
        _sb.Append("電腦程式需求單進度更新訊息如下：<br>");
        _sb.AppendFormat("系統類別：{0}<br>", formData.FRM031.SystemName);
        _sb.AppendFormat("接案人：{0}<br>", formData.FRM031.ReceiveEmpDetail.Replace(formData.FRM031.ReceiveEmpNo + "_", ""));
        _sb.AppendFormat("主旨：{0}<br>", formData.FRM031.Gist);
        _sb.AppendFormat("接單日期：{0}<br>", Convert.ToDateTime(formData.FRM031.AcceptDate).FormatString());
        _sb.AppendFormat("預計完成日：{0}<br>", efdate);
        _sb.AppendFormat("工時估算：{0}<br>", efhour + "小時");
        _sb.AppendFormat("實際完成日：{0}<br>", actdate);
        _sb.AppendFormat("交付驗收日：{0}<br>", delidate);
        _sb.AppendFormat("更新說明：<br>{0}<br>", updatelist);
        _sb.AppendFormat("表單連結：{0}<br>", formurl);
        _sb.Append("<br>");
        _sb.Append("<br>");
        _sb.Append("Best Regards<br>");
        _sb.Append("Information Management Div<br>");
        _sb.Append("TOPCO SCIENTIFIC Co., LTD<br>");
        return _sb;
    }
}