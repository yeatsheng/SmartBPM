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

    public object DoTransactionTempSave(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form038Data>();
        var result = new FRM038DestinationUser();
        var bpStation = GetBPstation();
        var cocode = formData.FRM038.Cocode;
        result.BpStation = bpStation;
        var updateResult = new UpdateResult();

        return result;
    }
    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form038Data>();
        var result = new FRM038DestinationUser();
        var bpStation = GetBPstation();
        var cocode = formData.FRM038.Cocode;
        result.BpStation = bpStation;
        var updateResult = new UpdateResult();

        //送出
        //1. 存入dbg611 dbg612(先刪除後新增)
        if (bpStation == "A" || bpStation == "")
        {
            using (var ee = _frmSrv.GetExecutionEngineByCococde(cocode))
            {
                ee.BeginTransaction();
                try
                {
                    DeleteDBG(ee, formData);
                    InsertDBG(ee, formData);
                    UpdateDMB005_StartDate(ee, formData);
                    ee.Commit();
                }
                catch (Exception ex)
                {
                    ee.Rollback();
                    _logSrv.Log(LogLevel.Warning, string.Format("FRM038 Update DBG Failed; ex= {0}", ex));
                    updateResult.updateDBGResult = false;
                }
                updateResult.updateDBGResult = true;
            }
            //抓所有foodchain主管
            result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
        }

        //發起人歸檔
        //1. 更新dbg611 & dbg612 Status
        if (bpStation == "FINISH")
        {
            using (var ee = _frmSrv.GetExecutionEngineByCococde(cocode))
            {
                ee.BeginTransaction();
                try
                {
                    UpdateDBG(ee, formData);
                    UpdateDMB005_Status(ee, formData);
                    ee.Commit();
                }
                catch (Exception ex)
                {
                    ee.Rollback();
                    _logSrv.Log(LogLevel.Warning, string.Format("FRM038 Update DBG Failed; ex= {0}", ex));
                    updateResult.updateDBGResult = false;
                }
                updateResult.updateDBGResult = true;
            }
        }
        //2. 更新到考核作業平台表單狀態對照表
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
                _logSrv.Log(LogLevel.Warning, string.Format("FRM038 Filed Failed; ex= {0}", ex));
                updateResult.updateFiledFormStatusResult = false;
            }
            updateResult.updateFiledFormStatusResult = true;
        }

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
    public object GetSentMBO(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var cocode = yzReq.GetString("cocode");
        var obj_no = yzReq.GetString("obj_no");
        var result = _frmSrv.GetSentMBOItemsFromDbg(cocode, obj_no);

        return result;
    }
    public object GetKPIOptions(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var cocode = yzReq.GetString("cocode");
        var result = _frmSrv.GetKPIOptions(cocode);

        return result;
    }
    /// <summary>
    /// 清空該obj_no底下所有dbg611 & 612資料
    /// </summary>
    /// <param name="ee"></param>
    /// <param name="formData"></param>
    private void DeleteDBG(IExecutionEngine ee, Form038Data formData)
    {
        var objYear = formData.FRM038.Obj_year;
        var objVer = formData.FRM038.Obj_ver;
        var objNo = formData.FRM038.Obj_no;
        var empno = formData.APP_EFORM_COMMON.ApplyEmpNo;

        var sql = @"delete from dbg611 where obj_year = :obj_year and obj_ver = :obj_ver and obj_no = :obj_no and empno = :empno";
        var sqlParams = new
        {
            obj_year = objYear,
            obj_ver = objVer,
            obj_no = objNo,
            empno = empno
        };
        ee.Execute(sql, sqlParams);
        _logSrv.Log(LogLevel.Information, string.Format("FRM038 delete DBG611; SQL= {0}, PARAMS= {1}", sql, sqlParams));

        sql = @"delete from dbg612 where obj_no = :obj_no and empno = :empno";
        ee.Execute(sql, sqlParams);
        _logSrv.Log(LogLevel.Information, string.Format("FRM038 delete DBG612; SQL= {0}, PARAMS= {1}", sql, sqlParams));
    }
    /// <summary>
    /// 新增表單所填寫MBO項目到dbg611 & dbg612
    /// </summary>
    /// <param name="ee"></param>
    /// <param name="formData"></param>
    private void InsertDBG(IExecutionEngine ee, Form038Data formData)
    {
        var objYear = formData.FRM038.Obj_year;
        var objVer = formData.FRM038.Obj_ver;
        var objNo = formData.FRM038.Obj_no;
        var empno = formData.APP_EFORM_COMMON.ApplyEmpNo;
        var cocode = formData.FRM038.Cocode;

        var sql = @"insert into dbg611 values (:obj_no, :doc_date, :obj_year, :obj_ver, :cocode, :empno, :empnamec, null, :deptno, :deptabbv, null, :t_weight, :wt_face1, :wt_face2, :future, :serino, :status, :xuser, :xdate, :xtime)";
        var sqlParams = new
        {
            obj_no = objNo,
            doc_date = formData.APP_EFORM_COMMON.ApplyDate.ToString("yyyyMMdd"),
            obj_year = objYear,
            obj_ver = objVer,
            cocode = cocode,
            empno = empno,
            empnamec = formData.APP_EFORM_COMMON.ApplyEmpName,
            deptno = formData.APP_EFORM_COMMON.ApplyDeptNO,
            deptabbv = formData.APP_EFORM_COMMON.ApplyDeptName,
            t_weight = formData.FRM038.T_weight,
            wt_face1 = formData.FRM038.Wt_face1,
            wt_face2 = formData.FRM038.Wt_face2,
            future = formData.FRM038.Future,
            serino = formData.APP_EFORM_COMMON.FormInstID,
            status = "N",
            xuser = empno,
            xdate = DateTime.Now.ToString("yyyyMMdd"),
            xtime = DateTime.Now.ToString("HH:mm:ss")
        };
        ee.Execute(sql, sqlParams);
        _logSrv.Log(LogLevel.Information, string.Format("FRM038 add DBG611; SQL= {0}, PARAMS= {1}", sql, sqlParams));

        foreach (var detail in formData.FRM038_D1)
        {
            sql = @"insert into dbg612 values (:obj_no, :doc_seq, :face, :obj_des, :kpi_no, :kpi_des, :obj_type, :cal_type, :s_weight, :standa_a, :standa_b, :standa_c, :plan_memo, :cocode, :empno, :deptno, :serino, :status, :xuser, :xdate, :xtime)";
            var sqlParams612 = new
            {
                obj_no = objNo,
                doc_seq = detail.Doc_seq,
                face = detail.Face,
                obj_des = detail.Obj_des,
                kpi_no = detail.KPI_no,
                kpi_des = detail.KPI_des,
                obj_type = detail.obj_type,
                cal_type = detail.cal_type,
                s_weight = detail.s_weight,
                standa_a = detail.standa_a,
                standa_b = detail.standa_b,
                standa_c = detail.standa_c,
                plan_memo = detail.plan_memo,
                cocode = cocode,
                empno = empno,
                deptno = formData.APP_EFORM_COMMON.ApplyDeptNO,
                serino = formData.APP_EFORM_COMMON.FormInstID,
                status = "N",
                xuser = empno,
                xdate = DateTime.Now.ToString("yyyyMMdd"),
                xtime = DateTime.Now.ToString("HH:mm:ss")
            };
            ee.Execute(sql, sqlParams612);
            _logSrv.Log(LogLevel.Information, string.Format("FRM038 add DBG612; SQL= {0}, PARAMS= {1}", sql, sqlParams612));
        }
    }
    /// <summary>
    /// 更新dbg611跟dbg612的Status為P(歸檔)
    /// </summary>
    /// <param name="ee"></param>
    /// <param name="formData"></param>
    private void UpdateDBG(IExecutionEngine ee, Form038Data formData)
    {
        var objYear = formData.FRM038.Obj_year;
        var objVer = formData.FRM038.Obj_ver;
        var objNo = formData.FRM038.Obj_no;

        var sql = @"update dbg611 set status = 'P', xdate = to_char(sysdate, 'yyyyMMdd'), xtime = to_char(sysdate, 'hh24:mi:ss') where obj_year = :obj_year and obj_ver = :obj_ver and obj_no = :obj_no";
        var sqlParams = new
        {
            obj_year = objYear,
            obj_ver = objVer,
            obj_no = objNo
        };
        ee.Execute(sql, sqlParams);
        _logSrv.Log(LogLevel.Information, string.Format("FRM038 update DBG611; SQL= {0}, PARAMS= {1}", sql, sqlParams));

        sql = @"update dbg612 set status = 'P', xdate = to_char(sysdate, 'yyyyMMdd'), xtime = to_char(sysdate, 'hh24:mi:ss') where obj_no = :obj_no";
        ee.Execute(sql, sqlParams);
        _logSrv.Log(LogLevel.Information, string.Format("FRM038 update DBG612; SQL= {0}, PARAMS= {1}", sql, sqlParams));
    }
    /// <summary>
    /// 更新dmb005的發送時間
    /// </summary>
    /// <param name="ee"></param>
    /// <param name="formData"></param>
    private void UpdateDMB005_StartDate(IExecutionEngine ee, Form038Data formData)
    {
        var objYear = formData.FRM038.Obj_year;
        var objVer = formData.FRM038.Obj_ver;
        var objNo = formData.FRM038.Obj_no;
        var empno = formData.APP_EFORM_COMMON.ApplyEmpNo;

        var sql = @"update dmb005 set start_date = sysdate where year = :obj_year and helf = :obj_ver and obj_no = :obj_no and empno = :empno ";
        var sqlParams = new
        {
            obj_year = objYear,
            obj_ver = objVer,
            obj_no = objNo,
            empno = empno
        };
        ee.Execute(sql, sqlParams);
        _logSrv.Log(LogLevel.Information, string.Format("FRM038 update DMB005; SQL= {0}, PARAMS= {1}", sql, sqlParams));
    }
    /// <summary>
    /// 歸檔考核平台對照檔
    /// </summary>
    /// <param name="ee"></param>
    /// <param name="formData"></param>
    private void FiledFormStatus(IExecutionEngine ee, Form038Data formData)
    {
        var sql = @"update EVALUATION_FORMID_MAPPING set Status = 'P', FormInstID = @FormInstID where BatchName = 'eform038Batch' and Cocode = @Cocode and EmpNo = @EmpNo and Obj_year = @Obj_year and Obj_ver = @Obj_ver";
        var sqlParams = new
        {
            Cocode = formData.FRM038.Cocode,
            EmpNo = formData.APP_EFORM_COMMON.ApplyEmpNo,
            FormInstID = formData.APP_EFORM_COMMON.FormInstID,
            Obj_year = formData.FRM038.Obj_year,
            Obj_ver = formData.FRM038.Obj_ver
        };
        ee.Execute(sql, sqlParams);
        _logSrv.Log(LogLevel.Information, string.Format("FRM038 Update EVALUATION_FORMID_MAPPING; SQL= {0}, PARAMS= {1}", sql, sqlParams));
    }
    /// <summary>
    /// 歸檔更新dmb005表單狀態
    /// </summary>
    /// <param name="ee"></param>
    /// <param name="formData"></param>
    private void UpdateDMB005_Status(IExecutionEngine ee, Form038Data formData)
    {
        var objYear = formData.FRM038.Obj_year;
        var objVer = formData.FRM038.Obj_ver;
        var objNo = formData.FRM038.Obj_no;
        var empno = formData.APP_EFORM_COMMON.ApplyEmpNo;

        var sql = @"update dmb005 set status = 'P' where year = :obj_year and helf = :obj_ver and obj_no = :obj_no and empno = :empno ";
        var sqlParams = new
        {
            obj_year = objYear,
            obj_ver = objVer,
            obj_no = objNo,
            empno = empno
        };
        ee.Execute(sql, sqlParams);
        _logSrv.Log(LogLevel.Information, string.Format("FRM038 update DMB005; SQL= {0}, PARAMS= {1}", sql, sqlParams));
    }
}

public class UpdateResult
{
    public bool updateDBGResult { get; set; }
    public bool updateFiledFormStatusResult { get; set; }
}