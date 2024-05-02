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
        switch (bpStation)
        {
            case "":
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.DeptSecretaryNo = _frmSrv.GetDeptSecretaryNo(formData);//M
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
                result.DestinationUserI = _frmSrv.GetAllUsersInStationI(formData);
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                result.DestinationUserK = _frmSrv.GetAllUsersInStationK(formData);
                break;
            case "B":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.DeptSecretaryNo = _frmSrv.GetDeptSecretaryNo(formData);//M
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
                result.DestinationUserI = _frmSrv.GetAllUsersInStationI(formData);
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                result.DestinationUserK = _frmSrv.GetAllUsersInStationK(formData);
                break;
            case "M":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
                result.DestinationUserI = _frmSrv.GetAllUsersInStationI(formData);
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                result.DestinationUserK = _frmSrv.GetAllUsersInStationK(formData);
                break;
            case "A":
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
                result.DestinationUserI = _frmSrv.GetAllUsersInStationI(formData);
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                result.DestinationUserK = _frmSrv.GetAllUsersInStationK(formData);
                break;
            case "L":
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
                result.DestinationUserI = _frmSrv.GetAllUsersInStationI(formData);
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                result.DestinationUserK = _frmSrv.GetAllUsersInStationK(formData);
                break;
            case "C":
                result.DestinationUserE = _frmSrv.GetAllUsersInStationE(formData);
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
                result.DestinationUserI = _frmSrv.GetAllUsersInStationI(formData);
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                result.DestinationUserK = _frmSrv.GetAllUsersInStationK(formData);
                break;
            case "E":
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
                result.DestinationUserI = _frmSrv.GetAllUsersInStationI(formData);
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                result.DestinationUserK = _frmSrv.GetAllUsersInStationK(formData);
                break;
            case "D":
                result.DestinationUserI = _frmSrv.GetAllUsersInStationI(formData);
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                result.DestinationUserK = _frmSrv.GetAllUsersInStationK(formData);
                break;
            case "H":
                result.DestinationUserI = _frmSrv.GetAllUsersInStationI(formData);
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                result.DestinationUserK = _frmSrv.GetAllUsersInStationK(formData);
                break;
            case "I":
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                result.DestinationUserK = _frmSrv.GetAllUsersInStationK(formData);
                break;
            case "F":
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                result.DestinationUserK = _frmSrv.GetAllUsersInStationK(formData);
                break;
            case "G":
                result.DestinationUserK = _frmSrv.GetAllUsersInStationK(formData);
                break;
            case "J":
                result.DestinationUserK = _frmSrv.GetAllUsersInStationK(formData);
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
        AtcProductResult AtcAsNoResult = yzReq.GetFromPostData<AtcProductResult>();
        DataTable dt = new DataTable();
        //dt = _frmSrv.GetProductNoDataNew(AtcAsNoResult.CoCode, "",AtcAsNoResult.CurrentPage,AtcAsNoResult.PageSize);
        dt = _frmSrv.GetProductNoDataNew(AtcAsNoResult.CoCode, "", int.Parse(AtcAsNoResult.CurrentPage), int.Parse(AtcAsNoResult.PageSize));
        HttpContext.Current.Session[AtcAsNoResult.cacheName] = dt;
    }

    #region AutoComplete分頁版測試區塊
    //test new 2024 0429 //供應商AutoComplete
    public string initAtcProduct0429(HttpContext context)
    {

        var yzReq = new YZRequest(context);
        AtcProductResult AtcAsNoResult = yzReq.GetFromPostData<AtcProductResult>();
        //DataTable dt = new DataTable();
        System.Diagnostics.Stopwatch sw1 = new System.Diagnostics.Stopwatch();
        sw1.Reset();
        sw1.Start();
        //string result = _frmSrv.GetProductNoDataNew0429(AtcAsNoResult.CoCode, AtcAsNoResult.q, AtcAsNoResult.CurrentPage, AtcAsNoResult.PageSize, AtcAsNoResult.searchFields);
        string result = _frmSrv.GetProductNoDataNew0429_2(AtcAsNoResult.CoCode, AtcAsNoResult.q, AtcAsNoResult.CurrentPage, AtcAsNoResult.PageSize, AtcAsNoResult.searchFields);
        sw1.Stop();
        string time1 = (sw1.Elapsed.TotalMilliseconds / 1000).ToString();
        _logSrv.Log(LogLevel.Information, "initAtcProduct0429(s)ajax_page版本:" + time1);
        return result;
        //return dt;
    }

    //test new 2024 0429 //客戶名稱AutoComplete
    public string initAtcCustomer0429(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        AtcProductResult AtcAsNoResult = yzReq.GetFromPostData<AtcProductResult>();
        //DataTable dt = new DataTable();
        string result = _frmSrv.GetCustomerData0429(AtcAsNoResult.CoCode, AtcAsNoResult.q, AtcAsNoResult.CurrentPage, AtcAsNoResult.PageSize, AtcAsNoResult.searchFields);
        //HttpContext.Current.Session[AtcAsNoResult.cacheName] = dt;
        return result;
    }

    //test new 2024 0429 //供應商AutoComplete
    public string initAtcSupplier0429(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        AtcProductResult AtcAsNoResult = yzReq.GetFromPostData<AtcProductResult>();
        //DataTable dt = new DataTable();
        string result = _frmSrv.GetSupplierData0429(AtcAsNoResult.CoCode, AtcAsNoResult.CurrentPage, AtcAsNoResult.PageSize, AtcAsNoResult.searchFields);
        //HttpContext.Current.Session[AtcAsNoResult.cacheName] = dt;
        return result;
    }
    #endregion

}
