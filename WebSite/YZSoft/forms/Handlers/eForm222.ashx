<%@ WebHandler Language="C#" Class="eForm222" %>

using System;
using System.Web;
using Topco.DAL.Services.DB;
using System.Collections.Generic;
using Newtonsoft.Json;
using Topco.DAL.Services.Encrypt;
using System.Linq;
using System.Text;
using Topco.DAL;
using System.Text;
using System.IO;
using System.Web.UI;
using System.Web.SessionState;
using System.Collections.Generic;
using System.Linq;
using Topco.DAL.Services.DB;
using System.Data;
using Topco.Utility.Services;

public class eForm222 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly IEncryptService _encryptSrv;
    private readonly IConfigService _configSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private readonly ILogService _logSrv;
    private readonly FRM222Service _frmSrv;

    public eForm222()
    {
        _dbSrv = new DbService();
        _encryptSrv = new EncryptService();
        _configSrv = new ConfigService();
        _bpmClientSrv = new BPMClientService();
        _logSrv = new LogService();
        _frmSrv = new FRM222Service(_dbSrv);

    }
    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form222Data>();
        var result = new FRM222DestinationUser();
        var bpStation = GetBPstation();
        switch (bpStation)
        {
            case "":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                break;
            case "B":
                break;
            case "C":
                break;
            case "D":
                break;
            case "Finish":
                break;
            default:
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                break;
        }
        return result;
    }


    #region UI Data

    /// <summary>
    /// 取得實際的到職日期SQL語法
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public DataTable GetActuallyHireDate(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<ActuallyHireDateData>();
        DataTable dt = new DataTable();
        dt = _frmSrv.GetActuallyHireDate(formData.CoCode, formData.ApplyEmpNo);
        return dt;
    }
    public DataTable GetRecordInfo(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        DataTable dt = new DataTable();
        dt = _frmSrv.GetRecordInfo();
        return dt;
    }
    #endregion
}
