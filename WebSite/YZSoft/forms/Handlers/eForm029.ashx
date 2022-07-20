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
    private readonly IMsgService _msgSrv;
    private readonly FRM029Service _frmSrv;
    private readonly ProcessService _processSrv;

    public eForm029()
    {
        _dbSrv = new DbService();
        _encryptSrv = new EncryptService();
        _configSrv = new ConfigService();
        _bpmClientSrv = new BPMClientService();
        _logSrv = new LogService();
        _msgSrv = new MsgService();
        _frmSrv = new FRM029Service(_dbSrv);
        _processSrv = new ProcessService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form029Data>();
        var result = new FRM029DestinationUser();
        var bpStation = GetBPstation();
        result.BpStation = bpStation;
        result.HasReceiver = formData.FRM029.HasReceiver;

        switch (bpStation)
        {
            case "H":
            case "A":
            case "J":
            case "K":
            case "B":
            case "F":
            case "G":
            case "I":
            case "Finish":
                break;
            default:
                result.MisAdminBpRoleId = _frmSrv.GetMisAdminBpRoleId(formData);
                result.DestinationUserH = _frmSrv.GetAllUsersInStationH(formData);
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                break;
        }

        return result;
    }

    /// <summary>
    /// 取得申請類別的HTML
    /// </summary>
    /// <param name="context"></param>
    /// <returns>申請類別的HTML</returns>
    public object GetApplyTypeContent(HttpContext context)
    {
        var coCode = context.Request.QueryString["coCode"];
        var applyType = context.Request.QueryString["applyType"];

        var applyTypeContentResult = new ApplyTypeContentResult();

        if (!string.IsNullOrEmpty(applyType))
        {
            DataTable dataTable = _frmSrv.GetFRM029_R2(coCode, applyType);

            if (dataTable != null && dataTable.Rows.Count != 0)
            {
                FRM029 frm029 = new FRM029();
                frm029.AttackListVisible = dataTable.Rows[0]["AttackListVisible"].ToString();
                frm029.CoSignUserVisible = dataTable.Rows[0]["CoSignUserVisible"].ToString();
                frm029.FileUploadVisible = dataTable.Rows[0]["FileUploadVisible"].ToString();
                frm029.NoteTitleKey = dataTable.Rows[0]["NoteTitleKey"].ToString();
                frm029.Content = dataTable.Rows[0]["content"].ToString();

                applyTypeContentResult = GetApplyContentResult(frm029, "");
            }
        }

        return applyTypeContentResult;
    }

    /// <summary>
    /// 取得申請類別內容的欄位值的Json格式
    /// </summary>
    /// <param name="context"></param>
    /// <returns>申請類別內容的欄位值的Json格式</returns>
    public object GetApplyTypeValue(HttpContext context)
    {
        var coCode = context.Request.QueryString["coCode"];
        var applyType = context.Request.QueryString["applyType"];
        var bpStation = GetBPstation();

        var showAttackList = "Y";
        var showCoSignUser = "Y";
        var showFileUpload = "Y";
        var bpRoleId = "System_Integration_Admin";
        var bpChainId = "supers-6";
        var content = string.Empty;
        var noteTitleKey = string.Empty;
        var applyTypeValues = new List<ApplyTypeValue>();

        if (!string.IsNullOrEmpty(applyType))
        {
            DataTable dataTable = _frmSrv.GetFRM029_R2(coCode, applyType);

            if (dataTable != null && dataTable.Rows.Count != 0)
            {
                showAttackList = dataTable.Rows[0]["AttackListVisible"].ToString();
                showCoSignUser = dataTable.Rows[0]["CoSignUserVisible"].ToString();
                showFileUpload = dataTable.Rows[0]["FileUploadVisible"].ToString();
                bpRoleId = dataTable.Rows[0]["BPRoleID"].ToString();
                bpChainId = dataTable.Rows[0]["BPChainID"].ToString();
                content = dataTable.Rows[0]["content"].ToString().Replace("\\", "\\\\");
                noteTitleKey = dataTable.Rows[0]["NoteTitleKey"].ToString();

                var jsonContent = content.Replace("\\", "\\\\");
                List<ApplyTypeContent> data = JsonConvert.DeserializeObject<List<ApplyTypeContent>>(jsonContent);

                foreach (ApplyTypeContent applyTypeContent in data)
                {
                    string headerName = string.Empty;
                    foreach (ApplyTypeContentCell cell in applyTypeContent.Cell)
                    {
                        for (int i = 0; i < cell.Control.Count; i++)
                        {
                            ApplyTypeContentControl control = cell.Control[i];

                            switch (control.TagName)
                            {
                                case "Label":
                                    if (cell.IsHeader.Equals("Y"))
                                    {
                                        headerName += PageLangs.Get(control.TitleKey, control.Text);
                                    }
                                    break;
                                case "TextBox":
                                case "CalendarPicker":
                                case "CheckBox":
                                case "RadioButton":
                                case "DropDownList":
                                    if (!bpStation.Equals("F"))
                                    {
                                        if (control.KeyName.Equals("HasOffShelf"))
                                        {
                                            continue;
                                        }
                                    }

                                    var applyTypeValue = new ApplyTypeValue()
                                    {
                                        Row_Idx = applyTypeContent.Row_Idx,
                                        Required = applyTypeContent.IsRequired() ? "Y" : "N",
                                        Cell_Idx = cell.Cell_Idx,
                                        TagName = control.TagName,
                                        Idx = control.Idx,
                                        KeyName = control.KeyName,
                                        HeaderName = headerName
                                    };

                                    if (!applyTypeValues.Exists(x => x.KeyName == applyTypeValue.KeyName))
                                        applyTypeValues.Add(applyTypeValue);
                                    break;
                            }
                        }
                    }
                }
            }
        }

        return new ApplyTypeValueResult
        {
            success = true,
            attacklistvisible = showAttackList,
            coSignuservisible = showCoSignUser,
            fileuploadvisible = showFileUpload,
            bproleid = bpRoleId,
            bpchainid = bpChainId,
            content = content,
            notetitlekey = noteTitleKey,
            applytypevalues = applyTypeValues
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
        uc.ValueField = "Id_Value";
        uc.SearchField = "Sys_Name";
        uc.Height = 25;
        uc.OnClientSelectedValueChanged = "function(){$('#btnSetupUsagerAdd').focus();}";
        AutoCompleteColumn column = new AutoCompleteColumn();
        column.BaseFieldName = "Sys_Name";
        column.Title = "系統名稱";
        column.Width = 250;
        uc.Columns.Add(column);

        uc.DataSource = _frmSrv.GetAmsSystemData(deptNo);
        uc.DataBind();

        using (var myTextWriter = new StringWriter(new StringBuilder()))
        using (var myWriter = new HtmlTextWriter(myTextWriter))
        {
            uc.RenderControl(myWriter);//輸出控件html格式
            content = myTextWriter.ToString();
        }

        return content;
    }

    public object LoadApplyTypeContent(HttpContext context)
    {
        var formData = GetFormData<Form029Data>();

        var applyTypeContentResult = new ApplyTypeContentResult();

        if (formData.FRM029 != null)
        {
            var bpStation = GetBPstation();

            if (string.IsNullOrEmpty(bpStation))
            {
                applyTypeContentResult = GetApplyContentResult(formData.FRM029, bpStation);
            }
            else
            {
                applyTypeContentResult = GetApproveContentResult(formData.FRM029, bpStation);
            }
        }

        return applyTypeContentResult;
    }

    public object SendReceiverReminderMail(HttpContext context)
    {
        var formData = GetFormData<Form029Data>();

        if (formData.FRM029 == null || string.IsNullOrEmpty(formData.FRM029.ReceiveEmpNo))
        {
            return new Result
            {
                success = false,
                msg = "未有收件人工號！"
            };
        }

        var receiver = new List<string>(formData.FRM029.ReceiveEmpNo.Split(new char[] { ';' }));
        var mailContent = new StringBuilder();

        try
        {
            receiver.AddRange(formData.FRM029.ReceiveEmpNo.Split(new char[] { ';' }));

            mailContent.AppendFormat("本郵件為電子表單系統自動通知，請勿回覆，謝謝<BR /><BR />");
            mailContent.AppendFormat("長官您好! 通知您以下訊息：<BR /><BR />");
            mailContent.AppendFormat("公司部門: ({0}){1}<BR />", formData.APP_EFORM_COMMON.Cocode, formData.APP_EFORM_COMMON.ApplyDeptNO);
            mailContent.AppendFormat("員工: {0}({1}) 於{2}日，發起應用系統使用申請表({3})<BR />",
                formData.APP_EFORM_COMMON.ApplyEmpName, formData.APP_EFORM_COMMON.ApplyEmpNo, formData.APP_EFORM_COMMON.ApplyDate.FormatString(),
                formData.APP_EFORM_COMMON.FormInstID);
            mailContent.AppendFormat("系統名稱: {0}<BR />", formData.FRM029.SystemName);
            mailContent.AppendFormat("<font color='#FF0000'>請儘速協助處理，謝謝！</font><BR /><BR />");
            mailContent.AppendFormat("Best Regards<BR />");
            mailContent.AppendFormat("Information Management Div<BR />");
            mailContent.AppendFormat("TOPCO SCIENTIFIC Co., LTD<BR />");

            return new Result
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
                    Category = "eForm029Reminder",
                    ExecDate = DateTime.Now,
                    Receiver = receiver.Last(),
                    Subject = string.Format("【通知】({0}){1} 發起應用系統使用申請表({2}) 【已通知】",
                                formData.APP_EFORM_COMMON.ApplyEmpNo, formData.APP_EFORM_COMMON.ApplyEmpName,
                                formData.APP_EFORM_COMMON.FormInstID),
                    Body = mailContent.ToString()
                })
            };
        }
        catch (Exception ex)
        {
            _logSrv.Log(LogLevel.Information, ex, string.Format("發起應用系統使用申請表通知失敗：{0} {1}",
                formData.APP_EFORM_COMMON.FormInstID, formData.APP_EFORM_COMMON.ApplyEmpNo));

            return new Result { success = false };
        }
    }

    /// <summary>
    /// 取得申請類別發起內容
    /// </summary>
    /// <param name="frm029">應用系統使用申請表物件</param>
    /// <returns>申請類別內容</returns>
    private ApplyTypeContentResult GetApplyContentResult(FRM029 frm029, string bpStation)
    {
        var content = string.Empty;
        var remark = string.Empty;

        if (!string.IsNullOrEmpty(frm029.Content))
        {
            remark = string.IsNullOrEmpty(frm029.NoteTitleKey) ? string.Empty : string.Format("<p class='ListText font-red'>{0}</p>",
                        PageLangs.Get(frm029.NoteTitleKey, "注意事項：填具本申請表執行放行作業前，請務必依據資訊安全作業確認或提供無資安病毒依據。")).Replace("\\", "\\\\").Replace("\'", "\"");

            var jsonContent = frm029.Content.Replace("\\", "\\\\");
            List<ApplyTypeContent> data = JsonConvert.DeserializeObject<List<ApplyTypeContent>>(jsonContent);
            List<ApplyTypeValue> dataValues = new List<ApplyTypeValue>();

            if (!string.IsNullOrEmpty(frm029.ContentValue))
            {
                dataValues = JsonConvert.DeserializeObject<List<ApplyTypeValue>>(frm029.ContentValue);
            }
            var hasValue = dataValues.Count != 0;

            foreach (ApplyTypeContent applyTypeContent in data)
            {
                content += "<div class='row TBborder'>";
                var lasTagName = string.Empty;
                foreach (ApplyTypeContentCell cell in applyTypeContent.Cell)
                {
                    string outSideCssClass = cell.IsHeader.Equals("Y") ? "col-2 Title bg-gray" : "col-10 ContentB";
                    string outSideHtml = "<div class='{0}' {1}>";

                    for (int i = 0; i < cell.Control.Count; i++)
                    {
                        ApplyTypeContentControl control = cell.Control[i];
                        int tabTimepx = control.TabTime * 20;
                        string tabTimeCss = control.HasTab.Equals("Y") ? string.Format("margin-left:{0}px;", tabTimepx) : string.Empty;
                        string tabTimeStyleCss = control.HasTab.Equals("Y") ? string.Format("style='{0}'", tabTimeCss) : string.Empty;
                        string disabledAttr = control.Enabled == null || control.Enabled.Equals("Y") ? string.Empty : "disabled";
                        var value = string.Empty;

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
                                        content += "<span class='TableText font-red'>*</span>";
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

                                if (hasValue)
                                {
                                    var applyTypeValue = dataValues.FirstOrDefault<ApplyTypeValue>(x => x.Row_Idx == applyTypeContent.Row_Idx && x.Cell_Idx == cell.Cell_Idx && x.Idx == control.Idx);
                                    if (applyTypeValue != null)
                                    {
                                        value = applyTypeValue.Value;
                                    }
                                }

                                outSideCssClass = cell.IsHeader.Equals("Y") ? "col-2 Title bg-gray" : hasTip ? "col-10 ContentB BrText" : "col-10 ContentB";
                                content += string.Format(outSideHtml, outSideCssClass, string.Empty);

                                bool isTextArea = control.Rows > 1;
                                if (isTextArea)
                                {
                                    content += string.Format("<textarea type='text' id='{0}' name='{0}' rows='{1}' {2} {3}>{4}</textarea>",
                                        control.KeyName, control.Rows, tabTimeStyleCss, disabledAttr, value);
                                }
                                else
                                {
                                    content += string.Format("<input type='text' id='{0}' name='{0}' style='width: 100%; {1}' {2} value='{3}' />",
                                        control.KeyName, tabTimeCss, disabledAttr, value);
                                }

                                if (hasTip)
                                {
                                    content += string.Format("<p class='TableText font-red' {0}>{1}</p>", tabTimeStyleCss, PageLangs.Get(control.TitleKey, control.Tip));
                                }
                                content += "</div>";
                                break;
                            case "CalendarPicker":
                                value = DateTime.Now.Date.ToString("yyyy-MM-dd");
                                if (hasValue)
                                {
                                    var applyTypeValue = dataValues.FirstOrDefault<ApplyTypeValue>(x => x.Row_Idx == applyTypeContent.Row_Idx && x.Cell_Idx == cell.Cell_Idx && x.Idx == control.Idx);
                                    if (applyTypeValue != null)
                                    {
                                        value = applyTypeValue.Value.Replace("/", "-");
                                    }
                                }

                                content += string.Format(outSideHtml, outSideCssClass, string.Empty);
                                content += "<div class='DateElement'>";
                                content += "<span class='datepicker-toggle'>";
                                content += "<span class='datepicker-toggle-button'></span>";
                                content += string.Format("<input class='datepicker-input' type='date' id='{0}' name='{0}' value='{1}' {2} {3} />",
                                    control.KeyName, value, tabTimeStyleCss, disabledAttr);
                                content += "</span>";
                                content += "</div>";
                                content += "</div>";
                                break;
                            case "CheckBox":
                                if (!bpStation.Equals("F"))
                                {
                                    if (control.KeyName.Equals("HasOffShelf"))
                                    {
                                        continue;
                                    }
                                }
                                if (hasValue)
                                {
                                    var applyTypeValue = dataValues.FirstOrDefault<ApplyTypeValue>(x => x.KeyName == control.KeyName);
                                    if (applyTypeValue != null)
                                    {
                                        value = applyTypeValue.Value;
                                    }
                                }

                                content += string.Format(outSideHtml, outSideCssClass, string.Empty);
                                content += string.Format("<input type='checkbox' name='{0}' value='{0}' {1} {2} {3}>{4}</input>",
                                    control.KeyName, tabTimeStyleCss, disabledAttr, control.KeyName.Equals(value) ? "checked" : string.Empty,
                                    PageLangs.Get(control.TitleKey, control.Text));
                                content += "</div>";
                                break;
                            case "RadioButton":
                                bool isRow = control.ListItem.Count == 1;

                                if (!lasTagName.Equals(control.TagName))
                                {
                                    outSideCssClass = cell.IsHeader.Equals("Y") ? "col-2 Title bg-gray" : isRow ? "col-10 ContentB BrText" : "col-10 ContentB";
                                    content += string.Format(outSideHtml, outSideCssClass, string.Empty);
                                }

                                if (hasValue)
                                {
                                    var applyTypeValue = dataValues.FirstOrDefault<ApplyTypeValue>(x => x.KeyName == control.KeyName);
                                    if (applyTypeValue != null)
                                    {
                                        value = applyTypeValue.Value;
                                    }
                                }

                                content += "<div class='col-12 tr-box'>";
                                for (int j = 0; j < control.ListItem.Count; j++)
                                {
                                    ApplyTypeContentListItem listItem = control.ListItem[j];

                                    if (control.KeyName.Equals("ScanResult"))
                                    {
                                        if (!string.IsNullOrEmpty(value))
                                        {
                                            disabledAttr = string.Empty;
                                        }
                                    }

                                    content += "<div class='form-check form-check-inline'>";
                                    content += string.Format("<input class='form-check-input' type='radio' name='{0}' value='{1}' {2} {3} {4}>{5}</input>",
                                        control.KeyName, listItem.OptionValue, j == 0 ? tabTimeStyleCss : string.Empty,
                                        disabledAttr, listItem.OptionValue.Equals(value) ? "checked" : string.Empty,
                                        PageLangs.Get(listItem.TitleKey, listItem.OptionName));
                                    content += "</div>";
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
                                if (hasValue)
                                {
                                    var applyTypeValue = dataValues.FirstOrDefault<ApplyTypeValue>(x => x.Row_Idx == applyTypeContent.Row_Idx && x.Cell_Idx == cell.Cell_Idx && x.Idx == control.Idx);
                                    if (applyTypeValue != null)
                                    {
                                        value = applyTypeValue.Value;
                                    }
                                }

                                content += string.Format(outSideHtml, outSideCssClass, string.Empty);
                                content += string.Format("<select name='{0}' {1} {2}>", control.KeyName, tabTimeStyleCss, disabledAttr);
                                foreach (ApplyTypeContentListItem listItem in control.ListItem)
                                {
                                    content += string.Format("<option name='{0}_{1}' value='{0}' {2}>{3}</option>",
                                        control.KeyName, listItem.OptionValue,
                                        control.KeyName.Equals(value) ? "selected" : string.Empty,
                                        PageLangs.Get(listItem.TitleKey, listItem.OptionName));
                                }
                                content += "</select>";
                                content += "</div>";
                                break;
                        }
                        lasTagName = control.TagName;
                    }
                }
                //移除空的資料列
                if (!content.EndsWith("<div class='row TBborder'>"))
                {
                    content += "</div>";
                }
                else
                {
                    content = content.Remove(content.Length - 26);
                }
            }

            content = content.Replace("\\", "\\\\").Replace("\'", "\"");
        }

        return new ApplyTypeContentResult
        {
            success = true,
            attacklistvisible = frm029.AttackListVisible,
            coSignuservisible = frm029.CoSignUserVisible,
            fileuploadvisible = frm029.FileUploadVisible,
            remark = remark,
            content = content
        };
    }

    /// <summary>
    /// 取得申請類別簽核內容
    /// </summary>
    /// <param name="frm029">應用系統使用申請表物件</param>
    /// <returns>申請類別內容</returns>
    private ApplyTypeContentResult GetApproveContentResult(FRM029 frm029, string bpStation)
    {
        var content = string.Empty;
        var remark = string.Empty;

        if (!string.IsNullOrEmpty(frm029.Content))
        {
            remark = string.IsNullOrEmpty(frm029.NoteTitleKey) ? string.Empty : string.Format("<p class='ListText font-red'>{0}</p>",
                        PageLangs.Get(frm029.NoteTitleKey, "注意事項：填具本申請表執行放行作業前，請務必依據資訊安全作業確認或提供無資安病毒依據。")).Replace("\\", "\\\\").Replace("\'", "\"");

            var jsonContent = frm029.Content.Replace("\\", "\\\\");
            List<ApplyTypeContent> data = JsonConvert.DeserializeObject<List<ApplyTypeContent>>(jsonContent);
            List<ApplyTypeValue> dataValues = new List<ApplyTypeValue>();

            if (!string.IsNullOrEmpty(frm029.ContentValue))
            {
                dataValues = JsonConvert.DeserializeObject<List<ApplyTypeValue>>(frm029.ContentValue);
            }
            var hasValue = dataValues.Count != 0;

            foreach (ApplyTypeContent applyTypeContent in data)
            {
                content += "<div class='row TBborder'>";
                var lasTagName = string.Empty;
                foreach (ApplyTypeContentCell cell in applyTypeContent.Cell)
                {
                    string outSideCssClass = cell.IsHeader.Equals("Y") ? "col-2 Title bg-gray" : "col-10 ContentB";
                    string outSideHtml = "<div class='{0}' {1}>";

                    for (int i = 0; i < cell.Control.Count; i++)
                    {
                        ApplyTypeContentControl control = cell.Control[i];
                        int tabTimepx = control.TabTime * 20;
                        string tabTimeCss = control.HasTab.Equals("Y") ? string.Format("margin-left:{0}px;", tabTimepx) : string.Empty;
                        string tabTimeStyleCss = control.HasTab.Equals("Y") ? string.Format("style='{0}'", tabTimeCss) : string.Empty;
                        string disabledAttr = "disabled";
                        var value = string.Empty;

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

                                if (hasValue)
                                {
                                    var applyTypeValue = dataValues.FirstOrDefault<ApplyTypeValue>(x => x.Row_Idx == applyTypeContent.Row_Idx && x.Cell_Idx == cell.Cell_Idx && x.Idx == control.Idx);
                                    if (applyTypeValue != null)
                                    {
                                        value = applyTypeValue.Value;
                                    }
                                }

                                outSideCssClass = cell.IsHeader.Equals("Y") ? "col-10 ContentB BrText" : "col-10 ContentB";
                                content += string.Format(outSideHtml, outSideCssClass, string.Empty);
                                content += string.Format("<label id='{0}' name='{0}' style='text-align: left;'>{1}</label>",
                                        control.KeyName, value.Replace("\n", "<br>"));

                                content += "</div>";
                                break;
                            case "CalendarPicker":
                                value = DateTime.Now.Date.ToString("yyyy-MM-dd");
                                if (hasValue)
                                {
                                    var applyTypeValue = dataValues.FirstOrDefault<ApplyTypeValue>(x => x.Row_Idx == applyTypeContent.Row_Idx && x.Cell_Idx == cell.Cell_Idx && x.Idx == control.Idx);
                                    if (applyTypeValue != null)
                                    {
                                        value = applyTypeValue.Value;
                                    }
                                }

                                content += string.Format(outSideHtml, outSideCssClass, string.Empty);
                                content += string.Format("<label id='{0}' name='{0}'>{1}</label>",
                                        control.KeyName, value);
                                content += "</div>";
                                break;
                            case "CheckBox":
                                if (bpStation.Equals("F"))
                                {
                                    if (control.KeyName.Equals("HasOffShelf"))
                                    {
                                        disabledAttr = string.Empty;
                                    }
                                }
                                else
                                {
                                    if (control.KeyName.Equals("HasOffShelf")
                                        && !(new List<string>(new string[] { "G", "I", "Finish" }).Contains(bpStation)))
                                    {
                                        continue;
                                    }
                                }
                                if (hasValue)
                                {
                                    var applyTypeValue = dataValues.FirstOrDefault<ApplyTypeValue>(x => x.KeyName == control.KeyName);
                                    if (applyTypeValue != null)
                                    {
                                        value = applyTypeValue.Value;
                                    }
                                }

                                content += string.Format(outSideHtml, outSideCssClass, string.Empty);
                                content += string.Format("<input type='checkbox' name='{0}' value='{0}' {1} {2} {3}>{4}</input>",
                                    control.KeyName, tabTimeStyleCss, disabledAttr, control.KeyName.Equals(value) ? "checked" : string.Empty,
                                    PageLangs.Get(control.TitleKey, control.Text));
                                content += "</div>";
                                break;
                            case "RadioButton":
                                bool isRow = control.ListItem.Count == 1;

                                if (!lasTagName.Equals(control.TagName))
                                {
                                    outSideCssClass = cell.IsHeader.Equals("Y") ? "col-2 Title bg-gray" : isRow ? "col-10 ContentB BrText" : "col-10 ContentB";
                                    content += string.Format(outSideHtml, outSideCssClass, string.Empty);
                                }

                                if (hasValue)
                                {
                                    var applyTypeValue = dataValues.FirstOrDefault<ApplyTypeValue>(x => x.KeyName == control.KeyName);
                                    if (applyTypeValue != null)
                                    {
                                        value = applyTypeValue.Value;
                                    }
                                }

                                content += "<div class='col-12 tr-box'>";
                                for (int j = 0; j < control.ListItem.Count; j++)
                                {
                                    ApplyTypeContentListItem listItem = control.ListItem[j];

                                    if (control.KeyName.Equals("ScanResult"))
                                    {
                                        if (!string.IsNullOrEmpty(value) && string.IsNullOrEmpty(bpStation))
                                        {
                                            disabledAttr = string.Empty;
                                        }
                                    }

                                    content += "<div class='form-check form-check-inline'>";
                                    content += string.Format("<input class='form-check-input' type='radio' name='{0}' value='{1}' {2} {3} {4}>{5}</input>",
                                        control.KeyName, listItem.OptionValue, j == 0 ? tabTimeStyleCss : string.Format("style='margin-left: 9px;'"),
                                        disabledAttr, listItem.OptionValue.Equals(value) ? "checked" : string.Empty,
                                        PageLangs.Get(listItem.TitleKey, listItem.OptionName));
                                    content += "</div>";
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
                                if (hasValue)
                                {
                                    var applyTypeValue = dataValues.FirstOrDefault<ApplyTypeValue>(x => x.Row_Idx == applyTypeContent.Row_Idx && x.Cell_Idx == cell.Cell_Idx && x.Idx == control.Idx);
                                    if (applyTypeValue != null)
                                    {
                                        value = applyTypeValue.Value;
                                    }
                                }

                                content += string.Format(outSideHtml, outSideCssClass, string.Empty);
                                content += string.Format("<label id='{0}' name='{0}'>{1}</label>",
                                        control.KeyName, value);

                                content += "</div>";
                                break;
                        }
                        lasTagName = control.TagName;
                    }
                }
                //移除空的資料列
                if (!content.EndsWith("<div class='row TBborder'>"))
                {
                    content += "</div>";
                }
                else
                {
                    content = content.Remove(content.Length - 26);
                }
            }

            content = content.Replace("\\", "\\\\").Replace("\'", "\"");
        }

        return new ApplyTypeContentResult
        {
            success = true,
            attacklistvisible = frm029.AttackListVisible,
            coSignuservisible = frm029.CoSignUserVisible,
            fileuploadvisible = frm029.FileUploadVisible,
            remark = remark,
            content = content
        };
    }

    /// <summary>
    /// 取得申請類別簽核內容
    /// </summary>
    /// <param name="frm029">應用系統使用申請表物件</param>
    /// <returns>申請類別內容</returns>
    private ApplyTypeContentResult GetApproveContentResult1(FRM029 frm029, string bpStation)
    {
        var content = string.Empty;
        var remark = string.Empty;

        if (!string.IsNullOrEmpty(frm029.Content))
        {
            remark = string.IsNullOrEmpty(frm029.NoteTitleKey) ? string.Empty : string.Format("<p class='ListText font-red'>{0}</p>",
                        PageLangs.Get(frm029.NoteTitleKey, "注意事項：填具本申請表執行放行作業前，請務必依據資訊安全作業確認或提供無資安病毒依據。")).Replace("\\", "\\\\").Replace("\'", "\"");

            var jsonContent = frm029.Content.Replace("\\", "\\\\");
            List<ApplyTypeContent> data = JsonConvert.DeserializeObject<List<ApplyTypeContent>>(jsonContent);
            List<ApplyTypeValue> dataValues = new List<ApplyTypeValue>();

            if (!string.IsNullOrEmpty(frm029.ContentValue))
            {
                dataValues = JsonConvert.DeserializeObject<List<ApplyTypeValue>>(frm029.ContentValue);
            }
            var hasValue = dataValues.Count != 0;

            foreach (ApplyTypeContent applyTypeContent in data)
            {
                content += "<div class='row TBborder'>";
                var lasTagName = string.Empty;
                foreach (ApplyTypeContentCell cell in applyTypeContent.Cell)
                {
                    string outSideCssClass = cell.IsHeader.Equals("Y") ? "col-2 Title bg-gray" : "col-10 ContentB";
                    string outSideHtml = "<div class='{0}' {1}>";

                    for (int i = 0; i < cell.Control.Count; i++)
                    {
                        ApplyTypeContentControl control = cell.Control[i];
                        int tabTimepx = control.TabTime * 20;
                        string tabTimeCss = control.HasTab.Equals("Y") ? string.Format("margin-left:{0}px;", tabTimepx) : string.Empty;
                        string tabTimeStyleCss = control.HasTab.Equals("Y") ? string.Format("style='{0}'", tabTimeCss) : string.Empty;
                        string disabledAttr = "disabled";
                        var value = string.Empty;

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

                                if (hasValue)
                                {
                                    var applyTypeValue = dataValues.FirstOrDefault<ApplyTypeValue>(x => x.Row_Idx == applyTypeContent.Row_Idx && x.Cell_Idx == cell.Cell_Idx && x.Idx == control.Idx);
                                    if (applyTypeValue != null)
                                    {
                                        value = applyTypeValue.Value;
                                    }
                                }

                                outSideCssClass = cell.IsHeader.Equals("Y") ? "col-10 ContentB BrText" : "col-10 ContentB";
                                content += string.Format(outSideHtml, outSideCssClass, string.Empty);
                                content += string.Format("<label id='{0}' name='{0}' style='text-align: left;'>{1}</label>",
                                        control.KeyName, value.Replace("\n", "<br>"));

                                content += "</div>";
                                break;
                            case "CalendarPicker":
                                value = DateTime.Now.Date.ToString("yyyy-MM-dd");
                                if (hasValue)
                                {
                                    var applyTypeValue = dataValues.FirstOrDefault<ApplyTypeValue>(x => x.Row_Idx == applyTypeContent.Row_Idx && x.Cell_Idx == cell.Cell_Idx && x.Idx == control.Idx);
                                    if (applyTypeValue != null)
                                    {
                                        value = applyTypeValue.Value;
                                    }
                                }

                                content += string.Format(outSideHtml, outSideCssClass, string.Empty);
                                content += string.Format("<label id='{0}' name='{0}'>{1}</label>",
                                        control.KeyName, value);
                                content += "</div>";
                                break;
                            case "CheckBox":
                                if (bpStation.Equals("F"))
                                {
                                    if (control.KeyName.Equals("HasOffShelf"))
                                    {
                                        disabledAttr = string.Empty;
                                    }
                                }
                                else
                                {
                                    if (control.KeyName.Equals("HasOffShelf")
                                        && !(new List<string>(new string[] { "G", "I", "Finish" }).Contains(bpStation)))
                                    {
                                        continue;
                                    }
                                }
                                if (hasValue)
                                {
                                    var applyTypeValue = dataValues.FirstOrDefault<ApplyTypeValue>(x => x.KeyName == control.KeyName);
                                    if (applyTypeValue != null)
                                    {
                                        value = applyTypeValue.Value;
                                    }
                                }

                                content += string.Format(outSideHtml, outSideCssClass, string.Empty);
                                content += string.Format("<input type='checkbox' name='{0}' value='{0}' {1} {2} {3}>{4}</input>",
                                    control.KeyName, tabTimeStyleCss, disabledAttr, control.KeyName.Equals(value) ? "checked" : string.Empty,
                                    PageLangs.Get(control.TitleKey, control.Text));
                                content += "</div>";
                                break;
                            case "RadioButton":
                                bool isRow = control.ListItem.Count == 1;

                                if (!lasTagName.Equals(control.TagName))
                                {
                                    outSideCssClass = cell.IsHeader.Equals("Y") ? "col-2 Title bg-gray" : isRow ? "col-10 ContentB BrText" : "col-10 ContentB";
                                    content += string.Format(outSideHtml, outSideCssClass, string.Empty);
                                }

                                if (hasValue)
                                {
                                    var applyTypeValue = dataValues.FirstOrDefault<ApplyTypeValue>(x => x.KeyName == control.KeyName);
                                    if (applyTypeValue != null)
                                    {
                                        value = applyTypeValue.Value;
                                    }
                                }

                                content += "<div class='col-12 tr-box'>";
                                for (int j = 0; j < control.ListItem.Count; j++)
                                {
                                    ApplyTypeContentListItem listItem = control.ListItem[j];

                                    if (control.KeyName.Equals("ScanResult"))
                                    {
                                        if (!string.IsNullOrEmpty(value) && string.IsNullOrEmpty(bpStation))
                                        {
                                            disabledAttr = string.Empty;
                                        }
                                    }

                                    content += "<div class='form-check form-check-inline'>";
                                    content += string.Format("<input class='form-check-input' type='radio' name='{0}' value='{1}' {2} {3} {4}>{5}</input>",
                                        control.KeyName, listItem.OptionValue, j == 0 ? tabTimeStyleCss : string.Format("style='margin-left: 9px;'"),
                                        disabledAttr, listItem.OptionValue.Equals(value) ? "checked" : string.Empty,
                                        PageLangs.Get(listItem.TitleKey, listItem.OptionName));
                                    content += "</div>";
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
                                if (hasValue)
                                {
                                    var applyTypeValue = dataValues.FirstOrDefault<ApplyTypeValue>(x => x.Row_Idx == applyTypeContent.Row_Idx && x.Cell_Idx == cell.Cell_Idx && x.Idx == control.Idx);
                                    if (applyTypeValue != null)
                                    {
                                        value = applyTypeValue.Value;
                                    }
                                }

                                content += string.Format(outSideHtml, outSideCssClass, string.Empty);
                                content += string.Format("<label id='{0}' name='{0}'>{1}</label>",
                                        control.KeyName, value);

                                content += "</div>";
                                break;
                        }
                        lasTagName = control.TagName;
                    }
                }
                //移除空的資料列
                if (!content.EndsWith("<div class='row TBborder'>"))
                {
                    content += "</div>";
                }
                else
                {
                    content = content.Remove(content.Length - 26);
                }
            }

            content = content.Replace("\\", "\\\\").Replace("\'", "\"");
        }

        return new ApplyTypeContentResult
        {
            success = true,
            attacklistvisible = frm029.AttackListVisible,
            coSignuservisible = frm029.CoSignUserVisible,
            fileuploadvisible = frm029.FileUploadVisible,
            remark = remark,
            content = content
        };
    }
}

class Result
{
    public bool success { get; set; }
    public string msg { get; set; }
}

class ApplyTypeContentResult : Result
{
    public string attacklistvisible { get; set; }
    public string coSignuservisible { get; set; }
    public string fileuploadvisible { get; set; }
    public string bproleid { get; set; }
    public string bpchainid { get; set; }
    public string remark { get; set; }
    public string content { get; set; }
}

class BPRoleUserResult : Result
{
    public string roleNo { get; set; }
}

class ApplyTypeValueResult : Result
{
    public string attacklistvisible { get; set; }
    public string coSignuservisible { get; set; }
    public string fileuploadvisible { get; set; }
    public string bproleid { get; set; }
    public string bpchainid { get; set; }
    public string content { get; set; }
    public string notetitlekey { get; set; }
    public List<ApplyTypeValue> applytypevalues { get; set; }
}

class UsagersDataResult : Result
{
    public List<UsagersInfo> usagersinfos { get; set; }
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
    public string EditStation { get; set; }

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

public class ApplyTypeValue
{
    public int Row_Idx { get; set; }
    public int Cell_Idx { get; set; }
    public int Idx { get; set; }
    public string TagName { get; set; }
    public string Required { get; set; }
    public string KeyName { get; set; }
    public string Value { get; set; }
    public string HeaderName { get; set; }
}

