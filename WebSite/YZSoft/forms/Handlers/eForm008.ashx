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
    private readonly HRMWebService _hrmSrv;
    private readonly IMsgService _msgSrv;
    private readonly ILogService _logSrv;

    public eForm008()
    {
        _dbSrv = new DbService();
        _frmSrv = new FRM008Service(_dbSrv);
        _hrmSrv = new HRMWebService();
        _msgSrv = new MsgService();
        _logSrv = new LogService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form008Data>();
        var result = new FRM008DestinationUser();
        var bpStation = GetBPstation();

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
                result.DestinationUserF = _frmSrv.GetAllUsersInStationF(formData);
                break;
        }

        return result;
    }
    public object ValidateFormData(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form008Data>();
        var result = new FRM008Vaildation();

        //檢查補登日期是否重覆
        string regdates = formData.FRM008.regdates + " 00:00:00";
        string regdatee = formData.FRM008.regdatee + " 00:00:00";
        result.DuplicateRegdate = _frmSrv.CheckDuplicateRegdate(formData.APP_EFORM_COMMON.Cocode, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.FRM008.empno, regdates, regdatee) ? "Y" : "N";

        return result;
    }
    public object CheckIsDelayed(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var openday = yzReq.GetString("openday");
        var empno = yzReq.GetString("empno");
        var regdates = yzReq.GetString("regdate");
        var result = new FRM008Vaildation();

        var hrmEmpDatas = _hrmSrv.GetEmployeeData(empno);
        if (hrmEmpDatas != null)
        {
            var hrmEmpData = hrmEmpDatas.First();
            var lastRegdate = _hrmSrv.GetAvailableBusinessDate(hrmEmpData.EmployeeId, openday, regdates);
            if (Convert.ToDateTime(regdates) < Convert.ToDateTime(lastRegdate))
            {
                result.IsDelayed = "Y";
            }
        }
        else
        {
            result.IsDelayed = "無法取得您的排班資料!";
        }

        return result;
    }
    public object CheckIsSales(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var empno = yzReq.GetString("empno");
        var regdates = yzReq.GetString("regdates");
        var regdatee = yzReq.GetString("regdatee");
        var result = new FRM008Vaildation();

        var hrmEmpDatas = _hrmSrv.GetEmployeeData(empno);
        if (hrmEmpDatas != null)
        {
            var hrmEmpData = hrmEmpDatas.First();
            var dtRegdates = Convert.ToDateTime(regdates);
            var dtRegdatee = Convert.ToDateTime(regdatee);
            var isSales = false;
            do
            {
                dtRegdates = dtRegdates.AddDays(1);
                if (true)
                {

                }
            } while (dtRegdates <= dtRegdatee);

            if (isSales)
            {
                result.IsSales = "Y";
            }
        }
        else
        {
            result.IsSales = "無法取得您的排班資料!";
        }

        return result;
    }
    public void SetAttesterListCache(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var cacheName = yzReq.GetString("cacheName", "");
        var cocode = yzReq.GetString("cocode");
        var includehigh = yzReq.GetString("includehigh");

        //TODO 依照傳遞過來的參數抓出對應的資料
        var dt = _frmSrv.GetAttesterList(cocode, includehigh);

        HttpContext.Current.Session[cacheName] = dt;
    }
}