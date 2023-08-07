using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Services;

/// <summary>
/// FRMPRGService 的摘要描述
/// </summary>
public class FRMPRGService : TriggerEvent
{
    private readonly ILogService _logSrv;
    private readonly IDbService _dbSrv;

    public FRMPRGService()
    {
        _logSrv = new LogService();
        _dbSrv = new DbService();
    }
    public FRMPRGService(IDbService dbSrv)
    {
        _logSrv = new LogService();
        _dbSrv = dbSrv;
    }
    public FRMPRGService(IDbService dbSrv, ILogService logSrv)
    {
        _logSrv = logSrv;
        _dbSrv = dbSrv;
    }

    /// <summary>
    /// 退件ERP資料異動處置
    /// </summary>
    /// <param name="cocode">公司別</param>
    /// <param name="forminstid">單號</param>
    /// <param name="isToApply">是否退回申請人</param>
    public bool RecedeTransaction(PRGRecedeTXNModel model)
    {
        var sqlParams = new
        {
            COCODE = model.CoCode,
            REQ_SERINO = model.Forminstid,
        };
        try
        {
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, model.CoCode))
            {
                ee.BeginTransaction();

                if (model.IsToApply) ee.Execute(" UPDATE DPU151 SET ASSET_YN = 'N' WHERE COCODE=:COCODE AND REQ_SERINO=:REQ_SERINO ", sqlParams);
                ee.Execute(String.Format(" UPDATE DPU151 SET STATUS = '{0}' , SIGN_EMPNO = NULL WHERE COCODE=:COCODE AND REQ_SERINO=:REQ_SERINO ", ERPStatus.Reject), sqlParams);
                ee.Execute(String.Format(" UPDATE DPU152 SET STATUS = '{0}' WHERE COCODE=:COCODE AND REQ_SERINO=:REQ_SERINO ", ERPStatus.Reject), sqlParams);

                ee.Commit();
            }
            return true;
        }
        catch (Exception ex)
        {
            _logSrv.Log(LogLevel.Warning, ex, string.Format("退件ERP資料異動處置失敗,{0}", JsonConvert.SerializeObject(model)));
        }
        return false;
    }

    public override void AfterFormDelete(int taskID)
    {
        UpdateDPUStatus(taskID, ERPStatus.Reject);
    }

    public void UpdateDPUStatus(int taskID, string status)
    {
        var cocode = string.Empty;
        var forminstid = string.Empty;
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMDBConnString))
        {
            var data = ee.Query<APP_EFORM_COMMON>("select * from TOPCO_BPM.dbo.APP_EFORM_COMMON where TaskID =@TaskID", new { TaskID = taskID });

            cocode = data.FirstOrDefault().Cocode;
            forminstid = data.FirstOrDefault().FormInstID;
        }

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {
            var sqlParams = new
            {
                status = status,
                cocode = cocode,
                forminstid = forminstid,
            };

            ee.BeginTransaction();

            ee.Execute("update DPU151 set STATUS =:status where cocode =:cocode and req_serino =:forminstid", sqlParams);
            ee.Execute("update DPU152 set STATUS =:status where cocode =:cocode and req_serino =:forminstid", sqlParams);

            ee.Commit();
        }
    }
}