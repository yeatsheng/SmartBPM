<%@ WebHandler Language="C#" Class="eForm055" %>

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

public class eForm055 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly IEncryptService _encryptSrv;
    private readonly IConfigService _configSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private readonly ILogService _logSrv;
    private readonly FRM055Service _frmSrv;

    public eForm055()
    {
        _dbSrv = new DbService();
        _encryptSrv = new EncryptService();
        _configSrv = new ConfigService();
        _bpmClientSrv = new BPMClientService();
        _logSrv = new LogService();
        _frmSrv = new FRM055Service(_dbSrv);
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form055Data>();
        var cocode = formData.FRM055.CoCode;
        var updateResult = new UpdateResult();
        //更新到考核資料表dmb005
        using (var ee = _frmSrv.GetExecutionEngineByCococde(cocode))
        {
            ee.BeginTransaction();
            try
            {
                UpdateDMB005(ee, formData);
                ee.Commit();
            }
            catch (Exception ex)
            {
                ee.Rollback();
                _logSrv.Log(LogLevel.Warning, string.Format("FRM055 Update DMB005 Failed; ex= {0}", ex));
                updateResult.updateDMB005Result = false;
            }
            updateResult.updateDMB005Result = true;
        }
        //更新到考核作業平台表單狀態對照表
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EIPDBConnString))
        {
            ee.BeginTransaction();
            try
            {
                FiledFormStatus(ee, formData);
                ee.Commit();
            }
            catch (Exception ex)
            {
                ee.Rollback();
                _logSrv.Log(LogLevel.Warning, string.Format("FRM055 Filed Failed; ex= {0}", ex));
                updateResult.updateFiledFormStatusResult = false;
            }
            updateResult.updateFiledFormStatusResult = true;
        }
        return updateResult;
    }
    public object DoTemporarySave(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form055Data>();
        var cocode = formData.FRM055.CoCode;
        var updateResult = new UpdateResult();
        //更新到考核資料表dmb005
        using (var ee = _frmSrv.GetExecutionEngineByCococde(cocode))
        {
            ee.BeginTransaction();
            try
            {
                UpdateDMB005(ee, formData);
                ee.Commit();
            }
            catch (Exception ex)
            {
                ee.Rollback();
                _logSrv.Log(LogLevel.Warning, string.Format("FRM055 Update DMB005 Failed; ex= {0}", ex));
                updateResult.updateDMB005Result = false;
            }
            updateResult.updateDMB005Result = true;
        }
        return updateResult;
    }
    private void UpdateDMB005(IExecutionEngine ee, Form055Data formData)
    {
        foreach (var detail in formData.FRM055_D1)
        {
            var leaderRank = Convert.ToInt16(detail.LeaderRank);
            var sql = @"update dmb005 set highmgr" + leaderRank.ToString("00") + " = :score, h_memo" + leaderRank.ToString() + " = :remark, last_high = :score, a_last_updated = :suvisor, A_LAST_UPDATEDTIME = sysdate, a_serino = :doc_no, xuser = :suvisor, xdate = :xdate, xtime = :xtime where year = :year and helf = :helf and empno = :empno";
            var sqlParams = new
            {
                year = formData.FRM055.Year,
                helf = formData.FRM055.Helf,
                empno = detail.EmpNo,
                score = detail.Score.Length > 0 ? formData.FRM055.LeaderNo + "-" + detail.Score : null,
                remark = detail.Remark.Length > 0 ? formData.FRM055.LeaderNo + "-" + detail.Remark : null,
                doc_no = formData.APP_EFORM_COMMON.FormInstID,
                suvisor = formData.FRM055.LeaderNo,
                xdate = DateTime.Now.ToString("yyyyMMdd"),
                xtime = DateTime.Now.ToString("HH:mm:ss")

            };
            ee.Execute(sql, sqlParams);
            _logSrv.Log(LogLevel.Information, string.Format("FRM055 Update DMB005; SQL= {0}, PARAMS= {1}", sql, sqlParams));
        }
    }
    private void FiledFormStatus(IExecutionEngine ee, Form055Data formData)
    {
        var sql = @"update EVALUATION_FORMID_MAPPING set Status = 'P', FormInstID = @FormInstID where BatchName = 'eform055Batch' and Cocode = @Cocode and EmpNo = @EmpNo  and Obj_year = @Obj_year and Obj_ver = @Obj_ver";
        var sqlParams = new
        {
            Cocode = formData.FRM055.CoCode,
            EmpNo = formData.FRM055.LeaderNo,
            FormInstID = formData.APP_EFORM_COMMON.FormInstID,
            Obj_year = formData.FRM055.Year,
            Obj_ver = formData.FRM055.Helf
        };
        ee.Execute(sql, sqlParams);
        _logSrv.Log(LogLevel.Information, string.Format("FRM055 Update EVALUATION_FORMID_MAPPING; SQL= {0}, PARAMS= {1}", sql, sqlParams));

    }
}
public class UpdateResult
{
    public bool updateDMB005Result { get; set; }
    public bool updateFiledFormStatusResult { get; set; }
}
