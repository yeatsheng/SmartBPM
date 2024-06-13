using System;
using System.Collections.Generic;
using System.Linq;
using System.Runtime.Remoting.Contexts;
using System.Runtime.Remoting.Messaging;<%@ WebHandler Language = "C#" Class="eForm027" %>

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

public class eForm027 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly FRM027Service _frmSrv;
    private readonly IMsgService _msgSrv;
    private readonly ILogService _logSrv;
    private readonly ProcessService _procSrv;

    public eForm027()
    {
        _dbSrv = new DbService();
        _frmSrv = new FRM027Service(_dbSrv);
        _procSrv = new ProcessService();
        _msgSrv = new MsgService();
        _logSrv = new LogService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form027Data>();
        var result = new FRM027DestinationUser();
        var bpStation = GetBPstation();
        string QCstaffCoCode = "";
        switch (bpStation)
        {
            case "":
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.DeptSecretaryNo = _frmSrv.GetDeptSecretaryNo(formData);//M
                result.DestinationUserD = result.DestinationUserA;
                result.QcStaffNo = _frmSrv.QcStaffNo(formData, out QCstaffCoCode);//L、H、J
                result.DestinationUserI = _frmSrv.GetAllUsersInStationI(formData,result.QcStaffNo, QCstaffCoCode);
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                result.DestinationUserK = result.DestinationUserI;
                break;
            case "B":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.DeptSecretaryNo = _frmSrv.GetDeptSecretaryNo(formData);//M
                result.DestinationUserD = result.DestinationUserA;
                result.QcStaffNo =  _frmSrv.QcStaffNo(formData, out QCstaffCoCode);//L、H、J
                result.DestinationUserI = _frmSrv.GetAllUsersInStationI(formData,result.QcStaffNo, QCstaffCoCode);
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                result.DestinationUserK = result.DestinationUserI;
                break;
            case "M":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.DestinationUserD = result.DestinationUserA;
                result.QcStaffNo =  _frmSrv.QcStaffNo(formData, out QCstaffCoCode);//L、H、J
                result.DestinationUserI = _frmSrv.GetAllUsersInStationI(formData,result.QcStaffNo, QCstaffCoCode);
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                result.DestinationUserK = result.DestinationUserI;
                break;
            case "A":
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
                result.QcStaffNo =  _frmSrv.QcStaffNo(formData, out QCstaffCoCode);//L、H、J
                result.DestinationUserI = _frmSrv.GetAllUsersInStationI(formData,result.QcStaffNo, QCstaffCoCode);
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                result.DestinationUserK = result.DestinationUserI;
                break;
            case "L":
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
                result.QcStaffNo =  _frmSrv.QcStaffNo(formData, out QCstaffCoCode);//L、H、J
                result.DestinationUserI = _frmSrv.GetAllUsersInStationI(formData,result.QcStaffNo, QCstaffCoCode);
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                result.DestinationUserK = result.DestinationUserI;
                break;
            case "C":
                result.DestinationUserE = _frmSrv.GetAllUsersInStationE(formData);
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
                result.QcStaffNo =  _frmSrv.QcStaffNo(formData, out QCstaffCoCode);//L、H、J
                result.DestinationUserI = _frmSrv.GetAllUsersInStationI(formData,result.QcStaffNo, QCstaffCoCode);
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                result.DestinationUserK = result.DestinationUserI;
                break;
            case "E":
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
                result.QcStaffNo =  _frmSrv.QcStaffNo(formData, out QCstaffCoCode);//L、H、J
                result.DestinationUserI = _frmSrv.GetAllUsersInStationI(formData,result.QcStaffNo, QCstaffCoCode);
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                result.DestinationUserK = result.DestinationUserI;
                break;
            case "D":
                result.QcStaffNo =  _frmSrv.QcStaffNo(formData, out QCstaffCoCode);//L、H、J
                result.DestinationUserI = _frmSrv.GetAllUsersInStationI(formData,result.QcStaffNo, QCstaffCoCode);
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                result.DestinationUserK = result.DestinationUserI;
                break;
            case "H":
                result.QcStaffNo =  _frmSrv.QcStaffNo(formData, out QCstaffCoCode);//L、H、J
                result.DestinationUserI = _frmSrv.GetAllUsersInStationI(formData,result.QcStaffNo, QCstaffCoCode);
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                result.DestinationUserK = result.DestinationUserI;
                break;
            case "I":
                result.QcStaffNo =  _frmSrv.QcStaffNo(formData, out QCstaffCoCode);//L、H、J
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                result.DestinationUserK = _frmSrv.GetAllUsersInStationK(formData, result.QcStaffNo, QCstaffCoCode);
                break;
            case "F":
                result.QcStaffNo =  _frmSrv.QcStaffNo(formData, out QCstaffCoCode);//L、H、J
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                result.DestinationUserK =  _frmSrv.GetAllUsersInStationK(formData, result.QcStaffNo, QCstaffCoCode);
                break;
            case "G":
                result.QcStaffNo =  _frmSrv.QcStaffNo(formData, out QCstaffCoCode);//L、H、J
                result.DestinationUserK =  _frmSrv.GetAllUsersInStationK(formData, result.QcStaffNo, QCstaffCoCode);
                break;
            case "J":
                result.QcStaffNo =  _frmSrv.QcStaffNo(formData, out QCstaffCoCode);//L、H、J
                result.DestinationUserK =  _frmSrv.GetAllUsersInStationK(formData, result.QcStaffNo, QCstaffCoCode);
                break;
            case "K":
                break;
            case "FINISH":
                break;
        }

        return result;
    }

    #region UI Data

    /// <summary>
    ///參考客訴處理紀錄表
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetPreFormTypeData(HttpContext context)
    {
        DataTable dt = new DataTable();
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form027Data>();
        dt = _frmSrv.GetPreFormTypeData(formData.FRM027.CoCode, formData.FRM027.ApplyEmpNo);
        return dt;
    }

    /// <summary>
    ///取得基本資料SQL語法 
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public object GetTransTypeData(HttpContext context)
    {
        DataTable dt = new DataTable();
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<FRM027>();
        if (formData.TransType == "CA")
        {
            dt = _frmSrv.GetTransTypeCAData(formData.TransType, formData.CoCode, formData.DocType, formData.DocNo, formData.DocNos);
        }
        else if (formData.TransType == "W5")
        {
            dt = _frmSrv.GetTransTypeW5Data(formData.TransType, formData.CoCode, formData.DocType, formData.DocNo, formData.DocNos);

        }
        else if (formData.TransType == "FA")
        {
            dt = _frmSrv.GetTransTypeFAData(formData.TransType, formData.CoCode, formData.DocType, formData.DocNo, formData.DocNos);
        }
        else if (formData.TransType == "FC")
        {
            dt = _frmSrv.GetTransTypeFCData(formData.TransType, formData.CoCode, formData.DocType, formData.DocNo, formData.DocNos);
        }
        DataTable dtRtnMemo = new DataTable();

        if (Array.IndexOf(new string[] { "CA", "W5" }, formData.TransType) != -1)
        {
            dtRtnMemo = _frmSrv.GetRtnMemoCAW5Data(formData.CoCode, formData.DocType, formData.DocNo, formData.DocNos);
        }
        else if (Array.IndexOf(new string[] { "FA", "FC" }, formData.TransType) != -1)
        {
            dtRtnMemo = _frmSrv.GetRtnMemoFAFCData(formData.CoCode, formData.DocType, formData.DocNo, formData.DocNos);
        }

        var qProductNo = from r in dt.AsEnumerable()
                         select r["PRODUCTNO"].ToString();

        DataTable dtAtcProductNo = new DataTable();
        if (qProductNo.Count() > 0)
        {
            dtAtcProductNo = _frmSrv.GetProductNoData(formData.CoCode, qProductNo.First().ToString());
        }

        var Result = new
        {
            BastInfo = dt,
            MemoData = dtRtnMemo,
            ProductInfo = dtAtcProductNo
        };

        return Result;
    }
    /// <summary>
    /// 取得原因資料SQL語法
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public DataTable GetRtnMemoFCData(HttpContext context)
    {
        DataTable dt = new DataTable();
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<FRM027>();
        if (Array.IndexOf(new string[] { "CA", "W5" }, formData.TransType) != -1)
        {
            dt = _frmSrv.GetRtnMemoCAW5Data(formData.CoCode, formData.DocType, formData.DocNo, formData.DocNos);
        }
        else if (Array.IndexOf(new string[] { "FA", "FC" }, formData.TransType) != -1)
        {
            dt = _frmSrv.GetRtnMemoFAFCData(formData.CoCode, formData.DocType, formData.DocNo, formData.DocNos);
        }

        return dt;
    }

    /// <summary>
    /// 更新資料SQL語法 UpdateCAW5
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public object UpdateCAW5(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form027Data>();
        var checkType = false;
        checkType = _frmSrv.UpdateCAW5(formData.APP_EFORM_COMMON.FormInstID, formData.APP_EFORM_COMMON.Cocode, formData.FRM027.DocType, formData.FRM027.DocNo, formData.FRM027.DocNos);
        return new { checkType };
    }
    /// <summary>
    /// 更新資料SQL語法 UpdateCAW5
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public object UpdateFAFC(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form027Data>();
        var checkType = false;
        checkType = _frmSrv.UpdateFAFC(formData.APP_EFORM_COMMON.FormInstID, formData.APP_EFORM_COMMON.Cocode, formData.FRM027.DocType, formData.FRM027.DocNo, formData.FRM027.DocNos);
        return new { checkType };
    }
    #endregion

    //autoComplete呼叫serivce重新取得來源資料 測試
    public void initAtcProduct(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        AtcProductResult AtcProductResult = yzReq.GetFromPostData<AtcProductResult>();
        DataTable dt = new DataTable();
        dt = _frmSrv.GetProductNoData(AtcProductResult.CoCode, "");
        HttpContext.Current.Session[AtcProductResult.cacheName] = dt;
    }
}
