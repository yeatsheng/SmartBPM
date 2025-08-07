<%@ WebHandler Language="C#" Class="eForm204" %>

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
using System.Net;
using Topco.WebUserControls.AutoComplete;
using System.Data;
using System.Web.Script.Serialization;


public class eForm204 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly IEncryptService _encryptSrv;
    private readonly IConfigService _configSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private readonly ILogService _logSrv;
    private readonly IMsgService _msgSrv;
    private readonly FRM204Service _frmSrv;
    private readonly ProcessService _processSrv;

    public eForm204()
    {
        _dbSrv = new DbService();
        _encryptSrv = new EncryptService();
        _configSrv = new ConfigService();
        _bpmClientSrv = new BPMClientService();
        _logSrv = new LogService();
        _msgSrv = new MsgService();
        _frmSrv = new FRM204Service(_dbSrv);
        _processSrv = new ProcessService();
    }
    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form204Data>();
        var result = new FRM204DestinationUser();
        var bpStation = GetBPstation();
        switch (bpStation)
        {
            case "":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData, LoginUser);
                break;
            default:
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData, LoginUser);
                break;
        }

        return result;
    }

    public object GetEmpName(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cacheName = yz.GetString("cacheName", "");
        var val = yz.GetString("newcocode");
        var cocode = yz.GetString("cocode");
        return new d1EmpName
        {
            success = true,
            EmpName = _frmSrv.GetRemitEmpName(val,cocode),
        };
    }
    class d1EmpName
    {
        public bool success { get; set; }
        public string EmpName { get; set; }
    }
    /* 寫回 HRM 特休參數 */
    public object WriteHRMLeaveParam(HttpContext context)
    {
        var yz = new YZRequest(context);
        string empNo = yz.GetString("ApplyEmpNo", "");
        string action = yz.GetString("Action", "");
        string formId = yz.GetString("FormInstID", "");

        if (string.IsNullOrEmpty(empNo) || string.IsNullOrEmpty(formId))
            return new { success = false, message = "參數不足" };

        try
        {
            var result = _frmSrv.AddEmployeeTWALParameter(empNo, action, formId);

            //var result = _frmSrv.AddEmployeeTWALParameter("D0919", action, formId);//需刪除
            if (result.success)
            {
                return new { success = true };
            }
            else
            {
                // ❗失敗 → 寄通知信
                context.Items["errMsg"] = result.msg;
                SendRemindEmail(context);
                return new { success = false, message = result.msg };
            }
        }
        catch (Exception ex)
        {
            string errorMsg = "例外：" + ex.Message;
            context.Items["errMsg"] = errorMsg;
            SendRemindEmail(context);
            return new { success = false, message = errorMsg };
        }
    }


    private object GetSpecialLeaveInfo(HttpContext ctx)//pageload撈假別、時數
    {
        var yz = new YZRequest(ctx);
        string empNo = yz.GetString("pApplyEmpNo", "");
        if (string.IsNullOrEmpty(empNo))
            return new { success = false, message = "ApplyEmpNo 為空" };

        try
        {

            var info = _frmSrv.FetchSpecialLeaveInfo(empNo);
            if (info == null)
            {
                return new { success = false, message = "找不到特休資料" };
            }
            else
            {
                return new { success = true, data = info };
            }

        }
        catch (Exception ex)
        {
            return new { success = false, message = "錯誤：" + ex.Message };
        }
    }

    /* WriteJson() 與你既有的 Helper 相同 */

    private void WriteJson(HttpContext context, object data)
    {
        context.Response.ContentType = "application/json";
        var json = new JavaScriptSerializer().Serialize(data);
        context.Response.Write(json);
    }

    private object SendRemindEmail(HttpContext context)
    {
        var formData = GetFormData<Form204Data>();
        //var errorMsg = context.Request["errMsg"] ?? string.Empty; // WS 拋回的錯誤內容
        var errorMsg = context.Items["errMsg"] as string ?? string.Empty;


        var mailContent = GetEmailContent_204(formData, errorMsg);
        var receiver    = _frmSrv.GetReceiver(formData); // 已回傳以 ; 分隔的字串

        try
        {
            return new ResultData
            {
                success = _msgSrv.Send(new MessageModel
                {
                    // ————— 依規格調整 —————
                    CoCode    = formData.FRM204.CoCode,                                 // CoCode
                    Subject   = string.Format("【通知】特休結清確認書 ({0})寫回鼎新HRM員工特休參數設定失敗!", formData.FRM204.FormInstID),
                    Body      = mailContent.ToString(),                                 // Body
                    MsgFormat = BodyFormat.Html,                                        // Format 固定 Html
                    MsgStatus = RemindMessageStatus.Active,                             // Status 固定 Active
                    SUser     = formData.APP_EFORM_COMMON.ApplyEmpNo,                   // SUser = 申請人工號
                    Receiver  = receiver,                                               // Receiver（; 分隔）
                    ExecDate  = DateTime.Now,                                           // ExecDate
                    MsgType   = RemindType.EMail,                                       // Type 固定 EMail
                    Category  = "eform204_InsertHRMSpecialLeaveSettingError",          // Category
                    ExtKey    = formData.FRM204.FormInstID,                             // ExtKey
                    XUser     = YZAuthHelper.LoginUserAccount,                          // XUser = 當前簽核者
                    XDateTime = DateTime.Now                                            // XDateTime
                })
            };
        }
        catch (Exception ex)
        {
            _logSrv.Log(LogLevel.Information, ex,
                string.Format("發送特休結清確認書失敗：{0} {1}", formData.FRM204.FormInstID, formData.APP_EFORM_COMMON.ApplyEmpNo));
            return new ResultData { success = false };
        }
    }
    class ResultData
    {
        public bool success { get; set; }
        public string msg { get; set; }
    }
    private StringBuilder GetEmailContent_204(Form204Data formData, string errorMsg)
    {
        var sb = new StringBuilder();
        sb.Append("本郵件為電子表單系統自動通知，請勿回覆，謝謝<br/><br/>");
        sb.Append("通知您以下訊息：<br/>");
        sb.AppendFormat("特休結清確認書({0})的特休處理方式：{1}，寫回鼎新HRM員工特休參數設定失敗!<br/>",
                        formData.FRM204.FormInstID,
                        formData.FRM204.SpecialLeaveIsDeferral);
        sb.Append("執行失敗的錯誤訊息:<br/>");

        if (!string.IsNullOrEmpty(errorMsg))
        {
            // 將換行符號處理成 HTML <br/> 顯示格式
            var formattedMsg = System.Web.HttpUtility.HtmlEncode(errorMsg).Replace("\n", "<br/>").Replace("\r", "");
            sb.Append(formattedMsg);
        }
        else
        {
            sb.Append("(無明確錯誤訊息)");
        }

        return sb;
    }

    public object GetDetailVal(HttpContext context)
    {
        var yz = new YZRequest(context);
        var ym = yz.GetString("ym", "");
        var pCocode = yz.GetString("pCocode", "");

        var pSendEmpCode = "00568,10737";
        try
        {
            _frmSrv.SetHttpClientLogin("ap_admin", "ap_admin");
            var dt = _frmSrv.GetReportInformation(ym, pCocode,pSendEmpCode);
            // 關鍵：把 DataTable 存到 HttpContext 給匯出按鈕使用
            //HttpContext.Current.Items["tableExport"] = dt;


            if (dt.Rows.Count > 0)
            {
                var detailList = new List<d1MyReportDetail>();

                foreach (DataRow row in dt.Rows)
                {
                    detailList.Add(new d1MyReportDetail
                    {

                        deptabbv = row["deptabbv"].ToString(),
                        deptno = row["deptno"].ToString(),
                        empno = row["empno"].ToString(),
                        empnamec = row["empnamec"].ToString(),
                        less_cnts = row["less_cnts"].ToString(),
                        lacklist = row["lacklist"].ToString(),
                        report_type = row["report_type"].ToString(),
                        YearM = row["ym"].ToString(),
                    });
                }
                //HttpContext.Current.Items["tableExport"] = dt;

                return new d1MyReportDetailResult
                {
                    success = true,
                    data = detailList
                };
            }
            else
            {
                return new d1MyReportDetailResult
                {
                    success = false,
                    data = new List<d1MyReportDetail>() // 回傳空清單
                };
            }
        }
        catch (Exception ex)
        {
            return new
            {
                success = false,
                message = "錯誤：" + ex.Message
            };
        }
    }
    public class d1MyReportDetail
    {

        public string deptabbv { get; set; }
        public string deptno { get; set; }
        public string empno { get; set; }
        public string empnamec { get; set; }
        public string less_cnts { get; set; }
        public string lacklist { get; set; }
        public string report_type { get; set; }
        public string YearM { get; set; }

    }
    class d1MyReportDetailResult
    {
        public bool success { get; set; }
        public List<d1MyReportDetail> data { get; set; }
    }


    //範例
    public object GetLeader(HttpContext context)
    {
        var yz = new YZRequest(context);
        var Cocode = yz.GetString("CoCode");
        var Deptno = yz.GetString("DeptNo");
        var RespData = new RespData22();

        //GetReportInformation =>改成DATATABLE

        var dt = _frmSrv.GetDeptnoDataTable(Cocode,Deptno);
        return new RespData22
        {
            success = true,
            leader = dt.Rows[0]["LEADER"].ToString(),
            leadername = dt.Rows[0]["EMPNAMEC"].ToString()
        };
    }
    class RespData22{
        public bool success { get; set; }
        public string cocode { get; set; }
        public string coabbv { get; set; }
        public string deptno { get; set; }
        public string deptabbv { get; set; }
        public string duty { get; set; }
        public string dclass { get; set; }
        public string dclassname { get; set; }
        public string leader { get; set; }
        public string leadername { get; set; }
        public string jobtype { get; set; }
        public string jobtypename { get; set; }
    }




}