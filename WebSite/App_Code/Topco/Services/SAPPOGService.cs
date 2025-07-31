using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Security;
using System.Text;
using System.Threading.Tasks;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Services;

/// <summary>
/// BPM FlowPool GUID 模型
/// </summary>
public class BPMFlowPoolGUID
{
    public string GUID { get; set; }
}
/// <summary>
/// SAP POG (採購單) 相關服務
/// </summary>
public class SAPPOGService
{
    private readonly ILogService _logSrv;
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;


    public SAPPOGService()
    {
        _logSrv = new LogService();
        _dbSrv = new DbService();
        _procSrv = new ProcessService();
    }
    public SAPPOGService(IDbService dbSrv)
    {
        _logSrv = new LogService();
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }
    public SAPPOGService(IDbService dbSrv, ILogService logSrv)
    {
        _logSrv = logSrv;
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }

    /// <summary>
    /// 取得採購單主檔資料
    /// </summary>
    /// <param name="cocode">公司別</param>
    /// <param name="docType">文件類型</param>
    /// <param name="forminstid">表單實例ID</param>
    /// <param name="taskid">任務ID</param>
    /// <returns>採購單主檔資料</returns>
    public ZMMT0003 GetMasterData(string cocode, string docType, string forminstid, string taskid)
    {
        var sql = @"
            SELECT GUID, EBELN, ZVERSION, BSART, BATXT, 
                   CONVERT(VARCHAR, BEDAT, 120) as BEDAT, 
                   LIFNR, NAME_ORG1, BUKRS, EKORG, EKGRP, EKNAM, 
                   WAERS, ZTERM, VTEXT, ZTERM_MARK, WKURS, NETWR, ZTAX, ZNETWRIT, INCO1, INCO2_L, ZINCO_MARK, 
                   ZWELS, ZWELS_DSC, 
                   CONVERT(VARCHAR, Z_DATE, 120) as Z_DATE, 
                   ZCHANGE_DES, ZOPINION, ERNAM, CRNAM, 
                   CONVERT(VARCHAR, CRDAT, 120) as CRDAT, 
                   CRTIM
            FROM TOPCO_SAP..ZMMT0003
            WHERE GUID = @GUID AND EBELN = @forminstid
        ";

        var sqlParams = new
        {
            GUID = GetGUIDByTaskID(taskid),
            forminstid = forminstid
        };

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var result = ee.Query<ZMMT0003>(sql, sqlParams);

            if (result.Any()) return result.FirstOrDefault();
        }
        return new ZMMT0003();
    }

    /// <summary>
    /// 根據 TaskID 取得 GUID
    /// </summary>
    /// <param name="taskid">任務ID</param>
    /// <returns>GUID 字串，若未找到則返回空字串</returns>
    public string GetGUIDByTaskID(string taskid)
    {
        if (string.IsNullOrEmpty(taskid))
            return string.Empty;

        BPMFlowPoolGUID result = null;
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = "SELECT GUID FROM TOPCO_SAP..BPM_FlowPool WHERE TaskID = @TaskID";
            var sqlParams = new
            {
                TaskID = taskid
            };

            result = ee.Query<BPMFlowPoolGUID>(sql, sqlParams).FirstOrDefault();
        }

        if (result == null) return string.Empty;

        return result.GUID ?? string.Empty;
    }

    /// <summary>
    /// 取得採購單明細資料
    /// </summary>
    /// <param name="cocode">公司別</param>
    /// <param name="docType">文件類型</param>
    /// <param name="forminstid">表單實例ID</param>
    /// <param name="taskid">任務ID</param>
    /// <returns>採購單明細資料清單</returns>
    public List<ZMMT0003A> GetDetailData(string cocode, string docType, string forminstid, string taskid)
    {
        var sql = @"
            SELECT GUID, EBELN, EBELP, ZVERSION, BANFN, BNFPO, BEDNR, LOEKZ, KNTTP, TXZ01, ZSPEC, 
                   MENGE, MEINS, CONVERT(VARCHAR, EEIND, 120) as EEIND, NETPR, ZAMOUNT, PEINH, MATKL, WGBEZ, KOSTL, SAKTO, 
                   ANLN1, ANLKL, TXT50_ANGT, ZMEMO, MWSKZ, ZMWSKZ_DES, ZREQ_ID, MENGE_GR
            FROM TOPCO_SAP..ZMMT0003A
            WHERE GUID = @GUID AND EBELN = @forminstid
        ";

        var sqlParams = new
        {
            GUID = GetGUIDByTaskID(taskid),
            forminstid = forminstid
        };

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var result = ee.Query<ZMMT0003A>(sql, sqlParams);
            if (result != null)
                return result.ToList();
            return new List<ZMMT0003A>();
        }
    }
}


