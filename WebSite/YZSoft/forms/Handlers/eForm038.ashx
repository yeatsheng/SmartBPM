<%@ WebHandler Language="C#" Class="eForm038" %>

using System;
using System.Web;
using Topco.DAL.Services.DB;
using System.Collections.Generic;
using Newtonsoft.Json;
using Topco.DAL.Services.Encrypt;
using System.Linq;
using System.Text;
using Topco.DAL;
using Topco.Utility.Services;

public class eForm038 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly IEncryptService _encryptSrv;
    private readonly IConfigService _configSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private readonly ILogService _logSrv;
    private readonly FRM038Service _frmSrv;
    private readonly IMsgService _msgSrv;
    private readonly ProcessService _processSrv;

    public eForm038()
    {
        _dbSrv = new DbService();
        _encryptSrv = new EncryptService();
        _configSrv = new ConfigService();
        _bpmClientSrv = new BPMClientService();
        _logSrv = new LogService();
        _frmSrv = new FRM038Service(_dbSrv);
        _msgSrv = new MsgService();
        _processSrv = new ProcessService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form038Data>();
        var result = new FRM038DestinationUser();
        var bpStation = GetBPstation();
        result.BpStation = bpStation;

        //result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);

        return result;
    }
    public object GetDefaultMBO(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var cocode = yzReq.GetString("cocode");
        var obj_year = yzReq.GetString("obj_year");
        var obj_ver = yzReq.GetString("obj_ver");
        var role_no = yzReq.GetString("role_no");
        var result = _frmSrv.GetDefaultMBOItems(cocode, obj_year, obj_ver, role_no);

        return result;
    }
    public object GetKPIOptions(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var cocode = yzReq.GetString("cocode");
        var result = _frmSrv.GetKPIOptions(cocode);

        return result;
    }
}
