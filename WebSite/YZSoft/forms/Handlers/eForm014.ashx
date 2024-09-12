<%@ WebHandler Language="C#" Class="eForm014" %>

using System;
using System.Data;
using System.Web;
using System.Web.UI;
using Topco.DAL.Services.DB;
using System.Collections.Generic;
using Newtonsoft.Json;
using Topco.DAL.Services.Encrypt;
using System.Linq;
using System.Text;
using System.IO;
using Topco.DAL;
using Topco.Utility.Services;
using Topco.WebUserControls.AutoComplete;


public class eForm014 : YZServiceHandler
{

    private readonly IDbService _dbSrv;
    private readonly IEncryptService _encryptSrv;
    private readonly IConfigService _configSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private readonly ILogService _logSrv;
    private readonly IMsgService _msgSrv;
    private readonly FRM014Service _frmSrv;
    private readonly ProcessService _processSrv;

    public eForm014()
    {
        _dbSrv = new DbService();
        _encryptSrv = new EncryptService();
        _configSrv = new ConfigService();
        _bpmClientSrv = new BPMClientService();
        _logSrv = new LogService();
        _msgSrv = new MsgService();
        _frmSrv = new FRM014Service(_dbSrv);
        _processSrv = new ProcessService();
    }
    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form014Data>();
        var result = new FRM014DestinationUser();
        var bpStation = GetBPstation();

        switch (bpStation)
        {
            case "D":
            case "A":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.DestinationUserE = _frmSrv.GetAllUsersInStationE(formData);
                break;
            case "E":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.DestinationUserE = _frmSrv.GetAllUsersInStationE(formData);
                break;

            default:
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.DestinationUserE = _frmSrv.GetAllUsersInStationE(formData);
                break;
        }

        return result;
    }

    //public object ddlJobTypeChange(HttpContext context)//職務類別傳值給內部職稱sql
    //{
    //    var yzReq = new YZRequest(context);
    //    var formData = yzReq.GetFromPostData<Form014Data>(); // 假設你需要Form014Data
    //    var CoCode = yzReq.GetString("CoCode"); // 取得CoCode參數
    //    var cacheName = yzReq.GetString("cacheName", ""); // 可選的cacheName參數
    //    var val = yzReq.GetString("newcocode"); // 取得newcocode參數

    //    return _frmSrv.GetUseJobTypeToDutytype(CoCode, val); // 調用服務以根據CoCode和val獲取數據
    //}
    public object GetAcEmp(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cocode = yz.GetString("CoCode");
        //var DutyNo = yz.GetString("DutyNo");
        var jobTypeChangeVal = yz.GetString("JobTypeChangeVal"); // 接收 JobTypeChangeVal


        var uc = new UserControl();
        var ucAtcSelectEmp = uc.LoadControl("~/YZSoft/forms/CommonUILibrary/eform014/UcAtcSelectEmp.ascx");//載入對應的控件
        var ucType = ucAtcSelectEmp.GetType();//取得對應控件的型態
        var html = string.Empty;

        ucType.GetProperty("CoCode").SetValue(ucAtcSelectEmp, cocode, null);//設定控件的屬性
                                                                            // 設定 JobTypeChangeVal 屬性
        ucType.GetProperty("DutyNo").SetValue(ucAtcSelectEmp, jobTypeChangeVal, null);
        ucAtcSelectEmp.DataBind();//控件綁定

        using (var myTextWriter = new StringWriter(new StringBuilder()))
        using (var myWriter = new HtmlTextWriter(myTextWriter))
        {
            ucAtcSelectEmp.RenderControl(myWriter);//輸出控件html格式
            html = myTextWriter.ToString();
        }

        return html;
    }
    public object FinishHandle(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form014Data>();
        var result = new FRM014DestinationUser();
        result.DestinationFinish=_frmSrv.SetDataStationFinish(formData);

        return result;
    }    

}

