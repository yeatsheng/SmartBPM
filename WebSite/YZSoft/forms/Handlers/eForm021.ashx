<%@ WebHandler Language="C#" Class="eForm021" %>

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

public class eForm021 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly FRM021Service _frmSrv;
    private readonly IMsgService _msgSrv;
    private readonly ILogService _logSrv;

    public eForm021()
    {
        _dbSrv = new DbService();
        _frmSrv = new FRM021Service(_dbSrv);
        _msgSrv = new MsgService();
        _logSrv = new LogService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form021Data>();
        var result = new FRM021DestinationUser();
        var bpStation = GetBPstation();
        result.BpStation = bpStation;
        switch (bpStation)
        {
            case "":
                result.DestinationUserH = _frmSrv.GetAllUsersInStationH(formData);
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.DestinationUserP = _frmSrv.GetAllUsersInStationP(formData, formData.APP_EFORM_COMMON.ApplyEmpNo, result.DestinationUserA);
                result.AccountingLeader = _frmSrv.GetAccountingLeader();
                result.CFO = _frmSrv.GetCFO(formData.APP_EFORM_COMMON.Cocode);
                break;
            case "P":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.AccountingLeader = _frmSrv.GetAccountingLeader();
                result.CFO = _frmSrv.GetCFO(formData.APP_EFORM_COMMON.Cocode);
                break;
            case "H":
                result.AccountingLeader = _frmSrv.GetAccountingLeader();
                result.CFO = _frmSrv.GetCFO(formData.APP_EFORM_COMMON.Cocode);
                break;
            case "A":
                result.AccountingLeader = _frmSrv.GetAccountingLeader();
                result.CFO = _frmSrv.GetCFO(formData.APP_EFORM_COMMON.Cocode);
                break;
            case "C":
                result.CFO = _frmSrv.GetCFO(formData.APP_EFORM_COMMON.Cocode);
                break;
            case "Finish":
                break;
        }

        return result;
    }
}
