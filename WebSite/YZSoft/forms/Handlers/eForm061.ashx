<%@ WebHandler Language="C#" Class="eForm061" %>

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

public class eForm061 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly IEncryptService _encryptSrv;
    private readonly IConfigService _configSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private readonly ILogService _logSrv;
    private readonly FRM061Service _frmSrv;
    private readonly IMsgService _msgSrv;
    private readonly ProcessService _processSrv;

    public eForm061()
    {
        _dbSrv = new DbService();
        _encryptSrv = new EncryptService();
        _configSrv = new ConfigService();
        _bpmClientSrv = new BPMClientService();
        _logSrv = new LogService();
        _frmSrv = new FRM061Service(_dbSrv);
        _msgSrv = new MsgService();
        _processSrv = new ProcessService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form061Data>();
        var result = new FRM061DestinationUser();
        var bpStation = GetBPstation();
        result.BpStation = bpStation;

        if (bpStation == "FINISH")
        {
            var pass = formData.FRM061.HR_Result == "1" ? "Y" : "N";
            var passResult = "";
            switch (formData.FRM061.HR_Result)
            {
                case "1":
                    passResult = "正式任用";
                    break;
                case "2":
                    passResult = "不予任用";
                    break;
                case "3":
                    passResult = "延長試用";
                    break;
                case "4":
                    passResult = "不予任用(員工不同意延長試用期)";
                    break;
                default:
                    break;
            }

            var cert_date = formData.FRM061.HR_ExtendDate.Length > 0 ? formData.FRM061.HR_ExtendDate : formData.FRM061.ExtendDate;
            var cocode = formData.FRM061.NewCocode;
            var deptname = formData.FRM061.NewDeptName;
            var empno = formData.FRM061.NewEmpNo;
            var empname = formData.FRM061.NewEmpName;
            //歸檔更新dcd003
            try
            {
                _frmSrv.UpdateDCD003(pass, cert_date, cocode, empno);
                _logSrv.Log(LogLevel.Information, string.Format("FRM061 Update dcd003 success. formId= {0}, cocode= {1}, empno= {2}, pass= {3}, cert_date= {4}",
                    formData.APP_EFORM_COMMON.FormInstID, cocode, empno, pass, cert_date));
            }
            catch (Exception ex)
            {
                _logSrv.Log(LogLevel.Warning, string.Format("FRM061 Update dcd003 failed.d, formId= {0}, cocode= {1}, empno= {2}, pass= {3}, ex= {4}",
                    formData.APP_EFORM_COMMON.FormInstID, cocode, empno, pass, ex));
            }
            //若為已上HRM公司, 也要更新HRM
            var hrmCocodes = _frmSrv.GetCocodeUseHRM();
            if (hrmCocodes.Contains(cocode))
            {
                try
                {
                    if (formData.FRM061.HR_Result == "1" || formData.FRM061.HR_Result == "2" || formData.FRM061.HR_Result == "4")
                    {
                        _frmSrv.UpdateHRM_Pass(pass, empno);
                    _logSrv.Log(LogLevel.Information, string.Format("FRM061 Update HRM(Pass) success. formId= {0}, cocode= {1}, empno= {2}, pass= {3}",
                        formData.APP_EFORM_COMMON.FormInstID, cocode, empno, pass, cert_date));
                    }
                    if (formData.FRM061.HR_Result == "3")
                    {
                        _frmSrv.UpdateHRM_Extend(pass, cert_date, empno);
                    _logSrv.Log(LogLevel.Information, string.Format("FRM061 Update HRM(Extend) success. formId= {0}, cocode= {1}, empno= {2}, pass= {3}, cert_date= {4}",
                        formData.APP_EFORM_COMMON.FormInstID, cocode, empno, pass, cert_date));
                    }
                }
                catch (Exception ex)
                {
                    _logSrv.Log(LogLevel.Warning, string.Format("FRM061 Update HRM failed.d, formId= {0}, cocode= {1}, empno= {2}, pass= {3}, ex= {4}",
                        formData.APP_EFORM_COMMON.FormInstID, cocode, empno, pass, ex));
                }
            }

            //發送mail通知MBO負責人事(上海跟蘇州不用)
            if (cocode != "Z" && cocode != "T")
            {
                _msgSrv.Send(new MessageModel
                {
                    CoCode = formData.APP_EFORM_COMMON.Cocode,
                    ExtKey = formData.APP_EFORM_COMMON.FormInstID,
                    MsgFormat = BodyFormat.Html,
                    XUser = YZAuthHelper.LoginUserAccount,
                    XDateTime = DateTime.Now,
                    SUser = YZAuthHelper.LoginUserAccount,
                    MsgStatus = RemindMessageStatus.Active,
                    MsgType = RemindType.EMail,
                    Category = "eForm061Reminder",
                    ExecDate = DateTime.Now,
                    Receiver = _processSrv.GetBPRoleUser(cocode, "HR_Assist_MBO"),
                    Subject = string.Format("【通知】{0} {1}({2})新人試用考核結果", deptname, empname, empno),
                    Body = string.Format("{0} {1}({2})新人試用考核結果為 {3}", deptname, empname, empno, passResult)
                });
                _logSrv.Log(LogLevel.Information, string.Format("FRM061 send mail to MBO undertaker: {0}, formId= {1}, cocode= {2}, empno= {3}",
                    _processSrv.GetBPRoleUser(cocode, "HR_Assist_MBO"), formData.APP_EFORM_COMMON.FormInstID, cocode, empno));
            }
        }

        switch (bpStation)
        {
            case "B":
            case "D":
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
                break;
            default:
            case "A":
                result.DestinationUserB = formData.APP_EFORM_COMMON.ApplyEmpNo;
                break;
        }

        return result;
    }
}
