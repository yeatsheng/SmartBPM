<%@ WebHandler Language="C#" Class="eForm141" %>

using System;
using System.Web;
using Topco.DAL.Services.DB;
using System.Collections.Generic;
using Newtonsoft.Json;

public class eForm141 : YZServiceHandler
{
    public readonly IDbService _dbSrv;

    public eForm141()
    {
        _dbSrv = new DbService();
    }

    public string GetQuitData(HttpContext context)
    {
        var result = new GetQuitDataResult();
        var cocode = context.Request.QueryString["cocode"];
        var empno = context.Request.QueryString["empno"];

        var sql = @"
            SELECT DISTINCT a.empno,a.empno || ' ' || c.empnamec as empnamec,a.adm_rank
            FROM DPJ236 a,DPJ200 b,DCD003 c
            WHERE a.cocode=b.cocode AND a.projno=b.projno
            AND DECODE(SUBSTR(a.empno,1,1),'1','H',a.cocode) =c.cocode AND a.empno=c.empno
            AND (RTRIM(quitdate) IS NULL OR quitdate >=TO_CHAR(SYSDATE,'YYYYMMDD'))
            AND b.status='N' AND RTRIM(b.aclosedate) IS NULL
            AND (a.adm_rank='2')
            AND a.start_date <= TO_CHAR(SYSDATE,'YYYYMMDD')
            AND (RTRIM(a.end_date) IS NULL OR a.end_date >= TO_CHAR(SYSDATE,'YYYYMMDD'))
            AND a.status='N' AND a.empno <> :empno
            AND (a.cocode,a.projno) IN (
              SELECT cocode,projno 
              FROM DPJ236
              WHERE empno=:empno AND 
              start_date <= TO_CHAR(SYSDATE,'YYYYMMDD') AND (RTRIM(end_date) IS NULL OR end_date >= TO_CHAR(SYSDATE,'YYYYMMDD')) and job_type='M' AND status='N') and substr(c.g_deptno,0,2) = '04' and c.quitdate is null
            ORDER BY adm_rank,empno
        ";
        var sqlParams = new
        {
            empno = empno
        };

        using (var _ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.UMDBConnString, cocode))
        {
            result.SD = _ee.Query<SiteDirector>(sql, sqlParams);
        }

        return JsonConvert.SerializeObject(result);
    }
}

public class GetQuitDataResult
{
    public IEnumerable<SiteDirector> SD { get; set; }
}

public class SiteDirector
{
    public string empno { get; set; }
    public string empnamec { get; set; }
}