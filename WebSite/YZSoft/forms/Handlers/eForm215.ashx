using System;
using System.Collections.Generic;
using System.Linq;
using System.Runtime.Remoting.Contexts;
using System.Runtime.Remoting.Messaging;<%@ WebHandler Language = "C#" Class="eForm215" %>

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

public class eForm215 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly FRM215Service _frmSrv;
    private readonly IMsgService _msgSrv;
    private readonly ILogService _logSrv;
    private readonly ProcessService _procSrv;

    public eForm215()
    {
        _dbSrv = new DbService();
        _frmSrv = new FRM215Service(_dbSrv);
        _procSrv = new ProcessService();
        _msgSrv = new MsgService();
        _logSrv = new LogService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form215Data>();
        var result = new FRM215DestinationUser();
        var bpStation = GetBPstation();
        switch (bpStation)
        {
            case "":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                break;
            case "A":
                break;
            case "B":
                break;
            case "FINISH":
                break;
        }

        return result;
    }

    #region UI Data

    ///// <summary>
    ///// 取得分類明細
    ///// </summary>
    ///// <param name="context"></param>
    ///// <returns></returns>
    //public DataTable GetComplainTypeData(HttpContext context)
    //{
    //    var yzReq = new YZRequest(context);
    //    QuestionTypeModel questionTypeModel = yzReq.GetFromPostData<QuestionTypeModel>();
    //    DataTable dt = new DataTable();
    //    dt = _frmSrv.GetComplainTypeData(questionTypeModel.QuestionType);
    //    foreach (System.Data.DataRow row in dt.Rows)
    //    {
    //        row["ComplainTypeName"] = PageLangs.Get(row["TitleKey"].ToString(), row["ComplainTypeName"].ToString());
    //    }
    //    return dt;
    //}

    ///// <summary>
    ///// 取得權責單位主管SQL語法
    ///// </summary>
    ///// <param name="context"></param>
    ///// <returns></returns>
    //public DataTable GetHandleEmpNoData(HttpContext context)
    //{
    //    var yzReq = new YZRequest(context);
    //    HandleEmpNoModel handleEmpNoModel = yzReq.GetFromPostData<HandleEmpNoModel>();
    //    DataTable dt = new DataTable();
    //    dt = _frmSrv.GetHandleEmpNoData(handleEmpNoModel.CoCode, handleEmpNoModel.QuestionType, handleEmpNoModel.ComplainType);
    //    return dt;
    //}

    ///// <summary>
    ///// FINISH關卡更新資料處理
    ///// </summary>
    ///// <param name="context"></param>
    ///// <returns></returns>
    //public object UpdateHandle(HttpContext context)
    //{
    //    //var yzReq = new YZRequest(context);
    //    //var formData = yzReq.GetFromPostData<FRM215>();
    //    var checkType = true;
    //    //if (formData != null && formData.CaseStatus == "3")
    //    //{
    //    //    checkType = _frmSrv.updateCaseStatusByReject(formData.TaskID);
    //    //}
    //    return new { checkType };
    //}
    /// <summary>
    ///  FINISH關卡更新資料處理
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public object FinishHandle(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form215Data>();
        DataTable dt = _frmSrv.GetSubTotalData(formData.APP_EFORM_COMMON.Cocode, formData.APP_EFORM_COMMON.FormInstID);
        return dt;
    }
    //autoComplete呼叫serivce重新取得來源資料
    public void initAtcChildName(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        AtcChildNameModel AtcChildNameModel = yzReq.GetFromPostData<AtcChildNameModel>();
        DataTable dt = new DataTable();
        dt = _frmSrv.GetChildNameData(AtcChildNameModel.CoCode, AtcChildNameModel.ApplyEmpNo);
        HttpContext.Current.Session[AtcChildNameModel.cacheName] = dt;
    }

    /// <summary>
    /// 取得育兒津貼資料SQL語法
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="CurrentYear"></param>
    /// <param name="CurrentMonth"></param>
    /// <returns></returns>
    public DataTable GetChildAllwanceData(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        ChildAllwanceModel ChildAllwanceModel = yzReq.GetFromPostData<ChildAllwanceModel>();
        DataTable dt = new DataTable();
        dt = _frmSrv.GetChildAllwanceData(ChildAllwanceModel.CoCode, ChildAllwanceModel.CurrentYear, ChildAllwanceModel.CurrentMonth);
        return dt;
    }
    /// <summary>
    /// 取得原公司離職日SQL語法
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="CurrentYear"></param>
    /// <param name="CurrentMonth"></param>
    /// <returns></returns>
    public DataTable GetPreQuitDateData(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        PreQuitDateModel PreQuitDateModel = yzReq.GetFromPostData<PreQuitDateModel>();
        DataTable dt = new DataTable();
        dt = _frmSrv.GetPreQuitDateData(PreQuitDateModel.CoCode, PreQuitDateModel.EmpNo, PreQuitDateModel.CurrentMonth01);
        return dt;
    }

    #endregion

}
