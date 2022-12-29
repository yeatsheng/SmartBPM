using BPM.Client;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;
using Topco.Utility.Services.Models;

/// <summary>
/// FRM062Service 的摘要描述
/// </summary>
public class FRM062Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly CommonService _commonSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private const string FORM_ID = "062";
    public FRM062Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
        _commonSrv = new CommonService();
        _bpmClientSrv = new BPMClientService();
    }
    public string GetForm(string taskid)
    {
        var model = new List<FormInfoModel>().AsEnumerable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"SELECT A.CoCode, B.AttachList Forminstid FROM
                      (
                     SELECT CoCode, [AttachList] = CONVERT(xml,'<root><v>' + REPLACE([AttachList], ';', '</v><v>') + '</v></root>') FROM FRM062 where TaskID=@taskid
                     ) A OUTER APPLY
                     (
                     SELECT AttachList = N.v.value('.', 'varchar(100)') FROM A.[AttachList].nodes('/root/v') N(v)
                     ) B");
            var sqlParams = new { taskid = taskid };
            model = ee.Query<FormInfoModel>(sql, sqlParams);
        }
      
        using (var conn = _bpmClientSrv.GetConnection())
        {
            var result = _commonSrv.GetFormInfo(conn, model);
            var strJson = JsonConvert.SerializeObject(result);
            return strJson;
        }
    }
}