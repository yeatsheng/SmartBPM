<%@ WebHandler Language="C#" Class="eFormInternalClass" %>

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
using Topco.Utility.Services;
using System.Data;

public class eFormInternalClass : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly IEncryptService _encryptSrv;
    private readonly IConfigService _configSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private readonly ILogService _logSrv;
    private readonly FRMInternalClassService _frmSrv;

    public eFormInternalClass()
    {
        _dbSrv = new DbService();
        _encryptSrv = new EncryptService();
        _configSrv = new ConfigService();
        _bpmClientSrv = new BPMClientService();
        _logSrv = new LogService();
        _frmSrv = new FRMInternalClassService(_dbSrv);

    }
    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<FormInternalClassData>();
        var result = new FRMInternalClassDestinationUser();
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

    public string GetClass(HttpContext context)
    {
        var ClassID = context.Request.QueryString["ClassID"];
        DataTable dt = new DataTable();
        dt = _frmSrv.GetClassInfo(ClassID);
        string tResult = "";

        if (dt.Rows.Count > 0)
        {
            for (int i = 0; i < dt.Rows.Count; i++)
            {
                if (i != dt.Rows.Count - 1)
                    tResult += dt.Rows[i]["ClassContent"].ToString().Trim() + "Φ" + dt.Rows[i]["ClassTime"].ToString().Trim() + "Φ" + dt.Rows[i]["ClassLimit"].ToString().Trim() + "§";
                else
                    tResult += dt.Rows[i]["ClassContent"].ToString().Trim() + "Φ" + dt.Rows[i]["ClassTime"].ToString().Trim() + "Φ" + dt.Rows[i]["ClassLimit"].ToString().Trim();
            }
        }
        return tResult;
    }
    public string CheckRegisterLimitClass(HttpContext context)
    {
        var ClassID = context.Request.QueryString["ClassID"];
        DataTable dt = new DataTable();
        dt = _frmSrv.CheckRegisterLimitClass(ClassID);
        string tResult = dt.Rows[0]["IsLimit"].ToString().Trim();
        return tResult;
    }
    public string RefreshRegisterInfo(HttpContext context)
    {
        var ClassID = context.Request.QueryString["ClassID"];
        var empNo = context.Request.QueryString["empNo"];
        DataTable dt = new DataTable();
        dt = _frmSrv.RefreshRegisterInfo(ClassID, empNo);
        return "";
    }
}