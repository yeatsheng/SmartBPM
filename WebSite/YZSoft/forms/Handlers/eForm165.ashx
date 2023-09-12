<%@ WebHandler Language="C#" Class="eForm165" %>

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

public class eForm165 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly IEncryptService _encryptSrv;
    private readonly IConfigService _configSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private readonly ILogService _logSrv;
    private readonly FRM165Service _frmSrv;

    public eForm165()
    {
        _dbSrv = new DbService();
        _encryptSrv = new EncryptService();
        _configSrv = new ConfigService();
        _bpmClientSrv = new BPMClientService();
        _logSrv = new LogService();
        _frmSrv = new FRM165Service(_dbSrv);
    }
    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form165Data>();
        var result = new FRM165DestinationUser();
        result.LegalIPR = _frmSrv.GetBPRoleUserId(formData.APP_EFORM_COMMON.Cocode, "Legal_IPR");

        var bpStation = GetBPstation();
        result.BpStation = bpStation;
        switch (bpStation)
        {
            case "":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.DestinationUserH = _frmSrv.GetAllUsersInStationH(formData);;
                break;
            default:
                break;
        }
        //送出表單時每列給專利系統編號 先select後update
        if (bpStation == "")
        {
            var patentNo = DateTime.Now.ToString("yyyy") + _frmSrv.GetPatentNumber(formData.APP_EFORM_COMMON.Cocode).ToString().PadLeft(4, '0');
            result.IPR_ID = patentNo;
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EIPDBConnString))
            {
                ee.BeginTransaction();
                try
                {
                    _frmSrv.UpdatePatentNumber(ee, formData.APP_EFORM_COMMON.Cocode);
                    ee.Commit();
                }
                catch (Exception ex)
                {
                    ee.Rollback();
                    _logSrv.Log(LogLevel.Warning, string.Format("FRM165 Filed Failed; ex= {0}", ex));
                }
            }
        }

        return result;
    }
}
