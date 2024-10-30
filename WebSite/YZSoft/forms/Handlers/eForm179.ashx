using System;
using System.Collections.Generic;
using System.Linq;
using System.Runtime.Remoting.Contexts;
using System.Runtime.Remoting.Messaging;<%@ WebHandler Language = "C#" Class="eForm179" %>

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
using System.Data;
using Newtonsoft.Json.Linq;

public class eForm179 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly FRM179Service _frmSrv;
    private readonly IMsgService _msgSrv;
    private readonly ILogService _logSrv;
    private readonly ProcessService _procSrv;

    public eForm179()
    {
        _dbSrv = new DbService();
        _frmSrv = new FRM179Service(_dbSrv);
        _procSrv = new ProcessService();
        _msgSrv = new MsgService();
        _logSrv = new LogService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form179Data>();
        var result = new FRM179DestinationUser();
        var bpStation = GetBPstation();
        switch (bpStation)
        {
            case "":
                result.CaseManager = _frmSrv.GetCaseManagerData(formData);
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData, result.CaseManager);
                break;
            case "A":
                break;
            case "B":
                if (formData.FRM179 != null && formData.FRM179.ComplainGrade == "1") result.MailReceiver = _frmSrv.GetComplainEmailData(formData);
                break;
            case "C":
                result.DestinationUserE = _frmSrv.GetAllUsersInStationE(formData);
                break;
            case "D":
                result.MailReceiver = _frmSrv.GetComplainEmailData(formData);
                break;
            case "E":
                break;
            case "FINISH":
                break;
        }

        return result;
    }

    #region UI Data

    /// <summary>
    /// 取得分類明細
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public DataTable GetComplainTypeData(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        QuestionTypeModel questionTypeModel = yzReq.GetFromPostData<QuestionTypeModel>();
        DataTable dt = new DataTable();
        dt = _frmSrv.GetComplainTypeData(questionTypeModel.QuestionType);
        foreach (System.Data.DataRow row in dt.Rows)
        {
            row["ComplainTypeName"] = PageLangs.Get(row["TitleKey"].ToString(), row["ComplainTypeName"].ToString());
        }
        return dt;
    }

    /// <summary>
    /// 取得權責單位主管SQL語法
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public DataTable GetHandleEmpNoData(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        HandleEmpNoModel handleEmpNoModel = yzReq.GetFromPostData<HandleEmpNoModel>();
        DataTable dt = new DataTable();
        dt = _frmSrv.GetHandleEmpNoData(handleEmpNoModel.CoCode, handleEmpNoModel.QuestionType, handleEmpNoModel.ComplainType);
        return dt;
    }

    #endregion

    #region SendMail  
    private object SendRemindEmail(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = GetFormData<Form179Data>();
        var mailContent = GetEmailContent(formData);
        try
        {
            string ComplainGradeName = PageLangs.Get(string.Format("eform179_Approve_Mail_ComplainGrade_{0}", formData.FRM179.ComplainGrade), formData.FRM179.ComplainGradeName);

            var data = new Result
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
                    Category = "eForm179Reminder",
                    ExecDate = DateTime.Now,
                    Receiver = formData.FRM179.MailReceiver,
                    CcReceiver = "",
                    Subject = string.Format("【{0}-{1}】{2}",
                    PageLangs.Get("eform179_Approve_Mail__Subject1", "申訴通知"), ComplainGradeName, PageLangs.Get("eform179_Approve_Mail_Subject2", "安永客戶服務(客訴)紀錄表")),
                    Body = mailContent.ToString()
                })
            };

            if (data != null && data.success == true)
            {
                var type = _frmSrv.UpdateMailStatus(formData);
                if (type) return new Result { success = true };
            }
            //其他例外
            return new Result { success = false };
        }
        catch (Exception ex)
        {
            _logSrv.Log(LogLevel.Information, ex, string.Format("發起安永客戶服務(客訴)紀錄表通知失敗：{0} {1}", formData.APP_EFORM_COMMON.FormInstID, formData.APP_EFORM_COMMON.ApplyEmpNo));
            return new Result { success = false };
        }
    }

    /// <summary>
    /// 產生Body
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    private StringBuilder GetEmailContent(Form179Data formData)
    {

        StringBuilder _sb = new StringBuilder();
        _sb.AppendFormat("{0}<br /><br />", PageLangs.Get("eform179_Approve_Mail_1", "本郵件為電子表單系統自動通知，請勿回覆，謝謝"));
        _sb.AppendFormat("{0}<br /><br />", PageLangs.Get("eform179_Approve_Mail_2", "長官您好！"));
        _sb.AppendFormat("{0}<br />", PageLangs.Get("eform179_Approve_Mail_3", "通知您以下訊息："));
        _sb.AppendFormat("<br />{0}({1}){2}", PageLangs.Get("eform179_Approve_Mail_CoCode", "公司別："), formData.APP_EFORM_COMMON.Cocode, formData.APP_EFORM_COMMON.CoAbbv);
        _sb.AppendFormat("<br />{0}({1}){2}", PageLangs.Get("eform179_Approve_Mail_ApplyEmpNo", "申請人員："), formData.APP_EFORM_COMMON.ApplyEmpNo, formData.APP_EFORM_COMMON.ApplyEmpName);
        _sb.AppendFormat("<br /><br />");


        _sb.AppendFormat("<table style=\"width:100%;background-color: #cccccc;\" cellpadding=\"5\" cellspacing=\"1\">");
        _sb.AppendFormat("  <tr>");
        _sb.AppendFormat("    <td colspan=\"2\" style=\"background-color: #f1f1f1; text-align: left; font-weight:bold;\">{0}</td>", PageLangs.Get("eform179_Approve_Mail_CaseContent", "案件內容"));
        _sb.AppendFormat("  </tr>");
        _sb.AppendFormat("  <tr>");
        _sb.AppendFormat("    <td style=\"background-color: #f1f1f1; text-align: center; width: 20%;\">{0}</td>", PageLangs.Get("eform179_Approve_Mail_QuestionTypeName", "問題分類"));
        _sb.AppendFormat("    <td style=\"background-color: #ffffff; text-align: left; width: 80%;\">{0}</td>", formData.FRM179.QuestionTypeName);
        _sb.AppendFormat("  </tr>");
        _sb.AppendFormat("  <tr>");
        _sb.AppendFormat("    <td style=\"background-color: #f1f1f1; text-align: center; \">{0}</td>", PageLangs.Get("eform179_Approve_Mail_ComplainTypeName", "分類明細"));
        _sb.AppendFormat("    <td style=\"background-color: #ffffff; text-align: left; \">{0}</td>", formData.FRM179.ComplainTypeName);
        _sb.AppendFormat("  </tr>");
        _sb.AppendFormat("  <tr>");
        _sb.AppendFormat("    <td style=\"background-color: #f1f1f1; text-align: center; \">{0}</td>", PageLangs.Get("eform179_Approve_Mail_HandleManagerEmpNo", "權責單位主管"));
        _sb.AppendFormat("    <td style=\"background-color: #ffffff; text-align: left; \">{0} {1}</td>", formData.FRM179.HandleManagerEmpNo, formData.FRM179.HandleManagerEmpName);
        _sb.AppendFormat("  </tr>");
        _sb.AppendFormat("  <tr>");
        _sb.AppendFormat("    <td style=\"background-color: #f1f1f1; text-align: center; \">{0}</td>", PageLangs.Get("eform179_Approve_Mail_ComplainGradeName", "申訴等級"));
        _sb.AppendFormat("    <td style=\"background-color: #ffffff; text-align: left; \">");
        _sb.AppendFormat("    <span style=\"color:red;\">{0}</span>", formData.FRM179.ComplainGradeName);
        _sb.AppendFormat("    </td>");
        _sb.AppendFormat("  </tr>");
        _sb.AppendFormat("  <tr>");
        _sb.AppendFormat("    <td style=\"background-color: #f1f1f1; text-align: center; \">{0}</td>", PageLangs.Get("eform179_Approve_Mail_CaseSourceName", "進案來源"));
        if (string.IsNullOrEmpty(formData.FRM179.SubCaseSource))
        {
            _sb.AppendFormat("    <td style=\"background-color: #ffffff; text-align: left; \">{0}</td>", formData.FRM179.CaseSourceName);
        }
        else
        {
            _sb.AppendFormat("    <td style=\"background-color: #ffffff; text-align: left; \">{0} – {1}</td>", formData.FRM179.CaseSourceName, formData.FRM179.SubCaseSource);
        }
        _sb.AppendFormat("  </tr>");
        _sb.AppendFormat("  <tr>");
        _sb.AppendFormat("    <td style=\"background-color: #f1f1f1; text-align: center; \">{0}</td>", PageLangs.Get("eform179_Approve_Mail_ChannelName", "購買通路"));
        if (string.IsNullOrEmpty(formData.FRM179.SubChannelName))
        {
            _sb.AppendFormat("    <td style=\"background-color: #ffffff; text-align: left; \">{0}</td>", formData.FRM179.ChannelName);
        }
        else
        {
            _sb.AppendFormat("    <td style=\"background-color: #ffffff; text-align: left; \">{0} – {1}</td>", formData.FRM179.ChannelName, formData.FRM179.SubChannelName);
        }
        _sb.AppendFormat("  </tr>");
        _sb.AppendFormat("  <tr>");
        _sb.AppendFormat("    <td style=\"background-color: #f1f1f1; text-align: center; \">{0}</td>", PageLangs.Get("eform179_Approve_Mail_CompanyName", "公司行號"));
        _sb.AppendFormat("    <td style=\"background-color: #ffffff; text-align: left; \">{0}</td>", formData.FRM179.CompanyName);
        _sb.AppendFormat("  </tr>");
        _sb.AppendFormat("  <tr>");
        _sb.AppendFormat("    <td style=\"background-color: #f1f1f1; text-align: center; \">{0}</td>", PageLangs.Get("eform179_Approve_Mail_CustomerName", "客戶姓名"));
        _sb.AppendFormat("    <td style=\"background-color: #ffffff; text-align: left; \">{0}</td>", formData.FRM179.CustomerName);
        _sb.AppendFormat("  </tr>");
        _sb.AppendFormat("  <tr>");
        _sb.AppendFormat("    <td style=\"background-color: #f1f1f1; text-align: center; \">{0}</td>", PageLangs.Get("eform179_Approve_Mail_CustomerGenderName", "客戶性別"));
        _sb.AppendFormat("    <td style=\"background-color: #ffffff; text-align: left; \">{0}</td>", formData.FRM179.CustomerGenderName);
        _sb.AppendFormat("  </tr>");
        _sb.AppendFormat("  <tr>");
        _sb.AppendFormat("      <td style=\"background-color: #f1f1f1; text-align: center; \">{0}</td>", PageLangs.Get("eform179_Approve_Mail_ContactTitle", "聯絡方式"));
        _sb.AppendFormat("      <td style=\"background-color: #ffffff; text-align: left; \">");
        _sb.AppendFormat("        <table cellpadding=\"5\" cellspacing=\"1\" style=\"background-color: #cccccc; width: 99%;\">");
        _sb.AppendFormat("           <tr>");
        _sb.AppendFormat("              <td style=\"background-color: #f1f1f1; text-align: center; width: 20%; \">{0}</td>", PageLangs.Get("eform179_Approve_Mail_Mobile", "手機"));
        _sb.AppendFormat("              <td style=\"background-color: #ffffff; text-align: left; \">{0}</td>", formData.FRM179.Mobile);
        _sb.AppendFormat("           </tr>");
        _sb.AppendFormat("           <tr>");
        _sb.AppendFormat("              <td style=\"background-color: #f1f1f1; text-align: center; \">{0}</td>", PageLangs.Get("eform179_Approve_Mail_Tel", "市話"));
        _sb.AppendFormat("              <td style=\"background-color: #ffffff; text-align: left; \">{0}</td>", formData.FRM179.Tel);
        _sb.AppendFormat("           </tr>");
        _sb.AppendFormat("           <tr>");
        _sb.AppendFormat("              <td style=\"background-color: #f1f1f1; text-align: center; \">{0}</td>", PageLangs.Get("eform179_Approve_Mail_Email", "Email"));
        _sb.AppendFormat("              <td style=\"background-color: #ffffff; text-align: left; \">{0}</td>", formData.FRM179.Email);
        _sb.AppendFormat("           </tr>");
        _sb.AppendFormat("           <tr>");
        _sb.AppendFormat("              <td style=\"background-color: #f1f1f1; text-align: center; \">{0}</td>", PageLangs.Get("eform179_Approve_Mail_Address", "地址"));
        _sb.AppendFormat("              <td style=\"background-color: #ffffff; text-align: left; \">{0}</td>", formData.FRM179.Address);
        _sb.AppendFormat("           </tr>");
        _sb.AppendFormat("        </table>");
        _sb.AppendFormat("      </td>");
        _sb.AppendFormat("  </tr>");
        _sb.AppendFormat("  <tr>");
        _sb.AppendFormat("    <td style=\"background-color: #f1f1f1; text-align: center; \">{0}</td>", PageLangs.Get("eform179_Approve_Mail_Qdesc", "問題說明"));
        _sb.AppendFormat("    <td style=\"background-color: #ffffff; text-align: left; \">{0}</td>\r\n  </tr>", formData.FRM179.Qdesc);
        _sb.AppendFormat("  </tr>");
        _sb.AppendFormat("  <tr>");
        _sb.AppendFormat("      <td style=\"background-color: #f1f1f1; text-align: center; \">{0}</td>", PageLangs.Get("eform179_Approve_Mail_ProductTitle", "產品資料"));
        _sb.AppendFormat("      <td style=\"background-color: #ffffff; text-align: left; \">");
        _sb.AppendFormat("        <table cellpadding=\"5\" cellspacing=\"1\" style=\"background-color: #cccccc; width: 99%;\">");
        _sb.AppendFormat("           <tr>");
        _sb.AppendFormat("              <td style=\"background-color: #f1f1f1; text-align: center; width: 20%; \">{0}</td>", PageLangs.Get("eform179_Approve_Mail_ProductCuno", "料號/條碼"));
        _sb.AppendFormat("              <td style=\"background-color: #ffffff; text-align: left;width: 80%; \">{0}</td>", formData.FRM179.ProductCuno);
        _sb.AppendFormat("           </tr>");
        _sb.AppendFormat("           <tr>");
        _sb.AppendFormat("              <td style=\"background-color: #f1f1f1; text-align: center; \">{0}</td>", PageLangs.Get("eform179_Approve_Mail_ProductName", "名稱"));
        _sb.AppendFormat("              <td style=\"background-color: #ffffff; text-align: left; \">{0}</td>", formData.FRM179.ProductName);
        _sb.AppendFormat("           </tr>");
        _sb.AppendFormat("           <tr>");
        _sb.AppendFormat("              <td style=\"background-color: #f1f1f1; text-align: center; \">{0}</td>", PageLangs.Get("eform179_Approve_Mail_ProductSpec", "規格"));
        _sb.AppendFormat("              <td style=\"background-color: #ffffff; text-align: left; \">{0}</td>", formData.FRM179.ProductSpec);
        _sb.AppendFormat("           </tr>");
        _sb.AppendFormat("           <tr>");
        _sb.AppendFormat("              <td style=\"background-color: #f1f1f1; text-align: center; \">{0}</td>", PageLangs.Get("eform179_Approve_Mail_ProductQty", "數量"));
        _sb.AppendFormat("              <td style=\"background-color: #ffffff; text-align: left; \">{0}</td>", formData.FRM179.ProductQty);
        _sb.AppendFormat("           </tr>");
        _sb.AppendFormat("           <tr>");
        _sb.AppendFormat("              <td style=\"background-color: #f1f1f1; text-align: center; \">{0}</td>", PageLangs.Get("eform179_Approve_Mail_ProductCompanyName", "廠商名稱"));
        _sb.AppendFormat("              <td style=\"background-color: #ffffff; text-align: left; \">{0}</td>", formData.FRM179.ProductCompanyName);
        _sb.AppendFormat("           </tr>");
        _sb.AppendFormat("        </table>");
        _sb.AppendFormat("      </td>");
        _sb.AppendFormat("  </tr>");
        _sb.AppendFormat("  <tr>");
        _sb.AppendFormat("    <td style=\"background-color: #f1f1f1; text-align: center; \">{0}</td>", PageLangs.Get("eform179_Approve_Mail_CaseDateTime", "客訴時間"));
        _sb.AppendFormat("    <td style=\"background-color: #ffffff; text-align: left; \">{0}</td>", Convert.ToDateTime(formData.FRM179.CaseDateTime).ToString("yyyy/MM/dd HH:mm"));
        _sb.AppendFormat("  </tr>");
        _sb.AppendFormat("  <tr>");
        _sb.AppendFormat("    <td style=\"background-color: #f1f1f1; text-align: center; \">{0}</td>", PageLangs.Get("eform179_Approve_Mail_ApplyDate", "進案日期"));
        _sb.AppendFormat("    <td style=\"background-color: #ffffff; text-align: left; \">{0}</td>", Convert.ToDateTime(formData.APP_EFORM_COMMON.ApplyDate).ToString("yyyy/MM/dd"));
        _sb.AppendFormat("  </tr>");
        _sb.AppendFormat("</table>");

        return _sb;
    }

    #endregion
}
