using System;
using System.Collections.Generic;
using System.Linq;
using System.Net.Mail;
using System.Web;

/// <summary>
/// SMTPService 的摘要描述
/// </summary>
public class SMTPService
{
    private const string SMTP_SERVER = "smtp.topco-global.com";
    private const string MAIL_FROM = "admin.mail@topco-global.com";// 此寄件者才可以寄崇越群組
    private readonly SmtpClient _client;

    public SMTPService()
    {
        _client = new SmtpClient(SMTP_SERVER);
        _client.Timeout = 60000;
        _client.Credentials = System.Net.CredentialCache.DefaultNetworkCredentials;
        _client.DeliveryMethod = SmtpDeliveryMethod.Network;
    }

    public bool SendMail(string mailTo, string mailSubject, string mailContent, List<Attachment> mailAtts = null)
    {
        try
        {
            var msg = GetMsg();

            msg.To.Add(mailTo);
            msg.Subject = mailSubject;
            msg.Body = mailContent;

            _client.Send(msg);

            return true;
        }
        catch (Exception ex)
        {
            return false;
        }
    }
    /// <summary>
    /// 取得信件格式
    /// </summary>
    /// <returns></returns>
    private MailMessage GetMsg()
    {
        var message = new MailMessage();
        // 編碼
        message.SubjectEncoding = System.Text.Encoding.UTF8;
        message.BodyEncoding = System.Text.Encoding.UTF8;
        message.IsBodyHtml = true;
        message.Priority = MailPriority.Normal;
        message.From = new MailAddress(MAIL_FROM);

        return message;
    }
}