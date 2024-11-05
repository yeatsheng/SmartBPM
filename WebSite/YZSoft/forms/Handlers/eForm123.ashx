<%@ WebHandler Language="C#" Class="eForm123" %>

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

public class eForm123 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly FRM123Service _frmSrv;
    private readonly IMsgService _msgSrv;
    private readonly ILogService _logSrv;

    public eForm123()
    {
        _dbSrv = new DbService();
        _frmSrv = new FRM123Service(_dbSrv);
        _msgSrv = new MsgService();
        _logSrv = new LogService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form123Data>();
        var result = new FRM123DestinationUser();
        var bpStation = GetBPstation();
        result.BpStation = bpStation;

        switch (GetBPstation())
        {
            case "":
                result.DestinationUserC = _frmSrv.GetAllUsersInStationC(formData.FRM123.NewCoCode, formData.FRM123.NewDeptNo, formData.FRM123.NewLeaderNo);
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData.APP_EFORM_COSIGN);
                result.HRLeader = _frmSrv.GetHRLeader(formData.APP_EFORM_COMMON.Cocode);
                break;
            case "A":
                result.DestinationUserC = _frmSrv.GetAllUsersInStationC(formData.FRM123.NewCoCode, formData.FRM123.NewDeptNo, formData.FRM123.NewLeaderNo);
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData.APP_EFORM_COSIGN);
                result.HRLeader = _frmSrv.GetHRLeader(formData.APP_EFORM_COMMON.Cocode);
                break;
            case "B":
                result.DestinationUserC = _frmSrv.GetAllUsersInStationC(formData.FRM123.NewCoCode, formData.FRM123.NewDeptNo, formData.FRM123.NewLeaderNo);
                break;
        }

        return result;
    }

    public object getTSC(HttpContext context)
    {
        var yz = new YZRequest(context);
        var Empno = yz.GetString("EmpNo");
        var result = _frmSrv.getTSC(Empno);
        return result;
    }
    public object getHighEducation(HttpContext context)
    {
        var yz = new YZRequest(context);
        var Empno = yz.GetString("EmpNo");
        var result = _frmSrv.getHighEducation(Empno);
        return result;
    }
    public object FinishHandle(HttpContext context)
    {
        var formData = GetFormData<Form123Data>();
        var result = _frmSrv.FinishHandle(formData.APP_EFORM_COMMON.Cocode, formData.FRM123.RecomEmpNo, formData.APP_EFORM_COMMON.ApplyDate.ToString("yyyyMM"), formData.APP_EFORM_COMMON.FormInstID, formData.FRM123.RecomAmt, formData.APP_EFORM_COMMON.ApplyDeptNO);
        return new { result };
    }
}