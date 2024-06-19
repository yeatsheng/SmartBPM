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
                result.MailReceiver = _frmSrv.GetComplainEmailData(formData);
                result.MobileReceiver = _frmSrv.GetMobileReceiverData(result.MailReceiver);
                break;
            case "A":
                result.MailReceiver = _frmSrv.GetComplainEmailData(formData);
                result.MobileReceiver = _frmSrv.GetMobileReceiverData(result.MailReceiver);
                break;
            case "B":
                break;
            case "C":
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                break;
            case "D":
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                break;
            case "I":
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                break;
            case "E":
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                result.DestinationUserH = _frmSrv.GetAllUsersInStationH(formData);
                break;
            case "F":
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                result.DestinationUserH = _frmSrv.GetAllUsersInStationH(formData);
                break;
            case "G":
                break;
            case "H":
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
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

    /// <summary>
    /// 退件資料處理
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public object RejectHandle(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form179Data>();
        var checkType = false;
        if (formData != null && formData.FRM179.CaseStatus == "3")
        {
            checkType = _frmSrv.updateCaseStatusByReject(formData);
        }
        return new { checkType };
    }
    #endregion

    //2024 test 等待刪除
    //private object SendRemindEmail(HttpContext context)
    //{
    //    var yzReq = new YZRequest(context);
    //    var formData = GetFormData<Form179Data>();
    //    var tid = yzReq.GetString("tid");
    //    var mailContent = GetEmailContent(formData, tid);
    //    try
    //    {
    //        return new Result
    //        {
    //            success = _msgSrv.Send(new MessageModel
    //            {
    //                CoCode = formData.APP_EFORM_COMMON.Cocode,
    //                ExtKey = formData.APP_EFORM_COMMON.FormInstID,
    //                MsgFormat = BodyFormat.Html,
    //                XUser = YZAuthHelper.LoginUserAccount,
    //                XDateTime = DateTime.Now,
    //                SUser = LoginUser.UserID,
    //                MsgStatus = RemindMessageStatus.Active,
    //                MsgType = RemindType.EMail,
    //                Category = "eForm179Reminder",
    //                ExecDate = DateTime.Now,
    //                Receiver = formData.FRM179.MailReceiver,
    //                CcReceiver = "",
    //                Subject = string.Format("【申訴通知-{0}】安永客戶服務(客訴)紀錄表", formData.FRM179.ComplainGradeName),
    //                Body = mailContent.ToString()
    //            })
    //        };
    //    }
    //    catch (Exception ex)
    //    {
    //        _logSrv.Log(LogLevel.Information, ex, string.Format("發起安永客戶服務通知失敗：{0} {1}",
    //           formData.APP_EFORM_COMMON.FormInstID, formData.APP_EFORM_COMMON.ApplyEmpNo));

    //        return new Result { success = false };
    //    }
    //}
    ////MailBody
    //private StringBuilder GetEmailContent(Form179Data formData, string tid)
    //{
    //    StringBuilder sb = new StringBuilder();
    //    sb.AppendLine("本郵件為電子表單系統自動通知，請勿回覆，謝謝<br /><br />");
    //    sb.AppendLine("長官您好！<br /><br />");
    //    sb.AppendLine("通知您以下訊息：<br />");
    //    sb.AppendFormat("<br />公司別：({0}) {1}", formData.FRM179.CoCode, formData.APP_EFORM_COMMON.CoAbbv);
    //    sb.AppendFormat("<br />申請人員：({0}) {1}<br /><br />", formData.APP_EFORM_COMMON.ApplyEmpNo, formData.APP_EFORM_COMMON.ApplyEmpName);
    //    sb.AppendLine("<table style=\"width:100%;background-color: #cccccc;\" cellpadding=\"5\" cellspacing=\"1\">");
    //    sb.AppendLine(" <tr>");
    //    sb.AppendLine("     <td colspan=\"2\" style=\"background-color: #f1f1f1; text-align: left; font-weight:bold;\">案件內容</td>");
    //    sb.AppendLine(" </tr>");
    //    sb.AppendLine(" <tr>");
    //    sb.AppendLine("     <td style=\"background-color: #f1f1f1; text-align: center; width: 20%;\">問題分類</td>");
    //    sb.AppendFormat("     <td style=\"background-color: #ffffff; text-align: left; width: 80%;\">{0}</td>", formData.FRM179.QuestionTypeName);
    //    sb.AppendLine(" </tr>");
    //    sb.AppendLine(" <tr>");
    //    sb.AppendLine("     <td style=\"background-color: #f1f1f1; text-align: center; \">分類明細</td>");
    //    sb.AppendFormat("     <td style=\"background-color: #ffffff; text-align: left; \">{0}</td>", formData.FRM179.ComplainTypeName);
    //    sb.AppendLine(" </tr>");
    //    sb.AppendLine(" <tr>");
    //    sb.AppendLine("     <td style=\"background-color: #f1f1f1; text-align: center; \">權責單位主管</td>");
    //    sb.AppendFormat("     <td style=\"background-color: #ffffff; text-align: left; \">{0} {1}</td>", formData.FRM179.HandleManagerEmpNo, formData.FRM179.HandleManagerEmpName);
    //    sb.AppendLine(" </tr>");
    //    sb.AppendLine(" <tr>");
    //    sb.AppendLine("     <td style=\"background-color: #f1f1f1; text-align: center; \">申訴等級</td>");
    //    sb.AppendFormat("     <td style=\"background-color: #ffffff; text-align: left; \"><span style=\"color:red;\">{0}</span></td>", formData.FRM179.ComplainGradeName);
    //    sb.AppendLine(" </tr>");
    //    sb.AppendLine(" <tr>");
    //    sb.AppendLine("     <td style=\"background-color: #f1f1f1; text-align: center; \">進案來源</td>");
    //    sb.AppendFormat("     <td style=\"background-color: #ffffff; text-align: left; \">{0} – {1}</td>", formData.FRM179.CaseSourceName, formData.FRM179.SubCaseSource);
    //    sb.AppendLine(" </tr>");
    //    sb.AppendLine(" <tr>");
    //    sb.AppendLine("     <td style=\"background-color: #f1f1f1; text-align: center; \">購買通路</td>");
    //    sb.AppendFormat("     <td style=\"background-color: #ffffff; text-align: left; \">{0} – {1}</td>", formData.FRM179.ChannelName, formData.FRM179.SubChannelName);
    //    sb.AppendLine(" </tr>");
    //    sb.AppendLine(" <tr>");
    //    sb.AppendLine("     <td style=\"background-color: #f1f1f1; text-align: center; \">公司行號</td>");
    //    sb.AppendFormat("     <td style=\"background-color: #ffffff; text-align: left; \">{0}</td>", formData.FRM179.CompanyName);
    //    sb.AppendLine(" </tr>");
    //    sb.AppendLine(" <tr>");
    //    sb.AppendLine("     <td style=\"background-color: #f1f1f1; text-align: center; \">客戶姓名</td>");
    //    sb.AppendFormat("     <td style=\"background-color: #ffffff; text-align: left; \">{0}</td>", formData.FRM179.CustomerName);
    //    sb.AppendLine(" </tr>");
    //    sb.AppendLine(" <tr>");
    //    sb.AppendLine("     <td style=\"background-color: #f1f1f1; text-align: center; \">客戶性別</td>");
    //    sb.AppendFormat("     <td style=\"background-color: #ffffff; text-align: left; \">{0}</td>", formData.FRM179.CustomerGenderName);
    //    sb.AppendLine(" </tr>");

    //    sb.AppendLine(" <tr>");
    //    sb.AppendLine("     <td style=\"background-color: #f1f1f1; text-align: center; \">聯絡方式</td>");
    //    sb.AppendLine("     <td style=\"background-color: #ffffff; text-align: left; \">");
    //    sb.AppendLine("          <table cellpadding=\"5\" cellspacing=\"1\" style=\"background-color: #cccccc; width: 99%;\">");
    //    sb.AppendLine("             <tr>");
    //    sb.AppendLine("                  <td style=\"background-color: #f1f1f1; text-align: center; width: 20%; \">手機</td>");
    //    sb.AppendFormat("                  <td style=\"background-color: #ffffff; text-align: left;width: 80%; \">{0}</td>", formData.FRM179.Mobile);
    //    sb.AppendLine("             </tr>");
    //    sb.AppendLine("             <tr>");
    //    sb.AppendLine("                  <td style=\"background-color: #f1f1f1; text-align: center; \">市話</td>");
    //    sb.AppendFormat("                  <td style=\"background-color: #ffffff; text-align: left; \">{0}</td>", formData.FRM179.Tel);
    //    sb.AppendLine("             </tr>");
    //    sb.AppendLine("             <tr>");
    //    sb.AppendLine("                  <td style=\"background-color: #f1f1f1; text-align: center; \">Email</td>");
    //    sb.AppendFormat("                  <td style=\"background-color: #ffffff; text-align: left; \">{0}</td>", formData.FRM179.Email);
    //    sb.AppendLine("             </tr>");
    //    sb.AppendLine("             <tr>");
    //    sb.AppendLine("                  <td style=\"background-color: #f1f1f1; text-align: center; \">地址</td>");
    //    sb.AppendFormat("                  <td style=\"background-color: #ffffff; text-align: left; \">{0}</td>", formData.FRM179.Address);
    //    sb.AppendLine("             </tr>");
    //    sb.AppendLine("         </table>");
    //    sb.AppendLine("    </td>");
    //    sb.AppendLine(" </tr>");

    //    sb.AppendLine(" <tr>");
    //    sb.AppendLine("     <td style=\"background-color: #f1f1f1; text-align: center; \">問題說明</td>");
    //    sb.AppendFormat("     <td style=\"background-color: #ffffff; text-align: left; \">{0}</td>", formData.FRM179.Qdesc);
    //    sb.AppendLine(" </tr>");
    //    sb.AppendLine(" <tr>");
    //    sb.AppendLine("     <td style=\"background-color: #f1f1f1; text-align: center; \">產品資料</td>");
    //    sb.AppendLine("     <td style=\"background-color: #ffffff; text-align: left; \">");
    //    sb.AppendLine("         <table cellpadding=\"5\" cellspacing=\"1\" style=\"background-color: #cccccc; width: 99%;\">");
    //    sb.AppendLine("             <tr>");
    //    sb.AppendLine("                  <td style=\"background-color: #f1f1f1; text-align: center; width: 20%; \">料號/條碼</td>");
    //    sb.AppendFormat("                  <td style=\"background-color: #ffffff; text-align: left;width: 80%; \">{0}</td>", formData.FRM179.ProductCuno);
    //    sb.AppendLine("             </tr>");
    //    sb.AppendLine("             <tr>");
    //    sb.AppendLine("                  <td style=\"background-color: #f1f1f1; text-align: center; \">名稱</td>");
    //    sb.AppendFormat("                  <td style=\"background-color: #ffffff; text-align: left; \">{0}</td>", formData.FRM179.ProductName);
    //    sb.AppendLine("             </tr>");
    //    sb.AppendLine("             <tr>");
    //    sb.AppendLine("                  <td style=\"background-color: #f1f1f1; text-align: center; \">規格</td>");
    //    sb.AppendFormat("                  <td style=\"background-color: #ffffff; text-align: left; \">{0}</td>", formData.FRM179.ProductSpec);
    //    sb.AppendLine("             </tr>");
    //    sb.AppendLine("             <tr>");
    //    sb.AppendLine("                  <td style=\"background-color: #f1f1f1; text-align: center; \">數量</td>");
    //    sb.AppendFormat("                  <td style=\"background-color: #ffffff; text-align: left; \">{ ProductQty }</td>", formData.FRM179.ProductQty);
    //    sb.AppendLine("             </tr>");
    //    sb.AppendLine("             <tr>");
    //    sb.AppendLine("                  <td style=\"background-color: #f1f1f1; text-align: center; \">廠商名稱</td>");
    //    sb.AppendFormat("                  <td style=\"background-color: #ffffff; text-align: left; \">{0}</td>", formData.FRM179.ProductCompanyName);
    //    sb.AppendLine("             </tr>");
    //    sb.AppendLine("          </table>");
    //    sb.AppendLine("     </td>");
    //    sb.AppendLine(" </tr>");
    //    sb.AppendLine(" <tr>");
    //    sb.AppendLine("     <td style=\"background-color: #f1f1f1; text-align: center; \">受理時間</td>");
    //    sb.AppendFormat("     <td style=\"background-color: #ffffff; text-align: left; \">{0}</td>", formData.FRM179.CaseDateTime);//CaseDateTime，格式為yyyy/MM/dd hh:mm 
    //    sb.AppendLine(" </tr>");
    //    sb.AppendLine(" <tr>");
    //    sb.AppendLine("     <td style=\"background-color: #f1f1f1; text-align: center; \">案件狀況</td>");
    //    sb.AppendFormat("     <td style=\"background-color: #ffffff; text-align: left; \">{0}</td>", formData.FRM179.CaseStatusName);
    //    sb.AppendLine(" </tr>");
    //    sb.AppendLine(" <tr>");
    //    sb.AppendLine("     <td style=\"background-color: #f1f1f1; text-align: center; \">進案日期</td>");
    //    sb.AppendFormat("     <td style=\"background-color: #ffffff; text-align: left; \">{0}</td>", formData.APP_EFORM_COMMON.ApplyDate);// ApplyDate，格式為yyyy/MM/dd 
    //    sb.AppendLine(" </tr>");

    //    return sb;

    //}


    //public void initAtcProduct(HttpContext context)
    //{
    //    var yzReq = new YZRequest(context);
    //    AtcProductResult AtcProductResult = yzReq.GetFromPostData<AtcProductResult>();
    //    DataTable dt = new DataTable();
    //    dt = _frmSrv.GetProductNoData(AtcProductResult.CoCode, "");
    //    HttpContext.Current.Session[AtcProductResult.cacheName] = dt;
    //}
}
