<%@ WebHandler Language="C#" Class="eForm014" %>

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


public class eForm014 : YZServiceHandler
{

    private readonly IDbService _dbSrv;
    private readonly IEncryptService _encryptSrv;
    private readonly IConfigService _configSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private readonly ILogService _logSrv;
    private readonly IMsgService _msgSrv;
    private readonly FRM014Service _frmSrv;
    private readonly ProcessService _processSrv;

    public eForm014()
    {
        _dbSrv = new DbService();
        _encryptSrv = new EncryptService();
        _configSrv = new ConfigService();
        _bpmClientSrv = new BPMClientService();
        _logSrv = new LogService();
        _msgSrv = new MsgService();
        _frmSrv = new FRM014Service(_dbSrv);
        _processSrv = new ProcessService();
    }
    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form014Data>();
        var result = new FRM014DestinationUser();
        var bpStation = GetBPstation();

        switch (bpStation)
        {
            //case "D":
            //case "A":
            //    result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
            //    result.DestinationUserE = _frmSrv.GetAllUsersInStationE(formData);
            //    break;
            //case "E":
            //    //result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
            //    result.DestinationUserE = _frmSrv.GetAllUsersInStationE(formData);
            //    break;
            //case "B":
            //    break;
            default:
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.DestinationUserE = _frmSrv.GetAllUsersInStationE(formData);
                break;
        }

        return result;
    }

    public object GetAcEmp(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cocode = yz.GetString("CoCode");
        //var DutyNo = yz.GetString("DutyNo");
        var jobTypeChangeVal = yz.GetString("JobTypeChangeVal"); // 接收 JobTypeChangeVal


        var uc = new UserControl();
        var ucAtcSelectEmp = uc.LoadControl("~/YZSoft/forms/CommonUILibrary/eform014/UcAtcSelectEmp.ascx");//載入對應的控件
        var ucType = ucAtcSelectEmp.GetType();//取得對應控件的型態
        var html = string.Empty;

        ucType.GetProperty("CoCode").SetValue(ucAtcSelectEmp, cocode, null);//設定控件的屬性
                                                                            // 設定 JobTypeChangeVal 屬性
        ucType.GetProperty("DutyNo").SetValue(ucAtcSelectEmp, jobTypeChangeVal, null);
        ucAtcSelectEmp.DataBind();//控件綁定

        using (var myTextWriter = new StringWriter(new StringBuilder()))
        using (var myWriter = new HtmlTextWriter(myTextWriter))
        {
            ucAtcSelectEmp.RenderControl(myWriter);//輸出控件html格式
            html = myTextWriter.ToString();
        }

        return html;
    }
    public object FinishHandle(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form014Data>();
        var result = new FRM014DestinationUser();
        result.DestinationFinish=_frmSrv.SetDataStationFinish(formData);

        return result;
    }


    private object SendRemindEmail(HttpContext context)
    {
        var formData = GetFormData<Form014Data>();
        // 如果 ODExtNo 是從 data['FormData'] 傳遞過來，則需要手動賦值給 formData.FRM014
        //formData.FRM014.ODExtNo = context.Request.Form["ODExtNo"];

        var mailContent = GetEmailContent_014(formData);
        //var receiver = _frmSrv.GetReceiver(formData);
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
                    SUser = YZAuthHelper.LoginUserAccount,
                    MsgStatus = RemindMessageStatus.Active,
                    MsgType = RemindType.EMail,
                    Category = "eForm014Reminder",
                    ExecDate = DateTime.Now,
                    //Receiver = string.Join(";", receiver),
                    //Subject = string.Format("職務異動通知_{0}", formData.FRM049.ChangeEmpName),
                    Subject = string.Format("新進員工雇用申請表_{0}", formData.APP_EFORM_COMMON.FormInstID),
                    Body = mailContent.ToString()
                })
            };
        }
        catch (Exception ex)
        {
            _logSrv.Log(LogLevel.Information, ex, string.Format("發起新進員工雇用申請表通知失敗：{0} {1}",
               formData.APP_EFORM_COMMON.FormInstID, formData.APP_EFORM_COMMON.ApplyEmpNo));

            return new Result { success = false };
        }
    }
    private StringBuilder GetEmailContent_014(Form014Data formData)
    {
        StringBuilder subject = new StringBuilder();
        subject.AppendFormat("新進員工雇用申請表(申請單號{0})已核准", formData.FRM014.FormInstID);

        StringBuilder content = new StringBuilder();
        content.Append("主管您好，<br />");
        content.AppendFormat("您申請之新進員工雇用申請表(申請單號{0})已核准，經確認後之職缺公告內容如下：<br />", formData.FRM014.FormInstID);
        content.Append("<table style='width: 600px; border-collapse:collapse; border-color:#A0A0A0; border-style:solid; line-height: 19px; font-size:13px' border='1' rules='all' cellspacing='0' cellpadding='5'>");
        content.Append("<tbody>");
        content.AppendFormat("<tr><td bgcolor='#f1f1f1' colspan='2'>職缺公告日期</td><td width='70%'>{0}</td></tr>", formData.FRM014.AnnounceDate);
        content.AppendFormat("<tr><td bgcolor='#f1f1f1' colspan='2'>公告職務名稱</td><td>{0}</td></tr>", formData.FRM014.ExtDutyScript);
        content.AppendFormat("<tr><td bgcolor='#f1f1f1' colspan='2'>需求人數</td><td>{0}</td></tr>", formData.FRM014.NeedQty);
        content.AppendFormat("<tr><td bgcolor='#f1f1f1' colspan='2'>工作地點</td><td>{0}</td></tr>", formData.FRM014.JobAddress);
        content.AppendFormat("<tr><td bgcolor='#f1f1f1' colspan='2'>人員性質</td><td>{0}</td></tr>", formData.FRM014.EmpType);
        content.AppendFormat("<tr><td bgcolor='#f1f1f1' colspan='2'>工作內容</td><td>{0}</td></tr>", formData.FRM014.JobScript);
        content.Append("<tr><td bgcolor='#f1f1f1' rowspan='5' width='15%' style='border-right: #a0a0a0 1px solid'>資格條件</td>");
        content.AppendFormat("<td bgcolor='#f1f1f1' width='15%'>學歷</td><td>{0}</td></tr>", formData.FRM014.EducationName);
        content.AppendFormat("<tr><td bgcolor='#f1f1f1'>科系</td><td>{0}</td></tr>", formData.FRM014.MajorName1);
        //content.AppendFormat("<tr><td bgcolor='#f1f1f1'>語言需求</td><td>{0}</td></tr>", formData.FRM014.LanguageRequirements);
        content.AppendFormat("<tr><td bgcolor='#f1f1f1'>工作經驗</td><td>{0}</td></tr>", formData.FRM014.ExperienceNotes);
        content.AppendFormat("<tr><td bgcolor='#f1f1f1'>技能與證照</td><td>{0}</td></tr>", formData.FRM014.Certificate + formData.FRM014.ComputeSkill);
        content.Append("</tbody>");
        content.Append("</table>");
        content.Append("人資將立即進行招募。<br />");
        content.AppendFormat("如有疑問，請洽本案人資招募承辦人員：{0}，分機{1}，謝謝。",
            //this.eFormRuntime.UserName, (new BizDCD()).GetValueOfDCD003(DCD003.DCD003Fields.EXT_NO, this.eFormRuntime.CoCode, this.eFormRuntime.UserID));
            formData.FRM014.ODEmpName, formData.FRM014.ODExtNo);
        return content;
    }


    public object APIHandle(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form014Data>();
        var result = new FRM014DestinationUser();
        
        _logSrv.Log(LogLevel.Information, "=== APIHandle 開始 ===");
        
        // 詳細記錄接收到的數據
        if (formData != null)
        {
            _logSrv.Log(LogLevel.Information, "接收到的 formData 不為 null");
            
            if (formData.APP_EFORM_COMMON != null)
            {
                _logSrv.Log(LogLevel.Information, string.Format("APP_EFORM_COMMON.FormInstID: '{0}'", 
                    formData.APP_EFORM_COMMON.FormInstID ?? "NULL"));
                _logSrv.Log(LogLevel.Information, string.Format("APP_EFORM_COMMON.Cocode: '{0}'", 
                    formData.APP_EFORM_COMMON.Cocode ?? "NULL"));
            }
            else
            {
                _logSrv.Log(LogLevel.Warning, "APP_EFORM_COMMON 為 null");
            }
            
            if (formData.FRM014 != null)
            {
                _logSrv.Log(LogLevel.Information, string.Format("FRM014.FormInstID: '{0}'", 
                    formData.FRM014.FormInstID ?? "NULL"));
                _logSrv.Log(LogLevel.Information, string.Format("FRM014.JobScript: '{0}'", 
                    formData.FRM014.JobScript ?? "NULL"));
            }
            else
            {
                _logSrv.Log(LogLevel.Warning, "FRM014 為 null");
            }
        }
        else
        {
            _logSrv.Log(LogLevel.Warning, "接收到的 formData 為 null");
        }
        
        // 檢查是否有 FormInstID，如果有則重新從資料庫載入完整數據
        string formInstID = null;
        
        // 從多個來源嘗試獲取 FormInstID
        if (formData != null && formData.APP_EFORM_COMMON != null && 
            !string.IsNullOrEmpty(formData.APP_EFORM_COMMON.FormInstID))
        {
            formInstID = formData.APP_EFORM_COMMON.FormInstID;
        }
        else if (formData != null && formData.FRM014 != null && 
                 !string.IsNullOrEmpty(formData.FRM014.FormInstID))
        {
            formInstID = formData.FRM014.FormInstID;
        }
        
        if (!string.IsNullOrEmpty(formInstID))
        {
            _logSrv.Log(LogLevel.Information, string.Format("🔄 開始從資料庫重新載入表單數據，FormInstID: {0}", formInstID));
            
            // 重新從資料庫載入完整的表單數據
            var reloadedFormData = _frmSrv.ReloadFormDataFromDatabase(formInstID);
            if (reloadedFormData != null)
            {
                _logSrv.Log(LogLevel.Information, "✅ 成功從資料庫重新載入表單數據，替換原始數據");
                formData = reloadedFormData;
                
                // 記錄重新載入後的關鍵數據
                if (reloadedFormData.FRM014 != null)
                {
                    _logSrv.Log(LogLevel.Information, string.Format("重載後 JobScript: '{0}'", 
                        reloadedFormData.FRM014.JobScript ?? "NULL"));
                    _logSrv.Log(LogLevel.Information, string.Format("重載後 JobType: '{0}'", 
                        reloadedFormData.FRM014.JobType ?? "NULL"));
                }
            }
            else
            {
                _logSrv.Log(LogLevel.Warning, "❌ 無法從資料庫重新載入表單數據，使用原始數據");
            }
        }
        else
        {
            _logSrv.Log(LogLevel.Warning, "⚠️ 未找到 FormInstID，無法從資料庫重新載入數據");
        }
        
        _logSrv.Log(LogLevel.Information, "🚀 開始呼叫 PostAPI");
        result.PostAPIFinish = _frmSrv.PostAPI(formData);
        _logSrv.Log(LogLevel.Information, string.Format("📥 PostAPI 執行結果: {0}", result.PostAPIFinish ?? "NULL"));
        
        return result;
    }

    /// <summary>
    /// 檢查 PostAPI 呼叫狀態
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public object CheckAPIStatus(HttpContext context)
    {
        try
        {
            var yzReq = new YZRequest(context);
            var formData = yzReq.GetFromPostData<Form014Data>();
            
            if (formData == null || formData.FRM014 == null || formData.FRM014.FormInstID == null)
            {
                return new { Status = "錯誤：無法獲取表單ID" };
            }

            // 檢查 API 交易記錄
            var apiStatus = _frmSrv.GetAPITransactionStatus(formData.FRM014.FormInstID);
            
            return new { Status = apiStatus };
        }
        catch (Exception ex)
        {
            _logSrv.Log(LogLevel.Warning, ex, "CheckAPIStatus 發生錯誤");
            return new { Status = "檢查狀態時發生錯誤：" + ex.Message };
        }
    }

    /// <summary>
    /// 重新呼叫 PostAPI（適用於失敗重試）
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public object RetryPostAPI(HttpContext context)
    {
        try
        {
            var yzReq = new YZRequest(context);
            var formData = yzReq.GetFromPostData<Form014Data>();
            var result = new FRM014DestinationUser();

            // 獲取表單ID，確保不為 null
            var formInstID = (formData != null && formData.FRM014 != null) 
                ? (formData.FRM014.FormInstID != null ? formData.FRM014.FormInstID : "未知") : "未知";
            
            // 記錄重試日誌
            _logSrv.Log(LogLevel.Information, string.Format("開始重新呼叫 PostAPI，表單ID：{0}", formInstID));

            result.PostAPIFinish = _frmSrv.PostAPI(formData);
            
            // 記錄重試結果
            _logSrv.Log(LogLevel.Information, string.Format("重新呼叫 PostAPI 完成，結果：{0}", 
                result.PostAPIFinish != null ? result.PostAPIFinish : "未知"));
            
            return result;
        }
        catch (Exception ex)
        {
            _logSrv.Log(LogLevel.Warning, ex, "RetryPostAPI 發生錯誤");
            return new FRM014DestinationUser { PostAPIFinish = "重試過程中發生錯誤：" + ex.Message };
        }
    }



}


