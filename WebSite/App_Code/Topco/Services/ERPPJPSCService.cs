using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Services;

/// <summary>
/// ERPPJPSCService 的摘要描述
/// </summary>
public class ERPPJPSCService
{
    private const string FORM_ID = "PJPSC";
    private readonly ILogService _logSrv;
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly SharedService _sharedSrv;
    public ERPPJPSCService(IDbService dbSrv, ILogService logSrv)
    {
        _logSrv = logSrv;
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
        _sharedSrv = new SharedService();
    }
    public DPJ021_CHK GetMasterData(string cocode, string docType, string forminstid)
    {
        var sql = @"
            select m.proj_dsc,getdeptnoname(m.cocode, m.doc_deptno) doc_dept,nvl( getcunoname(m.cocode,m.suno),' ') su_abbv_c,nvl(m.cust_pono,' ') cust_pono,
                m.doc_type,m.doc_no,m.sdoc_type,m.sdoc_no,m.pd_date,m.check_date,m.check_date1,m.dest,m.check_result,m.comments,m.memo,m.return_qty,m.return_amt,m.restock_date,
                m.doc_deptno,m.PROJ_MANAGER,m.SIGN_LEADER
            from dpj021_chk m
            where  m.cocode=:cocode and m.doc_type=:doc_type and m.doc_no=:doc_no
        ";
        var sqlParams = new { cocode = cocode, doc_type = docType, doc_no = forminstid };

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {
            return ee.Query<DPJ021_CHK>(sql, sqlParams).FirstOrDefault() ?? new DPJ021_CHK();
        }
    }
    public IEnumerable<DPJ022_CHK> GetDetailData(string cocode, string docType, string forminstid)
    {
        var sql = @"
            select d.doc_seq,d.item_desc,d.item_memo,d.qty,d.batch_no,d.batch_qty1,d.batch_qty2,d.batch_qty3,d.check_qty,d.check_spec,d.check_flaw
            from dpj022_chk d
            where  d.cocode=:cocode and d.doc_type=:doc_type and d.doc_no=:doc_no
        ";
        var sqlParams = new { cocode = cocode, doc_type = docType, doc_no = forminstid };

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {
            return ee.Query<DPJ022_CHK>(sql, sqlParams);
        }
    }
    public string GetAllUsersInStationA(DPJ021_CHK masterData)
    {
        var sql = "select leader from dcd002 where cocode=:cocode and deptno=:deptno";
        var sqlParams = new { cocode = masterData.COCODE, deptno = masterData.DOC_DEPTNO };

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, masterData.COCODE))
        {
            return _sharedSrv.ToCorrectUserId(Convert.ToString(ee.ExecuteScalar(sql, sqlParams)));
        }
    }
    public string GetAllUsersInStationP(DPJ021_CHK masterData)
    {
        return _sharedSrv.ToCorrectUserId(masterData.PROJ_MANAGER);
    }
    public string GetAllUsersInStationS(DPJ021_CHK masterData)
    {
        return _sharedSrv.ToCorrectUserId(masterData.SIGN_EMPNO);
    }
    public string GetAllUsersInStationB(DPJ021_CHK masterData)
    {
        return _sharedSrv.ToCorrectUserId(masterData.COSIGN);
    }
    /// <summary>
    /// 更新ERP資料表狀態
    /// </summary>
    /// <param name="model"></param>
    /// <param name="status">ERPStatus</param>
    public void UpdateDPJCHKStatus(ERPPJPSC model, string status)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, model.Cocode))
        {
            var sqlParams = new
            {
                status = status,
                cocode = model.Cocode,
                doc_type = model.DocType,
                forminstid = model.FormInstID,
            };

            ee.BeginTransaction();

            ee.Execute("update DPJ021_CHK set STATUS =:status where cocode =:cocode and doc_type=:doc_type and doc_no=:forminstid", sqlParams);
            ee.Execute("update DPJ022_CHK set STATUS =:status where cocode =:cocode and doc_type=:doc_type and doc_no=:forminstid", sqlParams);

            ee.Commit();
        }
    }
}