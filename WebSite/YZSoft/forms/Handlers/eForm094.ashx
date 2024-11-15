<%@ WebHandler Language="C#" Class="eForm094" %>

using System;
using System.Web;
using Topco.DAL.Services.DB;
using System.Collections.Generic;
using Newtonsoft.Json;
using Topco.DAL.Services.Encrypt;
using System.Linq;
using System.Text;
using Topco.DAL;
using Topco.Utility.Services;
using System.Configuration;
using System.Text.Json;
using System.IO;


public class eForm094 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly IEncryptService _encryptSrv;
    private readonly IConfigService _configSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private readonly ILogService _logSrv;
    private readonly FRM094Service _frmSrv;
    private readonly IMsgService _msgSrv;
    private readonly BPMService _bpmSrv;

    public eForm094()
    {
        _dbSrv = new DbService();
        _encryptSrv = new EncryptService();
        _configSrv = new ConfigService();
        _bpmClientSrv = new BPMClientService();
        _logSrv = new LogService();
        _frmSrv = new FRM094Service(_dbSrv);
        _msgSrv = new MsgService();
        _bpmSrv = new BPMService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form094Data>();
        var result = new FRM094DestinationUser();
        var bpStation = GetBPstation();

        switch (bpStation)
        {
            //case "D":
            //case "A":
            //    result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
            //    result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
            //    result.DestinationUserC = _frmSrv.GetAllUsersInStationC(formData);
            //    break;
            //case "E":
            //case "C":
            //    result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
            //    result.DestinationUserC = _frmSrv.GetAllUsersInStationC(formData);
            //    break;
            //case "B":
            //case "Finish":
            //    break;
            default:
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.DestinationUserC = _frmSrv.GetAllUsersInStationC(formData);
                break;
        }

        result.MailTo = _frmSrv.GetMailToAddrs(formData);

        if (bpStation == "B")//B
        {
            var toCNTAnnounce = new List<string> { "01", "03" };
            var cntid = -1;

            if (toCNTAnnounce.Any(x => x == formData.FRM094.AnnounceRangeValue))
                _frmSrv.SaveToCNTAnnounce(formData, LoginUser, out cntid);
        }

        return result;
    }

    private object SendSMTPEmail(HttpContext context)
    {
        try
        {
            var formData = GetFormData<Form094Data>();
            var mailContent = GetEmailContent_094(formData);
            var content = mailContent.ToString();
            var subject = formData.FRM094.EmailAnnounceTopic;
            //var toAddress = formData.FRM094.MailTo;//正式區使用
            var toAddress = context.Request.Form["toAddress"];

            // 檢查是否有 fileIds 查詢字符串參數
            string queryStringFileIds = context.Request.QueryString["fileIds"];
            string queryStringFileNames = context.Request.QueryString["fileNames"]; // 取得檔名
            string[] fileIds = null;
            string[] fileNames = null;

            if (!string.IsNullOrEmpty(queryStringFileIds))
            {
                // 使用逗號分隔 queryStringFileIds 來取得 fileIds 陣列
                fileIds = queryStringFileIds.Split(',');
                fileNames = queryStringFileNames.Split(','); // 取得對應的檔名
            }
            else
            {
                // 如果 queryStringFileIds 為空，嘗試從 Form 獲取 fileIds[] 和 fileNames[] 值
                fileIds = context.Request.Form.GetValues("fileIds[]");
                fileNames = context.Request.Form.GetValues("fileNames[]");
            }

            // 如果 fileIds 為 null 或空陣列，則 attachments 設為 null
            List<System.Net.Mail.Attachment> attachments = null;
            if (fileIds != null && fileIds.Length > 0)
            {
                // Adjust to pass fileIds as a semicolon-separated string for compatibility with FileIdToMailAttachments
                string fileIdsString = string.Join(";", fileIds);
                attachments = _bpmSrv.FileIdToMailAttachments(fileIdsString);
            }

            // 呼叫 SendMailSMTP，傳遞附件列表（如果 attachments 為 null，SendMail22 仍可正常執行）
            bool val22 = _frmSrv.SendMailSMTP(formData, subject, content, attachments);
                //bool val22 = _frmSrv.SendMailSMTP(toAddress, subject, content, attachments);//正式區使用

            return new { success = val22 };
        }
        catch (Exception ex)
        {
            return new { success = false, errorMessage = ex.Message };
        }
    }



    //private object SendSMTPEmail(HttpContext context)
    //{
    //    try
    //    {
    //        var formData = GetFormData<Form094Data>();
    //        var mailContent = GetEmailContent_094(formData);
    //        var content = mailContent.ToString();
    //        var subject = formData.FRM094.EmailAnnounceTopic;
    //        var toAddress = context.Request.Form["toAddress"];

    //        // 檢查是否有 fileIds 查詢字符串參數
    //        string queryStringFileIds = context.Request.QueryString["fileIds"];
    //        string queryStringFileNames = context.Request.QueryString["fileNames"]; // 取得檔名
    //        string[] fileIds = null;
    //        string[] fileNames = null;

    //        if (!string.IsNullOrEmpty(queryStringFileIds))
    //        {
    //            // 使用逗號分隔 queryStringFileIds 來取得 fileIds 陣列
    //            fileIds = queryStringFileIds.Split(',');
    //            fileNames = queryStringFileNames.Split(','); // 取得對應的檔名
    //        }
    //        else
    //        {
    //            // 如果 queryStringFileIds 為空，嘗試從 Form 獲取 fileIds[] 和 fileNames[] 值
    //            fileIds = context.Request.Form.GetValues("fileIds[]");
    //            fileNames = context.Request.Form.GetValues("fileNames[]");
    //        }

    //        // 如果 fileIds 為 null 或空陣列，則 attachments 設為 null
    //        var attachments = (fileIds != null && fileIds.Length > 0)
    //            ? _bpmSrv.FileIdToMailAttachments(fileIds, fileNames) // 傳遞 fileNames
    //            : null;

    //        // 呼叫 SendMailSMTP，傳遞附件列表（如果 attachments 為 null，SendMail22 仍可正常執行）
    //        bool val22 = _frmSrv.SendMailSMTP(formData, subject, content, attachments);

    //        return new { success = val22 };
    //    }
    //    catch (Exception ex)
    //    {
    //        return new { success = false, errorMessage = ex.Message };
    //    }
    //}



    //private object SendSMTPEmail(HttpContext context)
    //{
    //    try
    //    {
    //        var formData = GetFormData<Form094Data>();
    //        var mailContent = GetEmailContent_094(formData);
    //        var content = mailContent.ToString();
    //        var subject = formData.FRM094.EmailAnnounceTopic;
    //        var toAddress = context.Request.Form["toAddress"];

    //        // 檢查是否有 fileIds 查詢字符串參數
    //        string queryStringFileIds = context.Request.QueryString["fileIds"];
    //        string[] fileIds = null;

    //        if (!string.IsNullOrEmpty(queryStringFileIds))
    //        {
    //            // 使用逗號分隔 queryStringFileIds 來取得 fileIds 陣列
    //            fileIds = queryStringFileIds.Split(',');
    //        }
    //        else
    //        {
    //            // 如果 queryStringFileIds 為空，嘗試從 Form 獲取 fileIds[] 值
    //            fileIds = context.Request.Form.GetValues("fileIds[]");
    //        }

    //        // 如果 fileIds 為 null 或空陣列，則 attachments 設為 null
    //        var attachments = (fileIds != null && fileIds.Length > 0) 
    //            ? _bpmSrv.FileIdToMailAttachments(string.Join(";", fileIds)) 
    //            : null;

    //        // 呼叫 SendMailSMTP，傳遞附件列表（如果 attachments 為 null，SendMail22 仍可正常執行）
    //        bool val22 = _frmSrv.SendMailSMTP(formData, subject, content, attachments);

    //        return new { success = val22 };
    //    }
    //    catch (Exception ex)
    //    {
    //        return new { success = false, errorMessage = ex.Message };
    //    }
    //}





    //private object SendSMTPEmail(HttpContext context)
    //{
    //    try
    //    {
    //        var formData = GetFormData<Form094Data>();
    //        var mailContent = GetEmailContent_094(formData);
    //        var content = mailContent.ToString();
    //        var subject = formData.FRM094.EmailAnnounceTopic;
    //        var toAddress = context.Request.Form["toAddress"];

    //        // 檢查是否有 fileIds 查詢字符串參數
    //        string queryStringFileIds = context.Request.QueryString["fileIds"];
    //        string[] fileIds = null;

    //        if (!string.IsNullOrEmpty(queryStringFileIds))
    //        {
    //            // 使用逗號分隔 queryStringFileIds 來取得 fileIds 陣列
    //            fileIds = queryStringFileIds.Split(',');
    //        }
    //        else
    //        {
    //            // 如果 queryStringFileIds 為空，嘗試從 Form 獲取 fileIds[] 值
    //            fileIds = context.Request.Form.GetValues("fileIds[]");
    //        }

    //        if (fileIds == null || fileIds.Length == 0)
    //        {
    //            return new { success = false, errorMessage = "沒有傳遞 fileIds。" };
    //        }

    //        // 呼叫 FileIdToMailAttachments 並傳入 fileIds
    //        var attachments = _bpmSrv.FileIdToMailAttachments(string.Join(";", fileIds));

    //        // 確認 attachments 不為 null
    //        if (attachments == null)
    //        {
    //            return new { success = false, errorMessage = "無法取得附件。" };
    //        }

    //        // 呼叫 SendMail22，傳遞附件列表
    //        bool val22 = _frmSrv.SendMail22(formData, subject, content, attachments);

    //        return new { success = val22 };
    //    }
    //    catch (Exception ex)
    //    {
    //        return new { success = false, errorMessage = ex.Message };
    //    }
    //}





    //private object SendSMTPEmail(HttpContext context)
    //{
    //    var formData = GetFormData<Form094Data>();
    //    var mailContent = GetEmailContent_094(formData);
    //    var content = mailContent.ToString();
    //    var subject = formData.FRM094.EmailAnnounceTopic;
    //    var toAddress = context.Request.Form["toAddress"];

    //    // 取得附件的 fileIds
    //    var fileIds = context.Request.Form.GetValues("fileIds[]");

    //    // 呼叫 FileIdToMailAttachments 並傳入 fileIds
    //    var attachments = _bpmSrv.FileIdToMailAttachments(string.Join(";", fileIds));

    //    // 呼叫 SendMail22，傳遞附件列表
    //    bool val22 = _frmSrv.SendMail22(formData, subject, content, attachments);

    //    return new Result { success = val22 };
    //}







    //private object SendSMTPEmail(HttpContext context)
    //{
    //    var formData = GetFormData<Form094Data>();
    //    var mailContent = GetEmailContent_094(formData);
    //    var content = mailContent.ToString();
    //    var subject = formData.FRM094.EmailAnnounceTopic;
    //    //var toAddress = formData.FRM094.MailTo;//正式區使用
    //    var toAddress = context.Request.Form["toAddress"];

    //    //TODO:帶入APP_EFORM_COMMON的AttachFiles資料
    //    var attachments = _bpmSrv.FileIdToMailAttachments("202411140001");
    //    //var attachments = _bpmSrv.FileIdToMailAttachments("202409190018;202409190019;202409190020;202409190021;202409190022;202409190023;202409190024;202409190025;202409190026;202409190027");
    //    // 呼叫 SendMail22，傳遞附件列表
    //    bool val22 = _frmSrv.SendMail22(formData, subject, content, attachments);

    //    return new Result { success = val22 };
    //}



    private StringBuilder GetEmailContent_094(Form094Data formData)
    {
        StringBuilder _sb = new StringBuilder();

        // Adding the introductory text
        //_sb.Append("公告類別");

        // Start table for "公告類別"
        _sb.Append("<div style='padding-bottom:30px;width:1024px;margin:0 auto;'>");
        _sb.Append("<div style='width:1024px;margin-top:30px;'>");
        _sb.Append("<h3 style='display:block;margin-left:6px;vertical-align:baseline;font-size:1.2em;color:#027b94;'>公告類別</h3>");
        _sb.Append("<table style='width:1024px;height:70px;margin-top:4px;background-color:#dcdcdc;'>");

        // Announce Dept and Announce Category
        _sb.Append("<tr>");
        _sb.Append("<th style='width:10%;height:30px;padding:4px 2px 8px;white-space:nowrap;vertical-align:middle;color:#027b94;'>•公告部門：</th>");
        if (Convert.ToString(formData.FRM094.AnnounceRangeValue) == "02")
        {
            _sb.Append("<td><span>" + formData.APP_EFORM_COMMON.ApplyDeptName + "</span></td>");
        }
        else
        {
            _sb.Append("<td><span>" + formData.FRM094.EIPAnnounceDept + "</span></td>");
        }

        _sb.Append("<th style='width:10%;height:30px;padding:4px 2px 8px;white-space:nowrap;vertical-align:middle;color:#027b94;'>•公告類別：</th>");
        if (Convert.ToString(formData.FRM094.AnnounceRangeValue) == "02")
        {
            _sb.Append("<td><span>" + formData.FRM094.AnnounceRangeClass + "</span></td>");
        }
        else
        {
            _sb.Append("<td><span>" + formData.FRM094.EIPAnnounceClass + "</span></td>");
        }

        // Announce Person
        _sb.Append("<th style='width:10%;height:30px;padding:4px 2px 8px;white-space:nowrap;vertical-align:middle;color:#027b94;'>•公告人員：</th>");
        _sb.Append("<td><span>" + formData.APP_EFORM_COMMON.ApplyEmpName + "</span></td>");
        _sb.Append("</tr>");

        _sb.Append("</table>");
        _sb.Append("</div>");

        // Start table for "公告內容"
        _sb.Append("<div style='padding-top:20px;clear:both;width:1024px;'>");
        _sb.Append("<h3 style='display:block;margin-left:6px;vertical-align:baseline;font-size:1.2em;color:#027b94;'>公告內容</h3>");
        _sb.Append("<div style='solid #c8c9cb;margin-top:4px;width:1024px;'>");
        _sb.Append("<table style='width:1024px;'>");

        // Announce Title
        _sb.Append("<tr>");
        _sb.Append("<th style='background-color:#fcee62;border:1;width:93px;text-align:left;'>標題</th>");
        if (Convert.ToString(formData.FRM094.AnnounceRangeValue) == "02")
        {
            _sb.Append("<td style='background-color:#ffffcc;width:931px;'>" + formData.FRM094.EmailAnnounceTopic + "</td>");
        }
        else
        {
            _sb.Append("<td style='background-color:#ffffcc;width:931px;'>" + formData.FRM094.EIPAnnounceTopic + "</td>");
        }
        _sb.Append("</tr>");

        // Announce Summary (if applicable)
        _sb.Append("<tr>");
        _sb.Append("<th style='background-color:#f1f1f2;text-align:left;width:93px;'>摘要</th>");
        _sb.Append("<td style='position:relative;width:931px;'></td>");
        _sb.Append("</tr>");

        // Announce Content
        _sb.Append("<tr>");
        _sb.Append("<th style='background-color:#f1f1f2;text-align:left;width:93px;'>內文</th>");
        if (Convert.ToString(formData.FRM094.AnnounceRangeValue) == "02")
        {
            _sb.Append("<td style='width:931px;'>" + formData.FRM094.EmailAnnounceContent.Replace("\n", "<br>") + "</td>");
        }
        else
        {
            _sb.Append("<td style='width:931px;'>" + formData.FRM094.EIPAnnounceContent.Replace("\n", "<br>") + "</td>");
        }
        _sb.Append("</tr>");

        // Announce Link
        _sb.Append("<tr>");
        _sb.Append("<th style='background-color:#f1f1f2;text-align:left;width:93px;'>網頁連結</th>");
        if (string.IsNullOrEmpty(Convert.ToString(formData.FRM094.EIPAnnounceLinkURL)))
        {
            _sb.Append("<td style='width:931px;'>無</td>");
        }
        else
        {
            _sb.Append("<td style='width:931px;'><a href='" + formData.FRM094.EIPAnnounceLinkURL + "'>" + formData.FRM094.EIPAnnounceLinkURL + "</a></td>");
        }
        _sb.Append("</tr>");

        // Announce Period (if applicable)
        if (Convert.ToString(formData.FRM094.AnnounceRangeValue) != "02")
        {
            _sb.Append("<tr>");
            _sb.Append("<th style='background-color:#ff7b0d;text-align:left;width:93px;'>公告期限</th>");
            _sb.Append("<td style='background-color:#fcdabf;width:931px;'>" + string.Format("{0:yyyy/MM/dd}", formData.FRM094.EIPAnnounceDateS) + " ～ " + string.Format("{0:yyyy/MM/dd}", formData.FRM094.EIPAnnounceDateE) + "</td>");
            _sb.Append("</tr>");
        }

        _sb.Append("</table>");
        _sb.Append("</div>");
        _sb.Append("</div>");
        _sb.Append("</div>");

        return _sb;
    }



}

