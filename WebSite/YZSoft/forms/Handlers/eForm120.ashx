using System;
using System.Collections.Generic;
using System.Linq;
using System.Runtime.Remoting.Contexts;
using System.Runtime.Remoting.Messaging;<%@ WebHandler Language = "C#" Class="eForm120" %>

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

public class eForm120 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly FRM120Service _frmSrv;
    private readonly IMsgService _msgSrv;
    private readonly ILogService _logSrv;
    private readonly ProcessService _procSrv;

    public eForm120()
    {
        _dbSrv = new DbService();
        _frmSrv = new FRM120Service(_dbSrv);
        _procSrv = new ProcessService();
        _msgSrv = new MsgService();
        _logSrv = new LogService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form120Data>();
        var result = new FRM120DestinationUser();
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

    /// <summary>
    /// 取得生活輔導津貼資料SQL語法
    /// </summary>
    /// <param name="cocode"></param> 
    /// <returns></returns>
    public DataTable GetAssiAmountData(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        AssiAmountModel AssiAmountModel = yzReq.GetFromPostData<AssiAmountModel>();
        DataTable dt = new DataTable();
        dt = _frmSrv.GetAssiAmountData(AssiAmountModel.CoCode );
        return dt;
    }















    ////autoComplete呼叫serivce重新取得來源資料
    //public void initAtcChildName(HttpContext context)
    //{
    //    var yzReq = new YZRequest(context);
    //    AtcChildNameModel AtcChildNameModel = yzReq.GetFromPostData<AtcChildNameModel>();
    //    DataTable dt = new DataTable();
    //    dt = _frmSrv.GetChildNameData(AtcChildNameModel.CoCode, AtcChildNameModel.ApplyEmpNo);
    //    HttpContext.Current.Session[AtcChildNameModel.cacheName] = dt;
    //}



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

    /// <summary>
    ///  FINISH關卡更新資料處理
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public object FinishHandle(HttpContext context)
    {
        DataTable dt = new DataTable();
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form120Data>();
        //var result = _frmSrv.GetWS3(formData, LoginUser);
        var result = _frmSrv.GetSubTotalData1(formData, LoginUser, formData.APP_EFORM_COMMON.Cocode, formData.APP_EFORM_COMMON.FormInstID);
        return result;
    }
    #endregion 
}
