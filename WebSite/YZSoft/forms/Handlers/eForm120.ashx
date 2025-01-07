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
        dt = _frmSrv.GetAssiAmountData(AssiAmountModel.CoCode);
        return dt;
    }
    /// <summary>
    /// 取得生活輔導津貼資料SQL語法(暫存)
    /// 
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public List<FRM120_D1> GetDraftAssiAmountData(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        AssiAmountModel AssiAmountModel = yzReq.GetFromPostData<AssiAmountModel>();
        var dt = _frmSrv.ProcessSourceData(AssiAmountModel.FRM120_D1, AssiAmountModel.CoCode);
        return dt;
    }

    /// <summary>
    ///退件給申請人事件-更新K2、BPM資料表
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public object RecedeApplyHandle(HttpContext context)
    {
        DataTable dt = new DataTable();
        var yzReq = new YZRequest(context);
        AssiAmountModel AssiAmountModel = yzReq.GetFromPostData<AssiAmountModel>();
        var result = _frmSrv.UpdateRecedeApplyData(AssiAmountModel.FRM120_D1);
        return new { result };
    }

    /// <summary>
    ///  FINISH關卡更新資料處理
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public object InsertHRM(HttpContext context)
    {
        DataTable dt = new DataTable();
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form120Data>();
        var result = _frmSrv.InsertHRM(formData, formData.APP_EFORM_COMMON.Cocode, formData.APP_EFORM_COMMON.FormInstID);
        return result;
    }
    /// <summary>
    ///  FINISH關卡更新資料處理
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public object InsertHRMByOther(HttpContext context)
    {
        DataTable dt = new DataTable();
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form120Data>();
        var result = _frmSrv.InsertHRMByOther(formData, formData.APP_EFORM_COMMON.Cocode, formData.APP_EFORM_COMMON.FormInstID);
        return result;
    }
    #endregion 
}
