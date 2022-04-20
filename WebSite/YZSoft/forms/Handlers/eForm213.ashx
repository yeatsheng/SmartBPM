<%@ WebHandler Language="C#" Class="eForm213" %>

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

public class eForm213 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly IEncryptService _encryptSrv;
    private readonly IConfigService _configSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private readonly ILogService _logSrv;
    private readonly IMsgService _msgSrv;

    public eForm213()
    {
        _dbSrv = new DbService();
        _encryptSrv = new EncryptService();
        _configSrv = new ConfigService();
        _bpmClientSrv = new BPMClientService();
        _logSrv = new LogService();
        _msgSrv = new MsgService();
    }

    public object GetPWD(HttpContext context)
    {
        var taskId = context.Request.QueryString["taskId"];
        var formData = new FormData();

        var sql = @"
            select m.*,r1.Host,r1.ServiceName 
            from FRM213 m 
            left join FRM213_R1 r1 on r1.DataSourceName = m.TargetDB
            where TaskID = @TaskID
        ";
        var sqlParams = new
        {
            TaskID = taskId
        };

        using (var _ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            formData = _ee.Query<FormData>(sql, sqlParams).FirstOrDefault();
        }

        if (!formData.IsApproved.HasValue || !formData.IsApproved.Value)
        {
            return new Result
            {
                msg = "DBA主管尚未審核，無法取得密碼"
            };
        }

        var today = DateTime.Now;
        if (formData.ValidityDateS.Value > today)
        {
            return new Result
            {
                msg = "尚未開放取得密碼，請確認密碼有效期限"
            };
        }

        if (today > formData.ValidityDateE.Value)
        {
            return new Result
            {
                msg = "密碼有效期限已過期，無法取得密碼"
            };
        }

        if (!string.IsNullOrEmpty(formData.NewPWD))
        {
            return new Result
            {
                success = true,
                pwd = _encryptSrv.Decrypt(formData.NewPWD)
            };
        }

        var pwd = string.Empty;
        if (ChangePWD(formData, out pwd))
        {
            return new Result
            {
                success = true,
                pwd = pwd
            };
        }

        return new Result
        {
            msg = "取得密碼失敗",
        };
    }

    private bool ChangePWD(FormData formData, out string pwd)
    {
        var sql = string.Empty;
        pwd = GenPWD();

        #region 變更使用者資料庫密碼
        var connString = string.Empty;
        var providerName = string.Empty;

        try
        {
            using (var cn = _bpmClientSrv.GetConnection())
            {
                connString = _configSrv.GetConnString(cn, "OraclePWDAdmin", out providerName);
                connString = string.Format(connString, formData.Host, formData.ServiceName);
            }

            using (var _ee = _dbSrv.CreateBaseExecutionEngineByString(providerName, connString))
            {
                sql = string.Format("alter user {0} identified by \"{1}\"", formData.DBUserID, pwd);

                if (_ee.Execute(sql) == 0) return false;
            }
            #endregion

            #region 變更資料表紀錄密碼
            sql = "update FRM213 set NewPWD=@NewPWD,ChangPWDDate=GETDATE(),ChangePWDUser=@ChangePWDUser where TaskID=@TaskID";
            using (var _ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
            {
                var sqlParams = new
                {
                    NewPWD = _encryptSrv.Encrypt(pwd),
                    ChangePWDUser = YZAuthHelper.LoginUserAccount,
                    TaskID = formData.TaskID
                };
                if (_ee.Execute(sql, sqlParams) == 0) return false;
            }
            #endregion

            SendMail(formData, providerName);

            return true;
        }
        catch (Exception ex)
        {
            _logSrv.Log(LogLevel.Information, ex, string.Format("{0}密碼變更失敗：{1},{2}", providerName, formData.DBUserID, sql));
            pwd = string.Empty;
            return false;
        }
    }

    private bool SendMail(FormData formData, string providerName)
    {
        var mailContent = new StringBuilder();
        var receiver = new List<string>();
        var sql = "select CosignUser from APP_EFORM_COSIGN where TaskID = @TaskID";
        var sqlParams = new
        {
            TaskID = formData.TaskID
        };

        try
        {
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
            {
                receiver = ee.Query<string>(sql, sqlParams).ToList();
            }

            receiver.AddRange(_bpmClientSrv.GetRoleMember(formData.CoCode, "DBAManager").Select(x => x.UserAccount).ToList());

            mailContent.AppendFormat("本郵件為電子表單系統自動通知，請勿回覆，謝謝<BR /><BR />");
            mailContent.AppendFormat("親愛的長官/同仁您好：<BR />");
            mailContent.AppendFormat("通知您{0}資料庫({1} {2})內的帳號({3})密碼已經進行變更。", providerName, formData.Host, formData.ServiceName, formData.DBUserID);

            return _msgSrv.Send(new MessageModel
            {
                CoCode = formData.CoCode,
                ExtKey = formData.FormInstID,
                MsgFormat = BodyFormat.Html,
                XUser = YZAuthHelper.LoginUserAccount,
                XDateTime = DateTime.Now,
                SUser = YZAuthHelper.LoginUserAccount,
                MsgStatus = RemindMessageStatus.Active,
                MsgType = RemindType.EMail,
                Category = "FRM213",
                ExecDate = DateTime.Now,
                Receiver = string.Join(";", receiver),
                Subject = string.Format("【通知】{0}帳號密碼變更", providerName),
                Body = mailContent.ToString()
            });
        }
        catch (Exception ex)
        {
            _logSrv.Log(LogLevel.Information, ex, string.Format("{0}密碼變更通知失敗：{1} {2} {3} {4}",
                providerName, formData.FormInstID, formData.DBUserID, formData.Host, formData.ServiceName));

            return false;
        }
    }

    private string GenPWD()
    {
        var result = string.Empty;
        var zones = Guid.NewGuid().ToString().Split('-');
        var length = zones.Length;

        for (int i = 0; i < length; i++)
        {
            if (i < length - 1)
            {
                result += zones[i];
                continue;
            }

            result += zones[i].ToUpper();
        }

        return result.Substring(1, result.Length - 2);
    }

}

class Result
{
    public bool success { get; set; }
    public string msg { get; set; }
    public string pwd { get; set; }
}

class FormData
{
    public int TaskID { get; set; }
    public string CoCode { get; set; }
    public string FormInstID { get; set; }
    public string TargetDB { get; set; }
    public string DBUserID { get; set; }
    public string Comment { get; set; }
    public string NewPWD { get; set; }
    public System.DateTime? ChangPWDDate { get; set; }
    public string ChangePWDUser { get; set; }
    public System.DateTime? ValidityDateS { get; set; }
    public System.DateTime? ValidityDateE { get; set; }
    public bool? IsApproved { get; set; }
    public string Host { get; set; }
    public string ServiceName { get; set; }
}