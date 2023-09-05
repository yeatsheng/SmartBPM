<%@ WebHandler Language="C#" Class="eForm119" %>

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

public class eForm119 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly FRM119Service _frmSrv;
    private readonly IMsgService _msgSrv;
    private readonly ILogService _logSrv;

    public eForm119()
    {
        _dbSrv = new DbService();
        _frmSrv = new FRM119Service(_dbSrv);
        _msgSrv = new MsgService();
        _logSrv = new LogService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form119Data>();
        var result = new FRM119DestinationUser();
        var bpStation = GetBPstation();
        switch (bpStation)
        {
            case "":
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                break;
            case "B":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                break;
            case "A":
                break;
            case "FINISH":
                break;
        }

        return result;
    }

    #region UI Data



    /// <summary>
    ///使用帳號功能-取得B2B帳號資訊SQL語法
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetB2BAcountInfo(HttpContext context)
    {
        DataTable dt = new DataTable();
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form119Data>();
        dt = _frmSrv.GetB2BAcountInfo(formData.FRM119.CoCode);
        return dt;
    }
    /// <summary>
    ///使用帳號功能-取得窗口申請執行之作業範圍
    /// </summary>
    /// <param name="workscopeid"></param>
    /// <param name="eformid"></param>
    /// <returns></returns>
    public DataTable GetWorkScope(HttpContext context)
    {
        DataTable dt = new DataTable();
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form119Data>();
        dt = _frmSrv.GetWorkScope(formData.FRM119.WorkScopeID, formData.FRM119.eFormid);
        return dt;
    }

    /// <summary>
    ///異動資料-取得公司/網域名稱資訊SQL語法
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetB2BNameInfo(HttpContext context)
    {
        DataTable dt = new DataTable();
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form119Data>();
        dt = _frmSrv.GetB2BNameInfo(formData.FRM119.CoCode);
        return dt;
    }

    /// <summary>
    /// 歸檔資料處理
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public object FinishHandle(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form119Data>();
        var checkType = false;
        if (formData.FRM119.ApplyType == "1")
        {
            checkType = _frmSrv.insertSQLTEST(formData);
        }
        else if (formData.FRM119.ApplyType == "2")
        {
            checkType = _frmSrv.insertSQLApplyType2(formData);
        }
        checkType = false;
        //return  checkType ;
        return new { checkType };
    }
    //        /// <summary>
    ///// 歸檔資料處理
    ///// </summary>
    ///// <param name="context"></param>
    ///// <returns></returns>
    //public object FinishHandleC(HttpContext context)
    //{
    //    var yzReq = new YZRequest(context);
    //    var formData = yzReq.GetFromPostData<Form119Data>();
    //    var checkType = false;
    //    if (formData.FRM119.ApplyType == "1")
    //    {
    //        checkType = _frmSrv.SQLCountTEST(formData);
    //    }
    //    else if (formData.FRM119.ApplyType == "2")
    //    {
    //        checkType = _frmSrv.insertSQLApplyType2(formData);
    //    }
    //    checkType = false;
    //    //return  checkType ;
    //    return new { checkType };
    //}

    /// <summary>
    ///判斷是否已有核准人員SQL語法 (使用帳號功能使用)
    /// </summary>
    /// <param name="b2bUrl"></param>
    /// <param name="accountName"></param>
    /// <param name="subAccountName"></param>
    /// <param name="permitCoCode"></param>
    /// <param name="permitDeptNo"></param>
    /// <param name="permitEmpNo"></param>
    /// <returns></returns>
    //public DataTable CheckAccountInfo(HttpContext context)
    //{
    //    DataTable dt = new DataTable();
    //    var yzReq = new YZRequest(context);
    //    var formData = yzReq.GetFromPostData<Form119Data>();
    //    dt = _frmSrv.CheckAccountInfo(formData.FRM119.b2bUrl, formData.FRM119.accountName, formData.FRM119.subAccountName, formData.FRM119.permitCoCode, formData.FRM119.permitDeptNo, formData.FRM119.permitEmpNo);
    //    return dt;
    //}















    ////取得窗口申請執行之作業範圍 
    //public DataTable CheckAccountInfo(HttpContext context)
    //{
    //    DataTable dt = new DataTable();
    //    var yzReq = new YZRequest(context);
    //    var formData = yzReq.GetFromPostData<Form119Data>();
    //    dt = _frmSrv.CheckAccountInfo(formData.FRM119.Url, formData.FRM119.Account, formData.FRM119.SubAccount);
    //    return dt;
    //}
    #endregion
}
