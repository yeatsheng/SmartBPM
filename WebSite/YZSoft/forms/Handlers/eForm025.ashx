using System.Collections.Generic;
<%@ WebHandler Language="C#" Class="eForm025" %>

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

public class eForm025 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly FRM025Service _frmSrv;
    private readonly IMsgService _msgSrv;
    private readonly ILogService _logSrv;
    private readonly ProcessService _procSrv;

    public eForm025()
    {
        _dbSrv = new DbService();
        _frmSrv = new FRM025Service(_dbSrv);
        _procSrv = new ProcessService();
        _msgSrv = new MsgService();
        _logSrv = new LogService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form025Data>();
        var result = new FRM025DestinationUser();
        var bpStation = GetBPstation();
        string OriSupervisor = "";
        switch (bpStation)
        {
            case "":
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData, out OriSupervisor);
                result.OriSupervisor = OriSupervisor;//2.	將原取得階層主管工號儲存至主表{ OriSupervisor }
                result.DestinationUserF = _frmSrv.GetAllUsersInStationF(formData,OriSupervisor);
                break;
            case "B":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData, out OriSupervisor);
                result.OriSupervisor = OriSupervisor;//2.	將原取得階層主管工號儲存至主表{ OriSupervisor }
                result.DestinationUserF = _frmSrv.GetAllUsersInStationF(formData,OriSupervisor);
                break;
            case "A":
                result.DestinationUserF = _frmSrv.GetAllUsersInStationF(formData,OriSupervisor);
                break;
            case "C":
                result.DestinationUserF = _frmSrv.GetAllUsersInStationF(formData,OriSupervisor);
                break;
            case "D":
                result.DestinationUserF = _frmSrv.GetAllUsersInStationF(formData,OriSupervisor);
                break;
            case "F":
                break;
            case "G":
                break;
            case "E":
                break;
            case "FINISH1":
                break;
            case "FINISH2":
                break;
        }

        return result;
    }

    #region UI Data



    ///// <summary>
    /////使用帳號功能-取得B2B帳號資訊SQL語法
    ///// </summary>
    ///// <param name="cocode"></param>
    ///// <returns></returns>
    //public DataTable GetB2BAcountInfo(HttpContext context)
    //{
    //    DataTable dt = new DataTable();
    //    var yzReq = new YZRequest(context);
    //    var formData = yzReq.GetFromPostData<Form025Data>();
    //    dt = _frmSrv.GetB2BAcountInfo(formData.FRM025.CoCode);
    //    return dt;
    //}

    ///// <summary>
    /////異動資料-取得公司/網域名稱資訊SQL語法
    ///// </summary>
    ///// <param name="cocode"></param>
    ///// <returns></returns>
    //public DataTable GetB2BNameInfo(HttpContext context)
    //{
    //    DataTable dt = new DataTable();
    //    var yzReq = new YZRequest(context);
    //    var formData = yzReq.GetFromPostData<Form025Data>();
    //    dt = _frmSrv.GetB2BNameInfo(formData.FRM025.CoCode);
    //    return dt;
    //}

    ///// <summary>
    /////使用帳號功能-取得B2B帳號資訊SQL語法
    ///// </summary>
    ///// <param name="cocode"></param>
    ///// <returns></returns>
    //public DataTable GetB2BAcountInfo(HttpContext context)
    //{
    //    DataTable dt = new DataTable();
    //    var yzReq = new YZRequest(context);
    //    var formData = yzReq.GetFromPostData<Form025Data>();
    //    dt = _frmSrv.GetB2BAcountInfo(formData.FRM025.CoCode);
    //    return dt;
    //}

    ///// <summary>
    /////異動資料-取得公司/網域名稱資訊SQL語法
    ///// </summary>
    ///// <param name="cocode"></param>
    ///// <returns></returns>
    //public DataTable GetB2BNameInfo(HttpContext context)
    //{
    //    DataTable dt = new DataTable();
    //    var yzReq = new YZRequest(context);
    //    var formData = yzReq.GetFromPostData<Form025Data>();
    //    dt = _frmSrv.GetB2BNameInfo(formData.FRM025.CoCode);
    //    return dt;
    //}

    ///// <summary>
    /////使用帳號功能-取得B2B帳號資訊SQL語法
    ///// </summary>
    ///// <param name="cocode"></param>
    ///// <returns></returns>
    //public DataTable GetB2BAcountInfo(HttpContext context)
    //{
    //    DataTable dt = new DataTable();
    //    var yzReq = new YZRequest(context);
    //    var formData = yzReq.GetFromPostData<Form025Data>();
    //    dt = _frmSrv.GetB2BAcountInfo(formData.FRM025.CoCode);
    //    return dt;
    //}

    ///// <summary>
    /////異動資料-取得公司/網域名稱資訊SQL語法
    ///// </summary>
    ///// <param name="cocode"></param>
    ///// <returns></returns>
    //public DataTable GetB2BNameInfo(HttpContext context)
    //{
    //    DataTable dt = new DataTable();
    //    var yzReq = new YZRequest(context);
    //    var formData = yzReq.GetFromPostData<Form025Data>();
    //    dt = _frmSrv.GetB2BNameInfo(formData.FRM025.CoCode);
    //    return dt;
    //}

    ///// <summary>
    /////使用帳號功能-取得B2B帳號資訊SQL語法
    ///// </summary>
    ///// <param name="cocode"></param>
    ///// <returns></returns>
    //public DataTable GetB2BAcountInfo(HttpContext context)
    //{
    //    DataTable dt = new DataTable();
    //    var yzReq = new YZRequest(context);
    //    var formData = yzReq.GetFromPostData<Form025Data>();
    //    dt = _frmSrv.GetB2BAcountInfo(formData.FRM025.CoCode);
    //    return dt;
    //}

    ///// <summary>
    /////異動資料-取得公司/網域名稱資訊SQL語法
    ///// </summary>
    ///// <param name="cocode"></param>
    ///// <returns></returns>
    //public DataTable GetB2BNameInfo(HttpContext context)
    //{
    //    DataTable dt = new DataTable();
    //    var yzReq = new YZRequest(context);
    //    var formData = yzReq.GetFromPostData<Form025Data>();
    //    dt = _frmSrv.GetB2BNameInfo(formData.FRM025.CoCode);
    //    return dt;
    //}


    #endregion



}
