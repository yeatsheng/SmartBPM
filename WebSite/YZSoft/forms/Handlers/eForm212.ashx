<%@ WebHandler Language="C#" Class="eForm212" %>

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

public class eForm212 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly FRM212Service _frmSrv;
    private readonly IMsgService _msgSrv;
    private readonly ILogService _logSrv;

    public eForm212()
    {
        _dbSrv = new DbService();
        _frmSrv = new FRM212Service(_dbSrv);
        _msgSrv = new MsgService();
        _logSrv = new LogService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form212Data>();
        var result = new FRM212DestinationUser();
        var bpStation = GetBPstation();
        result.BpStation = bpStation;

        if (bpStation.Equals("FINISH") && formData.FRM212.ReSignYN.Equals("Y"))
        {
            _frmSrv.FinishHandle(formData.FRM212.CoCode, formData.FRM212.FormInstID, formData.FRM212.EmpNo, formData.FRM212.DeptNo, formData.FRM212.DutyScript, formData.FRM212.Ct_sdate, formData.FRM212.Ct_edate, LoginUser.UserID, formData.FRM212.SignType, formData.FRM212.SignYears);
        }

        switch (bpStation)
        {
            case "":
            case "A":
                result.DestinationUserC = _frmSrv.GetAllUsersInStationC(formData.APP_EFORM_COMMON.Cocode, formData.FRM212.EmpNo, formData.FRM212.DeptNo);
                break;
        }

        return result;
    }
}