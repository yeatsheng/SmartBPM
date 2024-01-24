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
        if (AtcAsNoResult.AsNoData != null)
        {
            dt = ConvertListToDataTable(AtcAsNoResult.AsNoData);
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
    //解析ListToDataTable
    static DataTable ConvertListToDataTable(List<AtcAsNo> list)
    {
        DataTable table = new DataTable();

        // 取得所有屬性的名稱
        var properties = typeof(AtcAsNo).GetProperties();

        // 新增 DataTable 的欄位
        foreach (var property in properties)
        {
            table.Columns.Add(property.Name, property.PropertyType);
        }

        // 新增資料到 DataTable
        foreach (var item in list)
        {
            DataRow row = table.NewRow();
            foreach (var property in properties)
            {
                row[property.Name] = property.GetValue(item, null);
            }
            table.Rows.Add(row);
        }

        return table;
    }


    #endregion



}
