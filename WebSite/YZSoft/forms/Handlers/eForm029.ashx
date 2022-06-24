<%@ WebHandler Language="C#" Class="eForm029" %>

using System;
using System.Data;
using System.Web;
using System.Web.UI;
using Topco.DAL.Services.DB;
using System.Collections.Generic;
using Newtonsoft.Json;
using Topco.DAL.Services.Encrypt;
using System.Linq;
using System.Text;
using System.IO;
using Topco.DAL;
using Topco.Utility.Services;
using Topco.WebUserControls.AutoComplete;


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

        var content = string.Empty;
        var showAttackList = "Y";
        var showCoSignUser = "Y";
        var showFileUpload = "Y";
        var bpRoleId = "System_Integration_Admin";
        var bpChainId = "supers-6";
        var remark = string.Empty;

        if (!string.IsNullOrEmpty(applyType))
        {
            DataTable dataTable = _frm029Srv.GetFRM029_R2(coCode, applyType);

            if (dataTable != null && dataTable.Rows.Count != 0)
            {
                showAttackList = dataTable.Rows[0]["AttackListVisible"].ToString();
                showCoSignUser = dataTable.Rows[0]["CoSignUserVisible"].ToString();
                showFileUpload = dataTable.Rows[0]["FileUploadVisible"].ToString();
                bpRoleId = dataTable.Rows[0]["BPRoleID"].ToString();
                bpChainId = dataTable.Rows[0]["BPChainID"].ToString();
                var noteTitleKey = dataTable.Rows[0]["NoteTitleKey"].ToString();

                remark = string.IsNullOrEmpty(noteTitleKey) ? string.Empty : string.Format("<p class='p4-text'>{0}</p>",
                    PageLangs.Get(noteTitleKey, "注意事項：填具本申請表執行放行作業前，請務必依據資訊安全作業確認或提供無資安病毒依據。")).Replace("\\", "\\\\").Replace("\'", "\""); ;
                var jsonContent = dataTable.Rows[0]["content"].ToString().Replace("\\", "\\\\");
                List<ApplyTypeContent> data = JsonConvert.DeserializeObject<List<ApplyTypeContent>>(jsonContent);

                foreach (ApplyTypeContent applyTypeContent in data)
                {
                    content += "<div class='row'>";
                    var lasTagName = string.Empty;
                    foreach (ApplyTypeContentCell cell in applyTypeContent.Cell)
                    {
                        string outSideCssClass = cell.IsHeader.Equals("Y") ? "col-2B" : "col-10";
                        string outSideHtml = "<div class='{0}' {1}>";

                        for (int i = 0; i < cell.Control.Count; i++)
                        {
                            ApplyTypeContentControl control = cell.Control[i];
                            int tabTimepx = control.TabTime * 20;
                            string tabTimeCss = control.HasTab.Equals("Y") ? string.Format("margin-left:{0}px;", tabTimepx) : string.Empty;
                            string tabTimeStyleCss = control.HasTab.Equals("Y") ? string.Format("style='{0}'", tabTimeCss) : string.Empty;
                            string disabledAttr = control.Enabled == null || control.Enabled.Equals("Y") ? string.Empty : "disabled";

                            switch (control.TagName)
                            {
                                case "Label":
                                    if (cell.IsHeader.Equals("Y") && control.Idx > 1)
                                    {
                                        content += PageLangs.Get(control.TitleKey, control.Text);
                                    }
                                    else
                                    {
                                        content += string.Format(outSideHtml, outSideCssClass, tabTimeStyleCss);
                                        if (applyTypeContent.IsRequired())
                                        {
                                            content += "<span class='txt_red'>*</span>";
                                        }
                                        content += PageLangs.Get(control.TitleKey, control.Text);
                                    }

                                    if (i + 1 < cell.Control.Count)
                                    {
                                        ApplyTypeContentControl nextControl = cell.Control[i + 1];
                                        if (!nextControl.TagName.Equals(control.TagName))
                                        {
                                            content += "</div>";
                                        }
                                    }
                                    else
                                    {
                                        content += "</div>";
                                    }
                                    break;
                                case "TextBox":
                                    bool hasTip = control.HasTip.Equals("Y");

                                    outSideCssClass = cell.IsHeader.Equals("Y") ? "col-2B" : hasTip ? "col-10 col10-boxA" : "col-10";
                                    content += string.Format(outSideHtml, outSideCssClass, string.Empty);
                                    if (hasTip)
                                    {
                                        content += "<div class='col10-box200'>";
                                    }
                                    bool isTextArea = control.Rows > 1;
                                    if (isTextArea)
                                    {
                                        content += string.Format("<textarea type='text' id='{0}' name='{0}' rows='{1}' {2} {3}></textarea>",
                                            control.KeyName, control.Rows, tabTimeStyleCss, disabledAttr);
                                    }
                                    else
                                    {
                                        content += string.Format("<input type='text' id='{0}' name='{0}' style='width: 100%; {1}' {2} />", control.KeyName, tabTimeCss, disabledAttr);
                                    }

                                    if (hasTip)
                                    {
                                        content += "</div>";
                                        content += string.Format("<p class='p4-text' {0}>{1}</p>", tabTimeStyleCss, PageLangs.Get(control.TitleKey, control.Tip));
                                    }
                                    content += "</div>";
                                    break;
                                case "CalendarPicker":
                                    content += string.Format(outSideHtml, outSideCssClass, string.Empty);
                                    content += string.Format("<input type='date' id='{0}' name='{0}' value='{1}' {2} {3} />",
                                        control.KeyName, DateTime.Now.Date.ToString("yyyy-MM-dd"), tabTimeStyleCss, disabledAttr);
                                    content += "</div>";
                                    break;
                                case "CheckBox":
                                    content += string.Format(outSideHtml, outSideCssClass, string.Empty);
                                    content += string.Format("<input type='checkbox' name='{0}' value='{0}' {1} {2}>{3}</input>",
                                        control.KeyName, tabTimeStyleCss, disabledAttr, PageLangs.Get(control.TitleKey, control.Text));
                                    content += "</div>";
                                    break;
                                case "RadioButton":
                                    bool isRow = control.ListItem.Count == 1;

                                    if (!lasTagName.Equals(control.TagName))
                                    {
                                        outSideCssClass = cell.IsHeader.Equals("Y") ? "col-2B" : isRow ? "col-10 col10-boxA" : "col-10";
                                        content += string.Format(outSideHtml, outSideCssClass, string.Empty);
                                    }

                                    content += "<div>";
                                    for (int j = 0; j < control.ListItem.Count; j++)
                                    {
                                        ApplyTypeContentListItem listItem = control.ListItem[j];
                                        content += string.Format("<input type='radio' name='{0}' value='{1}' {2} {3}>{4}</input>",
                                            control.KeyName, listItem.OptionValue, j == 0 ? tabTimeStyleCss : string.Format("style='margin-left: 9px;'"),
                                            disabledAttr, PageLangs.Get(listItem.TitleKey, listItem.OptionName));
                                    }
                                    content += "</div>";

                                    if (i + 1 < cell.Control.Count)
                                    {
                                        ApplyTypeContentControl nextControl = cell.Control[i + 1];
                                        if (!nextControl.TagName.Equals(control.TagName))
                                        {
                                            content += "</div>";
                                        }
                                    }
                                    else
                                    {
                                        content += "</div>";
                                    }
                                    break;
                                case "DropDownList":
                                    content += string.Format(outSideHtml, outSideCssClass, string.Empty);
                                    content += string.Format("<select name='{0}' {1} {2}>", control.KeyName, tabTimeStyleCss, disabledAttr);
                                    foreach (ApplyTypeContentListItem listItem in control.ListItem)
                                    {
                                        content += string.Format("<option name='{0}_{1}' value='{0}'>{2}</option>", control.KeyName, listItem.OptionValue, PageLangs.Get(listItem.TitleKey, listItem.OptionName));
                                    }
                                    content += "</select>";
                                    content += "</div>";
                                    break;
                            }
                            lasTagName = control.TagName;
                        }
                    }
                    content += "</div>";
                }
            }

            content = content.Replace("\\", "\\\\").Replace("\'", "\"");
        }

        return new Result
        {
            success = true,
            attacklistvisible = showAttackList,
            coSignuservisible = showCoSignUser,
            fileuploadvisible = showFileUpload,
            bproleid = bpRoleId,
            bpchainid = bpChainId,
            remark = remark,
            content = content
        };
    }

    public string GetAmsSystem(HttpContext context)
    {
        var content = string.Empty;

        var yz = new YZRequest(context);
        var deptNo = yz.GetString("deptno");

        var uc = new AutoComplete();
        uc.ID = "acSysName";
        uc.TextField = "Sys_Name";
        uc.ValueField = "ID";
        uc.SearchField = "Sys_Name";
        AutoCompleteColumn column = new AutoCompleteColumn();
        column.BaseFieldName = "Sys_Name";
        column.Title = "系統名稱";
        column.Width = 250;
        uc.Columns.Add(column);

        uc.DataSource = _frm029Srv.GetAmsSystemData(deptNo);
        uc.DataBind();

        using (var myTextWriter = new StringWriter(new StringBuilder()))
        using (var myWriter = new HtmlTextWriter(myTextWriter))
        {
            uc.RenderControl(myWriter);//輸出控件html格式
            content = myTextWriter.ToString();
        }

        return content;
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
    public string attacklistvisible { get; set; }
    public string coSignuservisible { get; set; }
    public string fileuploadvisible { get; set; }
    public string bproleid { get; set; }
    public string bpchainid { get; set; }
    public string remark { get; set; }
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

    public bool IsRequired()
    {
        foreach (ApplyTypeContentCell cell in Cell)
        {
            if (cell.IsHeader.Equals("N"))
            {
                return cell.IsRequired();
            }
        }

        return false;
    }
}

public class ApplyTypeContentCell
{
    public int Cell_Idx { get; set; }
    public string IsHeader { get; set; }
    public string HasSpan { get; set; }
    public string ColSpan { get; set; }
    public List<ApplyTypeContentControl> Control { get; set; }


    public bool IsRequired()
    {
        foreach (ApplyTypeContentControl control in Control)
        {
            return (!string.IsNullOrEmpty(control.Required) && control.Required.Equals("Y"));
        }

        return false;
    }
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

    //CalendarPicker Properties
    public string Date { get; set; }

    //Label, TextBox, CheckBox Properties
    public string Text { get; set; }

    //TextBox Properties
    public int Rows { get; set; }
    public string HasTip { get; set; }
    public string Tip { get; set; }

    //RadioButton Properties
    public string IsCheck { get; set; }

    //DropDownList
    public string SelectedValue { get; set; }

    //RadioButton, DropDownList Properties
    public List<ApplyTypeContentListItem> ListItem { get; set; }
}

public class ApplyTypeContentListItem
{
    public string OptionName { get; set; }
    public string OptionValue { get; set; }
    public string IsCheck { get; set; }
    public string TitleKey { get; set; }
}

