<%@ WebHandler Language="C#" Class="eForm008" %>

using System;
using System.Web;
using System.Text;
using System.IO;
using System.Web.UI;
using System.Web.SessionState;
using System.Collections.Generic;
using System.Linq;
using Topco.DAL.Services.DB;
using Topco.Utility.Services;

public class eForm008 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly FRM008Service _frmSrv;
    private readonly IMsgService _msgSrv;
    private readonly ILogService _logSrv;

    public eForm008()
    {
        _dbSrv = new DbService();
        _frmSrv = new FRM008Service(_dbSrv);
        _msgSrv = new MsgService();
        _logSrv = new LogService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form008Data>();
        var result = new FRM008DestinationUser();
        var bpStation = GetBPstation();
        var forminstid = formData.APP_EFORM_COMMON.FormInstID;
        var isdelayed = formData.FRM008.isdelayed;
        var ishrfinish = formData.FRM008.isHRFinish;
        var taskid = formData.APP_EFORM_COMMON.TaskID;

        switch (bpStation)
        {
            case "A":
            case "B":
            case "C1":
            case "C2":
            case "D":
            case "E":
            case "F":
            case "G1":
            case "G2":
            case "Finish":
                break;
            default:
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.DestinationUserF = _frmSrv.GetAllUsersInStationF(formData);
                break;
        }

        if (!string.IsNullOrEmpty(bpStation))
        {
            //由階層主管關卡歸檔
            var destinationUsers = formData.FRM008.DestinationUserF.Split(';');
            var lastUser = destinationUsers.Any() ? destinationUsers[destinationUsers.Length - 1] : string.Empty;
            if (bpStation == "F" && isdelayed == "N" && ishrfinish == "N" && _frmSrv.GetOwnerAccount(taskid, bpStation, LoginUser.UserID) == lastUser)
            {
                _frmSrv.UpdateAttendanceCard("PlanState_003", "OperatorResult_001", forminstid);
            }
            //由人事歸檔
            else if (bpStation == "G2")
            {
                _frmSrv.UpdateAttendanceCard("PlanState_003", "OperatorResult_001", forminstid);
            }
            else
            {
                _frmSrv.UpdateAttendanceCard("PlanState_002", "", forminstid);
            }
        }

        return result;
    }
    public object UpdateFormData(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form008Data>();
        var result = new FRM008DestinationUser();
        var bpStation = GetBPstation();
        var empno = formData.FRM008.empno;
        var regdates = formData.FRM008.regdates;
        var regdatee = formData.FRM008.regdatee;
        var forminstid = formData.APP_EFORM_COMMON.FormInstID;
        var cocode = formData.APP_EFORM_COMMON.Cocode;
        var regreason = formData.FRM008.regreason;

        //開始關卡
        if (bpStation == "")
        {
            //寫回補登日期及類別
            var dtRegdates = Convert.ToDateTime(regdates);
            var dtRegdatee = Convert.ToDateTime(regdatee);
            do
            {
                //未勾選[跨天班或休息日加班], 則依補登起訖區間, 判斷每日是否為工作日
                if (formData.FRM008.iscrossday == "N")
                {
                    if (_frmSrv.CheckIsHoliday(formData.FRM008.empno, dtRegdatee.ToString("yyyy/MM/dd")))
                    {
                        dtRegdates = dtRegdates.AddDays(1);
                        continue;
                    }
                }
                if (!string.IsNullOrEmpty(formData.FRM008.worktimes))
                {
                    _frmSrv.AddAttendanceCard(empno, dtRegdates.ToString("yyyy/MM/dd"), formData.FRM008.worktimes, cocode, "1", forminstid, regreason);
                }
                if (!string.IsNullOrEmpty(formData.FRM008.worktimee))
                {
                    _frmSrv.AddAttendanceCard(empno, dtRegdates.ToString("yyyy/MM/dd"), formData.FRM008.worktimee, cocode, "2", forminstid, regreason);
                }
                if (!string.IsNullOrEmpty(formData.FRM008.resttimes))
                {
                    _frmSrv.AddAttendanceCard(empno, dtRegdates.ToString("yyyy/MM/dd"), formData.FRM008.resttimes, cocode, "3", forminstid, regreason);
                }
                if (!string.IsNullOrEmpty(formData.FRM008.resttimee))
                {
                    _frmSrv.AddAttendanceCard(empno, dtRegdates.ToString("yyyy/MM/dd"), formData.FRM008.resttimee, cocode, "4", forminstid, regreason);
                }

                dtRegdates = dtRegdates.AddDays(1);

            } while (dtRegdates <= dtRegdatee);
        }

        return result;
    }
    public object RecedeApplyHandle(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form008Data>();
        var bpStation = GetBPstation();

        var forminstid = formData.FRM008.FormInstID;
        _frmSrv.UpdateAttendanceCard("PlanState_003", "OperatorResult_002", forminstid);

        return true;
    }
    public object ValidateFormData(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form008Data>();
        var result = new FRM008Vaildation
        {
            DuplicateFormIDs = "N",
            IsDelayed = "N",
            IncludeHoliday = "N",
            IsSales = "N"
        };
        var cocode = formData.APP_EFORM_COMMON.Cocode;
        var coabbv = formData.APP_EFORM_COMMON.CoAbbv;
        var empno = formData.FRM008.empno;
        var regdates = formData.FRM008.regdates;
        var regdatee = formData.FRM008.regdatee;
        var regreason = formData.FRM008.regreason;

        //檢查補登日期是否重覆
        result.DuplicateFormIDs = "";
        var formids = new List<string>();
        if (!string.IsNullOrEmpty(formData.FRM008.worktimes))
        {
            formids.AddRange(_frmSrv.GetDuplicateForms(formData.FRM008.empno, string.Format("{0} {1}:00", regdates, formData.FRM008.worktimes), string.Format("{0} {1}:00", regdatee, formData.FRM008.worktimes), "1"));
        }
        if (!string.IsNullOrEmpty(formData.FRM008.worktimee))
        {
            formids.AddRange(_frmSrv.GetDuplicateForms(formData.FRM008.empno, string.Format("{0} {1}:00", regdates, formData.FRM008.worktimee), string.Format("{0} {1}:00", regdatee, formData.FRM008.worktimee), "2"));
        }
        if (!string.IsNullOrEmpty(formData.FRM008.resttimes))
        {
            formids.AddRange(_frmSrv.GetDuplicateForms(formData.FRM008.empno, string.Format("{0} {1}:00", regdates, formData.FRM008.resttimes), string.Format("{0} {1}:00", regdatee, formData.FRM008.resttimes), "3"));
        }
        if (!string.IsNullOrEmpty(formData.FRM008.resttimee))
        {
            formids.AddRange(_frmSrv.GetDuplicateForms(formData.FRM008.empno, string.Format("{0} {1}:00", regdates, formData.FRM008.resttimee), string.Format("{0} {1}:00", regdatee, formData.FRM008.resttimee), "4"));
        }

        if (formids.Count() > 0)
        {
            result.DuplicateFormIDs = string.Join(", ", formids.Distinct());
        }

        //若補登多天, 且包含假日, 且勾選休息開始或休息結束
        if (formData.FRM008.regdates != formData.FRM008.regdatee && (!string.IsNullOrEmpty(formData.FRM008.resttimes) || !string.IsNullOrEmpty(formData.FRM008.resttimee)))
        {
            result.IncludeHoliday = _frmSrv.CheckRegdateIncludeHoliday(formData.FRM008.empno, formData.FRM008.regdates, formData.FRM008.regdatee) ? "Y" : "N";
        }

        //判斷考勤資料是否能送審
        result.MonthClosed = _frmSrv.CheckATMonthClosed(formData.FRM008.empno, formData.FRM008.regdates, formData.FRM008.regdatee);

        result.RegCountCheck_Month = "Y";
        result.RegCountCheck_Year = "Y";
        if (regreason.IndexOf("1002") > -1)
        {

            if (!string.IsNullOrEmpty(formData.FRM008.regdates))
            {
                //補登原因為忘刷卡每月次數檢核
                var splitRegdates = formData.FRM008.regdates.Split('/');
                var regCount = Convert.ToDecimal(_frmSrv.GetMonthRegCount(formData.FRM008.regreason, formData.FRM008.empno, splitRegdates[0], splitRegdates[1]));
                //每個勾選項分開計算次數(本表單)
                if (!string.IsNullOrEmpty(formData.FRM008.worktimes))
                {
                    regCount++;
                }
                if (!string.IsNullOrEmpty(formData.FRM008.worktimee))
                {
                    regCount++;
                }
                if (!string.IsNullOrEmpty(formData.FRM008.resttimes))
                {
                    regCount++;
                }
                if (!string.IsNullOrEmpty(formData.FRM008.resttimee))
                {
                    regCount++;
                }

                if (cocode.StartsWith("T"))
                {
                    if (regCount >= 2)
                    {
                        result.RegCountCheck_Month = "T";
                    }
                }
                else if (cocode.StartsWith("Z"))
                {
                    if (regCount >= 2)
                    {
                        result.RegCountCheck_Month = "Z";
                    }
                }
                if (!new List<string> { "Z", "T" }.Contains(cocode.Substring(0, 1)))
                {
                    if (!_frmSrv.IsScheduler(formData.FRM008.empno) && regCount > 2)
                    {
                        result.RegCountCheck_Month = "N";
                    }
                }

                //補登原因為忘刷卡每年次數檢核
                if (!_frmSrv.IsScheduler(formData.FRM008.empno))
                {
                    var regcount_year = (decimal)0;
                    for (int i = 1; i <= 12; i++)
                    {
                        regcount_year += Convert.ToDecimal(_frmSrv.GetMonthRegCount(formData.FRM008.regreason, formData.FRM008.empno, splitRegdates[0], i.ToString()));
                    }
                    //每個勾選項分開計算次數(本表單)
                    if (!string.IsNullOrEmpty(formData.FRM008.worktimes))
                    {
                        regcount_year++;
                    }
                    if (!string.IsNullOrEmpty(formData.FRM008.worktimee))
                    {
                        regcount_year++;
                    }
                    if (!string.IsNullOrEmpty(formData.FRM008.resttimes))
                    {
                        regcount_year++;
                    }
                    if (!string.IsNullOrEmpty(formData.FRM008.resttimee))
                    {
                        regcount_year++;
                    }
                    if (regcount_year > 10)
                    {
                        result.RegCountCheck_Year = "N";
                    }
                }
            }
        }

        //檢核[員工]所屬公司別
        var formCorp = string.Empty;
        if (_frmSrv.IsMatcheCorp(cocode, empno, out formCorp))
        {
            result.MathchedCorp = "Y";
        }
        else
        {
            result.MathchedCorp = "N";
        }

        result.apply_corp = coabbv;
        result.form_corp = formCorp;

        return result;
    }
    public object CheckIsDelayed(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var openday = yzReq.GetString("openday");
        var empno = yzReq.GetString("empno");
        var regdate = yzReq.GetString("regdate");
        var result = new FRM008Vaildation();

        result.IsDelayed = _frmSrv.CheckIsDelayed(empno, openday, regdate);

        return result;
    }
    public object CheckIsSales(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var empno = yzReq.GetString("empno");
        var regdates = yzReq.GetString("regdates");
        var regdatee = yzReq.GetString("regdatee");
        var result = new FRM008Vaildation();

        result.IsSales = _frmSrv.CheckIsSales(empno, regdates, regdatee);

        return result;
    }
    public void SetAttesterListCache(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var cacheName = yzReq.GetString("cacheName", "");
        var cocode = yzReq.GetString("cocode");
        var includehigh = yzReq.GetString("includehigh");

        //TODO 依照傳遞過來的參數抓出對應的資料
        var dt = _frmSrv.GetAttesterList(cocode, includehigh == "Y" ? " and adm_rank>'adm_rank_004' " : " 1 = 1");

        HttpContext.Current.Session[cacheName] = dt;
    }
    public object GetProjectInfo(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var projectno = yzReq.GetString("projectno");
        var sm = string.Empty;
        var smname = string.Empty;
        var pm = string.Empty;
        var pmname = string.Empty;

        var dtSM = _frmSrv.GetEFProjectsInfo(projectno, "20");
        if (dtSM.Rows.Count > 0)
        {
            sm = dtSM.Rows[0]["empno"].ToString();
            smname = dtSM.Rows[0]["empnamec"].ToString();
        }
        var dtPM = _frmSrv.GetEFProjectsInfo(projectno, "30");
        if (dtPM.Rows.Count > 0)
        {
            pm = dtPM.Rows[0]["empno"].ToString();
            pmname = dtPM.Rows[0]["empnamec"].ToString();
        }

        return new { sm = sm, smname = smname, pm = pm, pmname = pmname };
    }
}