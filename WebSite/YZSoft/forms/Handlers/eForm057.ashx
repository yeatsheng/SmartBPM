<%@ WebHandler Language="C#" Class="eForm057" %>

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

public class eForm057 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly IEncryptService _encryptSrv;
    private readonly IConfigService _configSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private readonly ILogService _logSrv;
    private readonly FRM057Service _frmSrv;

    public eForm057()
    {
        _dbSrv = new DbService();
        _encryptSrv = new EncryptService();
        _configSrv = new ConfigService();
        _bpmClientSrv = new BPMClientService();
        _logSrv = new LogService();
        _frmSrv = new FRM057Service(_dbSrv);
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form057Data>();
        var cocode = formData.FRM057.CoCode;
        var updateResult = new eform057UpdateResult();
        var formStatus = formData.FRM057.DestinationUserA.Split(';').Last() == LoginUser.UserID ? "P" : "N";
        //更新到考核資料表dmb005
        using (var ee = _frmSrv.GetExecutionEngineByCococde(cocode))
        {
            ee.BeginTransaction();
            try
            {
                UpdateDMB005(ee, formData, formStatus);
                ee.Commit();
            }
            catch (Exception ex)
            {
                ee.Rollback();
                _logSrv.Log(LogLevel.Warning, string.Format("FRM057 Update DMB005 Failed; ex= {0}", ex));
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
                UpdateFormStatus(ee, formData, formStatus);
                ee.Commit();
            }
            catch (Exception ex)
            {
                ee.Rollback();
                _logSrv.Log(LogLevel.Warning, string.Format("FRM057 Filed Failed; ex= {0}", ex));
                updateResult.updateFiledFormStatusResult = false;
            }
            updateResult.updateFiledFormStatusResult = true;
        }
        return updateResult;
    }
    public object DoTemporarySave(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form057Data>();
        var cocode = formData.FRM057.CoCode;
        var updateResult = new eform057UpdateResult();
        //更新到考核資料表dmb005
        using (var ee = _frmSrv.GetExecutionEngineByCococde(cocode))
        {
            ee.BeginTransaction();
            try
            {
                UpdateDMB005(ee, formData, "N");
                ee.Commit();
            }
            catch (Exception ex)
            {
                ee.Rollback();
                _logSrv.Log(LogLevel.Warning, string.Format("FRM057 Update DMB005 Failed; ex= {0}", ex));
                updateResult.updateDMB005Result = false;
            }
            updateResult.updateDMB005Result = true;
        }
        return updateResult;
    }
    private void UpdateDMB005(IExecutionEngine ee, Form057Data formData, string status)
    {
        foreach (var detail in formData.FRM057_D1)
        {
            var leaderRank = Convert.ToInt16(detail.Doc_seq);
            var sql = @"update dmb005 set signuser" + leaderRank.ToString("00") + " = :score, v_memo" + leaderRank.ToString() + " = :remark, last_sign = :score, v_status = :status, v_last_updated = :suvisor, v_last_updatedtime = sysdate, v_serino = :doc_no, xuser = :suvisor, xdate = :xdate, xtime = :xtime where year = :year and helf = :helf and empno = :empno";
            var sqlParams = new
            {
                year = formData.FRM057.Obj_year,
                helf = formData.FRM057.Obj_ver,
                empno = formData.FRM057.EmpNo,
                score = detail.Score.Length > 0 ? detail.Signuser + "-" + detail.Score : null,
                remark = detail.Comment,
                doc_no = formData.APP_EFORM_COMMON.FormInstID,
                suvisor = detail.Signuser,
                xdate = DateTime.Now.ToString("yyyyMMdd"),
                xtime = DateTime.Now.ToString("HH:mm:ss"),
                status = status
            };
            _logSrv.Log(LogLevel.Information, string.Format("FRM057 Update DMB005; SQL= {0}, PARAMS= {1}", sql, sqlParams));
            ee.Execute(sql, sqlParams);
        }
    }
    private void UpdateFormStatus(IExecutionEngine ee, Form057Data formData, string status)
    {
        var sql = @"update EVALUATION_FORMID_MAPPING set Status = @status, FormInstID = @FormInstID where BatchName = 'eform057Batch' and Cocode = @Cocode and EmpNo = @EmpNo  and Obj_year = @Obj_year and Obj_ver = @Obj_ver";
        var sqlParams = new
        {
            Cocode = formData.FRM057.CoCode,
            EmpNo = formData.FRM057.EmpNo,
            FormInstID = formData.APP_EFORM_COMMON.FormInstID,
            Obj_year = formData.FRM057.Obj_year,
            Obj_ver = formData.FRM057.Obj_ver,
            status = status
        };
        ee.Execute(sql, sqlParams);
        _logSrv.Log(LogLevel.Information, string.Format("FRM057 Update EVALUATION_FORMID_MAPPING; SQL= {0}, PARAMS= {1}", sql, sqlParams));

    }
}
class eform057UpdateResult
{
    public bool updateDMB005Result { get; set; }
    public bool updateFiledFormStatusResult { get; set; }
}
