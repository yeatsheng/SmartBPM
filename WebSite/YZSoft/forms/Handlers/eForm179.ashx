using System;
using System.Collections.Generic;
using System.Linq;
using System.Runtime.Remoting.Contexts;
using System.Runtime.Remoting.Messaging;<%@ WebHandler Language = "C#" Class="eForm179" %>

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

public class eForm179 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly FRM179Service _frmSrv;
    private readonly IMsgService _msgSrv;
    private readonly ILogService _logSrv;
    private readonly ProcessService _procSrv;

    public eForm179()
    {
        _dbSrv = new DbService();
        _frmSrv = new FRM179Service(_dbSrv);
        _procSrv = new ProcessService();
        _msgSrv = new MsgService();
        _logSrv = new LogService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form179Data>();
        var result = new FRM179DestinationUser();
        var bpStation = GetBPstation();
        switch (bpStation)
        {
            case "":
                result.MailReceiver = _frmSrv.GetComplainEmailData(formData);
                result.MobileReceiver = _frmSrv.GetMobileReceiverData(result.MailReceiver);
                break;
            case "A":
                result.MailReceiver = _frmSrv.GetComplainEmailData(formData);
                result.MobileReceiver = _frmSrv.GetMobileReceiverData(result.MailReceiver);
                break;
            case "B":
                break;
            case "C":
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                break;
            case "D":
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                break;
            case "I":
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                break;
            case "E":
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                result.DestinationUserH = _frmSrv.GetAllUsersInStationH(formData);
                break;
            case "F":
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                result.DestinationUserH = _frmSrv.GetAllUsersInStationH(formData);
                break;
            case "G":
                break;
            case "H":
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                break;
            case "FINISH":
                break;
        }

        return result;
    }

    #region UI Data

    /// <summary>
    /// 取得分類明細
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public DataTable GetComplainTypeData(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        QuestionTypeModel questionTypeModel = yzReq.GetFromPostData<QuestionTypeModel>();
        DataTable dt = new DataTable();
        dt = _frmSrv.GetComplainTypeData(questionTypeModel.QuestionType);
        foreach (System.Data.DataRow row in dt.Rows)
        {
            row["ComplainTypeName"] = PageLangs.Get(row["TitleKey"].ToString(), row["ComplainTypeName"].ToString());
        }
        return dt;
    }

    /// <summary>
    /// 取得權責單位主管SQL語法
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public DataTable GetHandleEmpNoData(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        HandleEmpNoModel handleEmpNoModel = yzReq.GetFromPostData<HandleEmpNoModel>();
        DataTable dt = new DataTable();
        dt = _frmSrv.GetHandleEmpNoData(handleEmpNoModel.CoCode, handleEmpNoModel.QuestionType, handleEmpNoModel.ComplainType);
        return dt;
    }

    /// <summary>
    /// 退件資料處理
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public object RejectHandle(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<FRM179>();
        var checkType = true;
        if (formData != null && formData.CaseStatus == "3")
        {
            checkType = _frmSrv.updateCaseStatusByReject(formData.TaskID);
        }
        return new { checkType };
    }
    #endregion

}
