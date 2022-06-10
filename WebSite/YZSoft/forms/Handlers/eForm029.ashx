<%@ WebHandler Language="C#" Class="eForm029" %>

using System;
using System.Data;
using System.Web;
using Topco.DAL.Services.DB;
using System.Collections.Generic;
using Newtonsoft.Json;
using Topco.DAL.Services.Encrypt;
using System.Linq;
using System.Text;
using Topco.DAL;
using Topco.Utility.Services;


public class eForm029 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly IEncryptService _encryptSrv;
    private readonly IConfigService _configSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private readonly ILogService _logSrv;
    private readonly IMsgService _MsgSrv;
    private FRM029Service _frm029Srv;

    public eForm029()
    {
        _dbSrv = new DbService();
        _encryptSrv = new EncryptService();
        _configSrv = new ConfigService();
        _bpmClientSrv = new BPMClientService();
        _logSrv = new LogService();
        _MsgSrv = new MsgService();
        _frm029Srv = new FRM029Service(_dbSrv);
    }

    public object GetApplyTypeContent(HttpContext context)
    {
        var coCode = context.Request.QueryString["coCode"];
        var applyType = context.Request.QueryString["applyType"];

        DataTable dataTable = _frm029Srv.GetFRM029_R2(coCode, applyType);

        var content = string.Empty;
        if (dataTable != null && dataTable.Rows.Count != 0)
        {
            var settings = new JsonSerializerSettings { TypeNameHandling = TypeNameHandling.Objects };
            var jsonContent = dataTable.Rows[0]["content"].ToString().Replace("\\", "\\\\");
            List<ApplyTypeContent> data = JsonConvert.DeserializeObject<List<ApplyTypeContent>>(jsonContent, settings);

            foreach (ApplyTypeContent applyTypeContent in data)
            {
                content += "<div class='row'>";
                foreach(ApplyTypeContentCell cell in applyTypeContent.Cell)
                {
                    bool hasTip = cell.Control.Count == 0 ? false : (cell.Control[0] is ApplyTypeContentTextBox) && !string.IsNullOrEmpty(((ApplyTypeContentTextBox)cell.Control[0]).Tip) ? true : false;
                    string cssClass = cell.IsHeader.Equals("Y") ? "col-2B" : hasTip ? "col-10 col10-boxA" : "col-10";
                    content += string.Format("<div class='{0}'>", cssClass);
                    foreach(ApplyTypeContentControl control in cell.Control)
                    {

                        switch(control.TagName)
                        {
                            case "Label":
                                content += PageLangs.Get(control.TitleKey, ((ApplyTypeContentLabel)control).Text);
                                break;
                            case "TextBox":
                                ApplyTypeContentTextBox textBoxContol = control as ApplyTypeContentTextBox;
                                hasTip = !string.IsNullOrEmpty(textBoxContol.Tip);

                                if (hasTip)
                                {
                                    content += "<div class='col10-box200'>";
                                }
                                bool isTextArea = textBoxContol.Rows > 1;
                                if (isTextArea)
                                {
                                    content += string.Format("<textarea type='text' name='{0}' rows='{1}'></textarea>", control.KeyName, textBoxContol.Rows);
                                }
                                else
                                {
                                    content += string.Format("<input type='text' name='{0}' />", control.KeyName);
                                }

                                if (hasTip)
                                {
                                    content += "</div>";
                                    content += string.Format("<p class='p4-text'>{0}</p>", PageLangs.Get(control.TitleKey, textBoxContol.Tip));
                                }
                                break;
                            case "CalendarPicker":
                                content += string.Format("<input name='{0}' type='text' readonly='readonly' value='{1}' />", control.KeyName, DateTime.Now.Date);
                                break;
                            case "CheckBox":
                                content += string.Format("<input name='{0}' type='checkbox' value='{0}'>{1}</input>", control.KeyName, PageLangs.Get(control.TitleKey, ((ApplyTypeContentCheckBox)control).Text));
                                break;
                            case "RadioButton":
                                ApplyTypeContentRadioButton radioButton = control as ApplyTypeContentRadioButton;
                                foreach (ApplyTypeContentListItem listItem in radioButton.ListItem)
                                {
                                    content += string.Format("<input name='{0}_{1}' type='radio' value='{0}'>{2}</input>", radioButton.KeyName, listItem.OptionValue, PageLangs.Get(listItem.TitleKey, listItem.OptionName));
                                }
                                break;
                            case "DropDownList":
                                ApplyTypeContentDropDownList dropDownList = control as ApplyTypeContentDropDownList;
                                content += string.Format("<select name='{0}'>", dropDownList.KeyName);
                                foreach (ApplyTypeContentListItem listItem in dropDownList.ListItem)
                                {
                                    content += string.Format("<option name='{0}_{1}' value='{0}'>{2}</option>", dropDownList.KeyName, listItem.OptionValue, PageLangs.Get(listItem.TitleKey, listItem.OptionName));
                                }
                                content += "</select>";
                                break;
                        }
                    }
                    content += "</div>";
                }
                content += "</div>";
            }
        }

        content = content.Replace("\\", "\\\\").Replace("\'","\"");

        return new Result
        {
            success = true,
            content = content
        };
    }

    private string GetTagHeaderHtml(ApplyTypeContentCell cell)
    {
        var html = string.Empty;
        //foreach (ApplyTypeContentControl control in cell.Control)
        //{
        //    switch (control.TagName)
        //    {
        //        case "Label":
        //            html += string.Format("<label>{0}</label>", control.Text);
        //            break;
        //    }
        //}

        return html;
    }

    public object GetPWD(HttpContext context)
    {
        var taskId = context.Request.QueryString["taskId"];
        var hostData = new List<FormData>().AsEnumerable();
        var formData = new FormData();

        var sql = @"
            select m.*,r1.Host,r1.ServiceName
            from FRM213 m 
            left join FRM213_R1 r1 on CHARINDEX(r1.DataSourceName,m.TargetDB) > 0
            where TaskID = @TaskID
        ";
        var sqlParams = new
        {
            TaskID = taskId
        };

        using (var _ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            hostData = _ee.Query<FormData>(sql, sqlParams);
            formData = hostData.FirstOrDefault();
        }

        if (!formData.IsApproved.HasValue || !formData.IsApproved.Value)
        {
            return new Result
            {
                msg = "DBA主管尚未審核，無法取得密碼"
            };
        }

        var today = DateTime.Now.Date;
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
                //pwd = _encryptSrv.Decrypt(formData.NewPWD)
            };
        }

        var pwd = string.Empty;
        if (ChangePWD(hostData, out pwd))
        {
            return new Result
            {
                success = true,
                //pwd = pwd
            };
        }

        return new Result
        {
            msg = "取得密碼失敗",
        };
    }

    private bool ChangePWD(IEnumerable<FormData> hostData, out string pwd)
    {
        var sql = string.Empty;
        pwd = GenPWD();

        #region 變更使用者資料庫密碼
        var connString = string.Empty;
        var providerName = string.Empty;
        var formData = hostData.FirstOrDefault();

        try
        {
            using (var cn = _bpmClientSrv.GetConnection())
            {
                connString = _configSrv.GetConnString(cn, "OraclePWDAdmin", out providerName);
            }

            var distinctData = hostData.Select(x => new
            {
                DBUserID = x.DBUserID,
                Host = x.Host,
                ServiceName = x.ServiceName
            }).Distinct();
            foreach (var item in distinctData)
            {
                var itemConnString = string.Format(connString, item.Host, item.ServiceName);
                using (var _ee = _dbSrv.CreateBaseExecutionEngineByString(providerName, itemConnString))
                {
                    sql = string.Format("alter user {0} identified by \"{1}\"", item.DBUserID, pwd);

                    if (_ee.Execute(sql) == 0) return false;
                }
            }

            #endregion

            #region 變更資料表紀錄密碼
            sql = "update FRM213 set NewPWD=@NewPWD,ChangPWDDate=GETDATE(),ChangePWDUser=@ChangePWDUser,isActive=1 where TaskID=@TaskID";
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

            SendMail(hostData, providerName);

            return true;
        }
        catch (Exception ex)
        {
            _logSrv.Log(LogLevel.Information, ex, string.Format("{0}密碼變更失敗：{1},{2}", providerName, formData.DBUserID, sql));
            pwd = string.Empty;
            return false;
        }
    }

    private bool SendMail(IEnumerable<FormData> hostData, string providerName)
    {
        var mailContent = new StringBuilder();
        var formData = hostData.FirstOrDefault();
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
            mailContent.AppendFormat("通知您下列{0}資料庫的帳號({1})密碼已經進行變更：", providerName, formData.DBUserID);

            foreach (var item in hostData)
            {
                mailContent.AppendFormat("{0}/{1}<BR />", item.Host, item.ServiceName);
            }

            return _MsgSrv.Send(new MessageModel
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
            _logSrv.Log(LogLevel.Information, ex, string.Format("{0}密碼變更通知失敗：{1} {2}", providerName, formData.FormInstID, formData.DBUserID));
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
    public string content { get; set; }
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

public class ApplyTypeContent
{
    public int Row_Idx { get; set; }
    public List<ApplyTypeContentCell> Cell { get; set; }
}

public class ApplyTypeContentCell
{
    public int Cell_Idx { get; set; }
    public string IsHeader { get; set; }
    public string HasSpan { get; set; }
    public string ColSpan { get; set; }
    public List<ApplyTypeContentControl> Control { get; set; }

}

public class ApplyTypeContentControl
{
    public int Idx { get; set; }
    public string KeyName { get; set; }
    public string TagName { get; set; }
    public string HasTab { get; set; }
    public int TabTime { get; set; }
    public string Enabled { get; set; }
    public string Required { get; set; }
    public string TitleKey { get; set; }
}

public class ApplyTypeContentListItem
{
    public string OptionName { get; set; }
    public string OptionValue { get; set; }
    public string IsCheck { get; set; }
    public string TitleKey { get; set; }
}

public class ApplyTypeContentCalendarPicker : ApplyTypeContentControl
{
    public string Date { get; set; }
}

public class ApplyTypeContentLabel : ApplyTypeContentControl
{
    public string Text { get; set; }
}

public class ApplyTypeContentTextBox : ApplyTypeContentLabel
{
    public int Rows { get; set; }
    public string HasTip { get; set; }
    public string Tip { get; set; }
}

public class ApplyTypeContentRadioButton : ApplyTypeContentControl
{
    public string IsCheck { get; set; }
    public List<ApplyTypeContentListItem> ListItem { get; set; }
}

public class ApplyTypeContentCheckBox : ApplyTypeContentLabel
{
    public string IsCheck { get; set; }
}

public class ApplyTypeContentDropDownList : ApplyTypeContentControl
{
    public string SelectedValue { get; set; }
    public List<ApplyTypeContentListItem> ListItem { get; set; }
}

