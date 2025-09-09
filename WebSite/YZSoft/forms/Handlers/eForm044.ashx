<%@ WebHandler Language="C#" Class="eForm044" %>

using System;
using System.Web;
using Topco.DAL.Services.DB;
using System.Collections.Generic;
using Newtonsoft.Json;
using Topco.DAL.Services.Encrypt;
using System.Linq;
using System.Text;
using Topco.DAL;

using System.IO;
using System.Web.UI;
using System.Web.SessionState;

using Topco.Utility.Services;
using System.Data; // 必須包含，否則 DataRow 和 DataTable 無法使用
//using System.Data.DataSetExtensions; // 必須包含，否則 AsEnumerable 無法使用（如果有用 LINQ 查詢）
//using System.Linq; // 如果有用 LINQ 方法，需包含此命名空間


public class eForm044 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly IEncryptService _encryptSrv;
    private readonly IConfigService _configSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private readonly ILogService _logSrv;
    private readonly FRM044Service _frmSrv;
    private readonly IMsgService _msgSrv;

    public eForm044()
    {
        _dbSrv = new DbService();
        _encryptSrv = new EncryptService();
        _configSrv = new ConfigService();
        _bpmClientSrv = new BPMClientService();
        _logSrv = new LogService();
        _frmSrv = new FRM044Service(_dbSrv);
        _msgSrv = new MsgService();
    }
    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form044Data>();
        var result = new FRM044DestinationUser();
        //var StationD = !string.IsNullOrEmpty( _frmSrv.GetAllUsersInStationD(formData, LoginUser)) ?  _frmSrv.GetAllUsersInStationD(formData, LoginUser) : ""; //階層主管關卡簽核人
        //var UserD = StationD.Split(';').ToList();
        //var LastUserD = _frmSrv.GetIsReportTo(formData, LoginUser) == "1" ? UserD[UserD.Count - 1] : null; //取得階層主管關卡最後一位簽核人

        switch (GetBPstation())
        {

            default:
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);

                break;
        }

        return result;
    }

    //public object DoTransaction(HttpContext context)
    //{
    //    var yzReq = new YZRequest(context);
    //    var formData = yzReq.GetFromPostData<Form044Data>();
    //    var result = new FRM044DestinationUser();
    //    var bpStation = GetBPstation();
    //    result.BpStation = bpStation;

    //    return new RespData
    //    {
    //        success = true,
    //        DestinationUserA = _frmSrv.GetAllUsersInStationA(formData),
    //        //cosignusers = _frmSrv.GetAllUsersInStationB(formData),
    //    };
    //}
    //class RespData
    //{
    //    public bool success { get; set; }
    //    public string DestinationUserA { get; set; }
    //    //public string cosignusers { get; set; }

    //}

    //public object GetEmpData(HttpContext context)
    //{
    //    var yz = new YZRequest(context);
    //    var Cocode = yz.GetString("CoCode");
    //    var Empno = yz.GetString("EmpNo");
    //    var RespData = new RespData();

    //    var UserInfo_dt = _frmSrv.BindEmployee(Cocode,Empno);
    //    return new RespData
    //    {
    //        success = true,
    //        cocode = UserInfo_dt.Rows[0]["COCODE"].ToString(),
    //        coabbv = _frmSrv.GetCocodeDataTable(UserInfo_dt.Rows[0]["COCODE"].ToString()).Rows[0]["COABBV"].ToString(),
    //        //deptno = UserInfo_dt.Rows[0]["DEPTNO"].ToString(),
    //        //deptabbv = UserInfo_dt.Rows[0]["DEPTABBV"].ToString(),
    //        //duty = UserInfo_dt.Rows[0]["DutyScript"].ToString(),
    //        //dclass=UserInfo_dt.Rows[0]["DCLASS"].ToString(),
    //        ////dclassname = PageLangs.Get("eform049_DCLASS" + UserInfo_dt.Rows[0]["DCLASS"].ToString(), _frmSrv.GetDClassNamec(Convert.ToInt32(UserInfo_dt.Rows[0]["DCLASS"].ToString())) + "職等"),
    //        //leader = UserInfo_dt.Rows[0]["LEADER"].ToString(),
    //        //leadername = !string.IsNullOrEmpty(UserInfo_dt.Rows[0]["LEADER"].ToString()) ? _frmSrv.GetEmpName(UserInfo_dt.Rows[0]["COCODE"].ToString(), UserInfo_dt.Rows[0]["LEADER"].ToString()) : "",
    //        //jobtype = UserInfo_dt.Rows[0]["Job_Type"].ToString(),
    //        //jobtypename = PageLangs.Get("eform049_JOBTYPE" + UserInfo_dt.Rows[0]["Job_Type"].ToString(), _frmSrv.GetJobTypeNamec(Convert.ToInt32(UserInfo_dt.Rows[0]["Job_Type"].ToString())))
    //    };
    //}

    //取得公司別
    public object GetCOABBV(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var cocode = yzReq.GetString("COCODE");

        // 使用 service 方法取得 DataTable
        var dataTable = _frmSrv.GetCocodeDataTable(cocode);

        // 確認 DataTable 中是否有資料並取出 COABBV 欄位的值
        string coabbv = string.Empty;
        if (dataTable.Rows.Count > 0)
        {
            coabbv = dataTable.Rows[0]["COABBV"].ToString();
        }

        return new BookingInfo
        {
            success = true,
            COABBV = coabbv
        };
    }

    class BookingInfo
    {
        public bool success { get; set; }
        public string COABBV { get; set; }
    }
    //取得復職職務類別
    public object GetBackDutyType(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var cocode = yzReq.GetString("COCODE");
        var dutyno = yzReq.GetString("DUTYNO");

        // 使用 service 方法取得 DataTable
        var dataTable = _frmSrv.GetBackBackDutyTypeDT(cocode, dutyno); //duty_type

        if (dataTable.Rows.Count > 0)
        {
            var result = new List<object>();

            foreach (DataRow row in dataTable.Rows)
            {
                result.Add(new
                {
                    DUTY_TYPE = row["DUTY_TYPE"].ToString(),

                });
            }

            return new
            {
                success = true,
                data = result
            };
        }
        else
        {
            return new
            {
                success = false,
                message = "沒有資料"
            };
        }

    }

    //取得復職職稱
    public object GetBackDutyNo(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var cocode = yzReq.GetString("COCODE");
        var duty_type = yzReq.GetString("duty_type");

        // 使用 service 方法取得 DataTable
        var dataTable = _frmSrv.GetBackDutyNoDataTable(cocode, duty_type); //duty_type

        if (dataTable.Rows.Count > 0)
        {
            var result = new List<object>();

            foreach (DataRow row in dataTable.Rows)
            {
                result.Add(new
                {
                    DUTYNO = row["DUTYNO"].ToString(),
                    DUTYNAME = row["DUTYNAME"].ToString(),
                    NEWTYPE = row["NEWTYPE"].ToString()
                });
            }

            return new
            {
                success = true,
                data = result
            };
        }
        else
        {
            return new
            {
                success = false,
                message = "沒有資料"
            };
        }

    }

    //取得復職職等
    public object GetBackDClass(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var cocode = yzReq.GetString("COCODE");
        var dutyno = yzReq.GetString("DUTYNO");
        // 使用 service 方法取得 DataTable
        var dataTable = _frmSrv.GetBackDClassDataTable(cocode,dutyno);

        // 確認 DataTable 中是否有資料並取出 COABBV 欄位的值
        string RANK = string.Empty;
        if (dataTable.Rows.Count > 0)
        {
            RANK = dataTable.Rows[0]["RANK"].ToString();
        }

        return new BackDClassInfo
        {
            success = true,
            RANK = RANK
        };
    }

    class BackDClassInfo
    {
        public bool success { get; set; }
        public string RANK { get; set; }
    }

    public object GetEligibleEmpNo(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cocode = yz.GetString("cocode");
        var empno = yz.GetString("empno");
        string existenceResult = _frmSrv.GetIsEligibleEmpNo(empno, cocode);

        return new
        {
            success = true,
            result = existenceResult, // "Y" 或 "N"
        };
    }

    //public object GetBackDutyNo(HttpContext context)
    //{
    //    var yzReq = new YZRequest(context);
    //    var cocode = yzReq.GetString("COCODE");
    //    var isactive = yzReq.GetString("isactive");
    //    // 使用 service 方法取得 DataTable
    //    var dataTable = _frmSrv.GetBackDutyNoDataTable(cocode,isactive);

    //    // 確認 DataTable 中是否有資料並取出 dutyno 欄位的值
    //    string dutyno = string.Empty;
    //        string dutyname = string.Empty;
    //    if (dataTable.Rows.Count > 0)
    //    {
    //        dutyno = dataTable.Rows[0]["DUTYNO"].ToString();
    //            dutyname = dataTable.Rows[0]["DUTYNAME"].ToString();
    //    }

    //    return new dutynoInfo
    //    {
    //        success = true,
    //        DUTYNO = dutyno,
    //        DUTYNAME = dutyname
    //    };
    //}

    //class dutynoInfo
    //{
    //    public bool success { get; set; }
    //    public string DUTYNO { get; set; }
    //        public string DUTYNAME { get; set; }
    //}



    //private object SendRemindEmail(HttpContext context)
    //{
    //    var formData = GetFormData<Form044Data>();
    //    //var mailContent = GetEmailContent_044(formData);
    //    var mailContent = GetReminderBody(formData);
    //    var receiver = _frmSrv.GetReminderReceiver(formData);
    //    //var receiver1 = _frmSrv.GetReceiver(formData);
    //    //var receiver = "03273";



    //    try
    //    {
    //        return new ResultData
    //        {
    //            success = _msgSrv.Send(new MessageModel
    //            {
    //                CoCode = formData.APP_EFORM_COMMON.Cocode,
    //                ExtKey = formData.APP_EFORM_COMMON.FormInstID,
    //                MsgFormat = BodyFormat.Html,
    //                XUser = YZAuthHelper.LoginUserAccount,
    //                XDateTime = DateTime.Now,
    //                SUser = YZAuthHelper.LoginUserAccount,
    //                MsgStatus = RemindMessageStatus.Active,
    //                MsgType = RemindType.EMail,
    //                Category = "eForm044Reminder",
    //                ExecDate = DateTime.Now,
    //                Receiver = string.Join(";", receiver),
    //                Subject = string.Format("【通知】({0}){1}留職停薪人員即將復職 復職部門：{2} 復職日期：{3}", formData.FRM044.BackEmpno,formData.FRM044.BackEmpName, formData.FRM044.BackDeptName, formData.FRM044.BackDate),
    //                Body = mailContent.ToString()
    //            })
    //        };
    //    }
    //    catch (Exception ex)
    //    {
    //        _logSrv.Log(LogLevel.Information, ex, string.Format("發起留職停薪復職通知失敗：{0} {1}",
    //           formData.APP_EFORM_COMMON.FormInstID, formData.APP_EFORM_COMMON.ApplyEmpNo));

    //        return new Result { success = false };
    //    }
    //}

    private object SendRemindEmail(HttpContext context)
    {
        var formData = GetFormData<Form044Data>();
        var mailContent = GetReminderBody(formData);
            var receiver = _frmSrv.GetReminderReceiver(formData);
        //var receiver = "04000;04042;02892;01359;03372;00904;05214;01114;02202;05031;01380;01446;03911;03906;02308;02975";
        var now = DateTime.Now;

        try
        {
            var loginUser = YZAuthHelper.LoginUserAccount;
            _logSrv.Log(LogLevel.Information, null,
                string.Format("[SendRemindEmail] LoginUserAccount={0}", loginUser));

            var receivers = receiver.Split(';');
            var failedList = new List<string>();
            var successList = new List<string>();

            foreach (var r in receivers)
            {
                var result = _msgSrv.Send(new MessageModel
                {
                    CoCode = formData.APP_EFORM_COMMON.Cocode,
                    ExtKey = formData.APP_EFORM_COMMON.FormInstID,
                    MsgFormat = BodyFormat.Html,
                    XUser = loginUser,
                    XDateTime = now,
                    SUser = loginUser,
                    MsgStatus = RemindMessageStatus.Active,
                    MsgType = RemindType.EMail,
                    Category = "eForm044Reminder",
                    ExecDate = now,
                    Receiver = r,   // 單一工號測試
                    Subject = string.Format("【通知】({0}){1}留職停薪人員即將復職 復職部門：{2} 復職日期：{3}",
                        formData.FRM044.BackEmpno,
                        formData.FRM044.BackEmpName,
                        formData.FRM044.BackDeptName,
                        formData.FRM044.BackDate),
                    Body = mailContent.ToString()
                    //Body = mailContent ?? string.Empty
                });

                if (result)
                    successList.Add(r);
                else
                    failedList.Add(r);

                _logSrv.Log(LogLevel.Information, null,
                    string.Format("[SendRemindEmail] Receiver={0}, Result={1}", r, result));
            }

            // 總結
            _logSrv.Log(LogLevel.Information, null,
                string.Format("[SendRemindEmail] Done. Success={0}, Failed={1}",
                    string.Join(";", successList),
                    string.Join(";", failedList)));

            return new ResultData { success = failedList.Count == 0 };
        }
        catch (Exception ex)
        {
            _logSrv.Log(LogLevel.Error, ex,
                string.Format("[SendRemindEmail] 發起留職停薪復職通知失敗：FormInstID={0}, ApplyEmpNo={1}, ExceptionMessage={2}, StackTrace={3}",
                    formData.APP_EFORM_COMMON.FormInstID,
                    formData.APP_EFORM_COMMON.ApplyEmpNo,
                    ex.Message,
                    ex.StackTrace));

            return new Result { success = false };
        }
    }

    /// <summary>
    /// 取得通知郵件內文
    /// </summary>
    /// <returns>通知郵件內文</returns>
    private StringBuilder GetReminderBody(Form044Data formData)
    {
        //string body = string.Empty;
        StringBuilder sbBody = new StringBuilder();

        sbBody.Append("本郵件為電子表單系統自動通知，請勿回覆，謝謝<br /><br />")
                       .Append("長官您好<br /><br />")
                       .Append("通知您以下訊息：<br /><br />")
                       .Append("留職停薪人員即將復職，請協助相關作業權限設定事宜及準備電腦，謝謝！<br /><br />")
                       .Append(string.Format("復職日期：{0}<br />",formData.FRM044.BackDate))
                       .Append(string.Format("復職公司別：({0}) {1}<br />" , formData.FRM044.CocodeName ,formData.FRM044.EmpCocode))
                       .Append(string.Format("姓名：({0}) {1}<br />", formData.FRM044.BackEmpno, formData.FRM044.BackEmpName))
                       .Append(string.Format("職位：{0}<br />", formData.FRM044.BackDutyName))
                       .Append(string.Format("復職部門：({0}) {1}<br />" , formData.FRM044.BackDeptno, formData.FRM044.BackDeptName))
                       .Append(string.Format("是否準備電腦：{0}<br /><br />",formData.FRM044.PrepareComputer.Equals("0") ? "否" : "是"))
                       .Append("Best Regards<br />")
                       .Append("Information Management Div<br />")
                       .Append("TOPCO SCIENTIFIC Co., LTD");

        //body = sbBody.ToString();

        return sbBody;
    }


    private StringBuilder GetEmailContent_044(Form044Data formData)
    {
        StringBuilder _sb = new StringBuilder();

        _sb.Append("您好，<br/> 以下是留職停薪人員資訊內容：");
        _sb.Append("<table width=\"500\" height=\"150\" border=\"1\" bordercolor=\"#666666\" cellpadding=\"0\" cellspacing=\"0\" style=\"font-size:12px\">");
        _sb.Append("<tr width=\"115\">");
        //申請人員
        _sb.Append("<td width=\"120\" bgcolor=\"#F1F1F1\">申請人員</td>");
        _sb.Append("<td width=\"125\">" + formData.APP_EFORM_COMMON.ApplyEmpName + "</td>");
        //申請單號
        _sb.Append("<td width=\"120\" bgcolor=\"#F1F1F1\">申請單號</td>");
        _sb.Append("<td width=\"125\">" + formData.APP_EFORM_COMMON.FormInstID + "</td>");
        _sb.Append("</tr>");

        _sb.Append("<tr>");
        //申請單位
        _sb.Append("<td bgcolor=\"#F1F1F1\">申請單位</td>");
        _sb.Append("<td>" + formData.APP_EFORM_COMMON.ApplyDeptName + "</td>");
        //申請日期
        _sb.Append("<td bgcolor=\"#F1F1F1\">申請日期</td>");
        _sb.Append("<td>" + formData.APP_EFORM_COMMON.ApplyDate.FormatString() + "</td>");
        _sb.Append("</tr>");

        //_sb.Append("<tr>");
        ////異動人員
        //_sb.Append("<td bgcolor=\"#F1F1F1\">異動人員</td>");
        //_sb.Append("<td colspan=\"3\">" + formData.FRM044.ChangeEmpName + "</td>");
        //_sb.Append("</tr>");

        //_sb.Append("<tr>");
        ////異動說明(原因)
        //_sb.Append("<td bgcolor=\"#F1F1F1\">異動說明(原因)</td>");
        //_sb.Append("<td colspan=\"3\">" + formData.FRM044.ChangeReason + "</td>");
        //_sb.Append("</tr>");

        //_sb.Append("<tr>");
        ////異動生效日
        //_sb.Append("<td bgcolor=\"#F1F1F1\">異動生效日</td>");
        //_sb.Append("<td colspan=\"3\">" + formData.FRM044.EffectDate.FormatString() + "</td>");
        //_sb.Append("</tr>");


        //_sb.Append("</table>");

        //_sb.Append("<br />");

        //_sb.Append("<table width=\"500\" height=\"210\" border=\"1\" bordercolor=\"#666666\" cellpadding=\"0\" cellspacing=\"0\" style=\"font-size:12px\">");
        ////異動資訊Title
        //_sb.Append("<tr>");
        //_sb.Append("<td width=\"120\" bgcolor=\"#F1F1F1\">&nbsp;</td>");
        //_sb.AppendFormat("<td width=\"190\" bgcolor=\"#F1F1F1\" style=\"text-align: center;\">異動前</td>");
        //_sb.AppendFormat("<td width=\"190\" bgcolor=\"#F1F1F1\" style=\"text-align: center;\">異動後</td>");
        //_sb.Append("</tr>");



        ////上層主管
        //_sb.Append("<tr>");
        //_sb.AppendFormat("<td width=\"120\" bgcolor=\"#F1F1F1\">上層主管</td>");
        //_sb.AppendFormat("<td width=\"190\" >{0}</td>", formData.FRM049.OutLeaderEmpName);
        //_sb.AppendFormat("<td width=\"190\" >{0}</td>", formData.FRM049.NewLeaderEmpName);
        //_sb.Append("</tr>");

        ////職稱
        //_sb.Append("<tr>");
        //_sb.AppendFormat("<td width=\"120\" bgcolor=\"#F1F1F1\">職稱</td>");
        //_sb.AppendFormat("<td width=\"190\" >{0}</td>", formData.FRM049.OutDutyScript);
        //_sb.AppendFormat("<td width=\"190\" >{0}</td>", formData.FRM049.NewDutyScript);
        //_sb.Append("</tr>");




        //_sb.Append("<tr>");
        ////注意事項
        //_sb.Append("<td height=\"39\" bgcolor=\"#F1F1F1\">注意事項</td>");
        //_sb.Append("<td colspan=\"3\">");

        ////是否薪資異動(
        //_sb.Append("是否薪資異動(");
        //_sb.Append(formData.FRM044.IsPayrollChanged == true ? "是" : "否");
        //_sb.Append(")<br/>");
        ////是否屬海外長期派駐(
        //_sb.Append("是否屬海外長期派駐(");
        //_sb.Append(formData.FRM044.IsLongTermOversea == true ? "是" : "否");
        //_sb.Append(")<br/>");
        //_sb.Append("</td>");
        //_sb.Append("</tr>");

        _sb.Append("</table>");

        return _sb;
    }


}

class ResultData
{
    public bool success { get; set; }
    public string msg { get; set; }
}