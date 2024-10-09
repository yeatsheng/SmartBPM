using System.Collections.Generic;
using System.Linq;
using Topco.DAL.Services.DB;
using Topco.Utility.Services;

public class ERPPFX032Service
{
    private const string FORM_ID = "ZT3";
    private readonly ILogService _logSrv;
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly SharedService _sharedSrv;

    public ERPPFX032Service(IDbService dbSrv, ILogService logSrv)
    {
        _logSrv = logSrv;
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
        _sharedSrv = new SharedService();
    }

    public BPM_DFX031 GetMasterData(string cocode, string forminstid)
    {
        var sql = @"
            select cocode,doc_date,eip_cocode,keepuser,empno,keepuser_name,empno_name,add_user,add_date,add_time,eipno,xuser,xdate,xtime
            from bpm_dfx031
            where cocode=:cocode and eipno=:eipno
        ";
        var sqlParams = new { cocode = cocode, eipno = forminstid };

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            return ee.Query<BPM_DFX031>(sql, sqlParams).FirstOrDefault() ?? new BPM_DFX031();
        }
    }

    public IEnumerable<BPM_DFX032> GetDetailData(string cocode, string doc_date, string empno)
    {
        var sql = @"
            select cocode,doc_date,eip_cocode,keepuser,empno,doc_seq,asno,asdesc,spec1,projno,memo,glsort,storage,xuser,xdate,xtime,status,status_memo
            from bpm_dfx032
            where cocode=:cocode and doc_date=:doc_date and empno=:empno
            order by doc_seq
        ";
        var sqlParams = new { cocode = cocode, doc_date = doc_date, empno = empno };

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            return ee.Query<BPM_DFX032>(sql, sqlParams);
        }
    }

    public string GetAllUsersInStationS(BPM_DFX031 masterData)
    {
        return _sharedSrv.ToCorrectUserId(masterData.EMPNO);
    }
}