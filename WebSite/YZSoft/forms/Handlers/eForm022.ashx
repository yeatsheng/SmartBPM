using System;
using System.Collections.Generic;
<%@ WebHandler Language = "C#" Class="eForm022" %>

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
    using Topco.Utility.Extends;
public class eForm022 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly FRM022Service _frmSrv;
    private readonly IMsgService _msgSrv;
    private readonly ILogService _logSrv;
    private readonly ProcessService _procSrv;

    public eForm022()
    {
        _dbSrv = new DbService();
        _frmSrv = new FRM022Service(_dbSrv);
        _procSrv = new ProcessService();
        _msgSrv = new MsgService();
        _logSrv = new LogService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form022Data>();
        var result = new FRM022DestinationUser();
        var bpStation = GetBPstation();
        switch (bpStation)
        {
            case "":
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.DestinationUserE = _frmSrv.GetAllUsersInStationE(formData);//E-權責主管
                break;
            //會簽人員
            case "B":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.DestinationUserE = _frmSrv.GetAllUsersInStationE(formData);//E-權責主管
                break;
            //管理部
            case "M":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.DestinationUserE = _frmSrv.GetAllUsersInStationE(formData);//E-權責主管
                break;
            case "A":
                result.DestinationUserE = _frmSrv.GetAllUsersInStationE(formData);//E-權責主管
                break;
            //會計
            case "C":
                result.DestinationUserE = _frmSrv.GetAllUsersInStationE(formData);//E-權責主管
                break;
            //行政主管
            case "D":
                //result.DestinationUserE = _frmSrv.GetAllUsersInStationE(formData);//E-權責主管
                break;
            case "E":
                break;
            case "FINISH":
                break;
        }

        return result;
    }

    #region UI Data
    //autoComplete呼叫serivce重新取得來源資料
    public object GetTTType(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        BizDCD bizDCD = new BizDCD();
        string TTtype = bizDCD.GetTT_CocodeScope(yzReq.GetString("CoCode")).ToString();
        var result = new
        {
            Result = TTtype
        };
        return result;
    }


    //autoComplete呼叫serivce重新取得來源資料
    public void initAtcAsNoAPI(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        AtcAsNoResult AtcAsNoResult = yzReq.GetFromPostData<AtcAsNoResult>();

        DataTable dt = new DataTable();
        List<string> list = new List<string>();
        if (AtcAsNoResult.AsNoData != null)
        {
            dt = AtcAsNoResult.AsNoData.ToDataTable();
        }
        HttpContext.Current.Session[AtcAsNoResult.cacheName] = dt;
    }

    //autoComplete呼叫serivce重新取得來源資料
    public void initAtcAsNo(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        AtcAsNoResult AtcAsNoResult = yzReq.GetFromPostData<AtcAsNoResult>();
        DataTable dt = new DataTable();
        dt = _frmSrv.GetAsNo(AtcAsNoResult.CoCode);
        HttpContext.Current.Session[AtcAsNoResult.cacheName] = dt;
    }

    public DataTable GetAsNo(HttpContext context)
    {
        DataTable dt = new DataTable();
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<AsNo>();
        dt = _frmSrv.GetAsNo(formData.CoCode, formData.AsNoList);
        return dt;
    }

    /// <summary>
    /// 是否為離職人員
    /// </summary>
    /// <param name="cocode">公司別</param>
    /// <param name="empno">工號</param>
    /// <returns></returns>
    ///  
    public object GetIsEmployeeQuit(HttpContext context)
    {
        DataTable dt = new DataTable();
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form022Data>();
        List<string> nextUserList = new List<string>();
        nextUserList = formData.FRM022_D1NewKeepUserList.NewKeepUserList.Split(',').ToList();
        for (int i = 0; i < nextUserList.Count; i++)
        {
            string cocode = formData.FRM022_D1NewKeepUserList.CoCode.ToString();
            string cosignUser = nextUserList[i].ToString();
            Boolean checkType = _procSrv.IsEmployeeQuit(cocode, cosignUser);
            if (checkType == true)//true - 離職
            {
                nextUserList.Remove(cosignUser);
            }
        }

        return nextUserList;
    }

    /// <summary>
    /// 取得A-階層主管、E-權責主管
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public object GetStationAE(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form022Data>();
        var result = new FRM022DestinationUser();
        List<string> nextUserList = new List<string>();

        result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
        result.DestinationUserE = _frmSrv.GetAllUsersInStationE(formData);//E-權責主管
        nextUserList.AddRange(result.DestinationUserA.Split(';').ToList());
        nextUserList.AddRange(result.DestinationUserE.Split(';').ToList());

        return nextUserList;
    }

    #endregion



}
