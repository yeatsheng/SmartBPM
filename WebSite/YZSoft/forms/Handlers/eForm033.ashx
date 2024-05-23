using System;
using System.Collections.Generic;
using System.Linq;
using System.Runtime.Remoting.Contexts;
using System.Runtime.Remoting.Messaging;<%@ WebHandler Language = "C#" Class="eForm033" %>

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
using System.Data;
using Newtonsoft.Json.Linq;

public class eForm033 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly FRM033Service _frmSrv;
    private readonly IMsgService _msgSrv;
    private readonly ILogService _logSrv;
    private readonly ProcessService _procSrv;

    public eForm033()
    {
        _dbSrv = new DbService();
        _frmSrv = new FRM033Service(_dbSrv);
        _procSrv = new ProcessService();
        _msgSrv = new MsgService();
        _logSrv = new LogService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form033Data>();
        var result = new FRM033DestinationUser();
        var bpStation = GetBPstation();
        switch (bpStation)
        {
            case "":
                result.HrDivisionLeader = _frmSrv.GetHrDivisionLeader(formData);
                result.ProposalNo = _frmSrv.GetProposalNo(formData);
                break;
        }

        return result;
    }

    #region UI Data
    /// <summary>
    /// 更新資料SQL語法 GetProposalNo 測試
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public object UpdateProposalNo(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form033Data>();
        var checkType = false;
        var TaskId = formData.APP_EFORM_COMMON.TaskID.ToString();
        var ApplyDate = formData.APP_EFORM_COMMON.ApplyDate.ToString();
        checkType = _frmSrv.GetProposalNoTest(TaskId, ApplyDate);
        return new { checkType };
    }
    #endregion

}
