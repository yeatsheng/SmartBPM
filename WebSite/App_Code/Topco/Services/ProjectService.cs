using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Services;

/// <summary>
/// 專案相關邏輯與資料取用處理
/// </summary>
public class ProjectService
{
    private readonly IDbService _dbSrv;
    private readonly ILogService _logSrv;
    public ProjectService()
    {
        _dbSrv = new DbService();
        _logSrv = new LogService();
    }
    /// <summary>
    /// 取得專案對應的簽核人員
    /// </summary>
    /// <param name="query"></param>
    /// <param name="extraInfo">純粹記錄用</param>
    /// <returns></returns>
    public string GetSignUsers(ProjectQueryModel query, string extraInfo = "")
    {
        if (query == null) return string.Empty;

        var sql = @"
            select resaq.resaq003 as 'empno'
            from resaq
            inner join resak on resak.resak001 = resaq.resaq003
            where resaq001 = @resaq001 and ISNULL(resak.resak898,'') = ''  and c_resaq003 is null and resaq.c_resaq001 in ('A', 'B') 
            order by resaq005
        ";

        #region 特例公司別來源抓取
        if (query.CoCode == "Z")
        {
            sql = @"
                SELECT DISTINCT A.PROJNO, A.EMPNO, C.EMPNAMEC, A.ADM_RANK 
                FROM DPJ236 A, DPJ200 B, DCD003 C 
                WHERE A.COCODE=B.COCODE AND A.PROJNO=B.PROJNO 
                    AND A.COCODE=C.COCODE AND A.EMPNO=C.EMPNO 
                    AND (RTRIM(C.QUITDATE) IS NULL OR C.QUITDATE >=TO_CHAR(SYSDATE,'YYYYMMDD')) 
                    AND B.STATUS='N' AND RTRIM(B.ACLOSEDATE) IS NULL 
                    AND A.ADM_RANK IN ('2','3') 
                    AND A.START_DATE <= TO_CHAR(SYSDATE,'YYYYMMDD') 
                    AND (RTRIM(A.END_DATE) IS NULL OR A.END_DATE >= TO_CHAR(SYSDATE,'YYYYMMDD')) 
                    AND A.STATUS='N' 
                    AND A.PROJNO=:PROJNO
            ";

            try
            {
                using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.SJDBConnString))
                {
                    var result = ee.Query<ProjectSignUser>(sql, new
                    {
                        PROJNO = query.ProjId
                    });

                    if (!result.Any()) _logSrv.Log(LogLevel.Information, string.Format("抓取專案簽核人員資料時，沒有取到對應簽核人員資料(SJDBConnString)，專案代號：{0},{1}", query.ProjId, extraInfo));

                    return string.Join(";", result.Select(x => x.EmpNo));
                }
            }
            catch (Exception ex)
            {
                _logSrv.Log(LogLevel.Warning, ex, string.Format("抓取專案簽核人員資料出錯(SJDBConnString)，專案代號：{0},{1}", query.ProjId, extraInfo));
                return string.Empty;
            }
        }
        #endregion

        try
        {
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EasyFlowConnString))
            {
                var result = ee.Query<ProjectSignUser>(sql, new
                {
                    resaq001 = query.ProjId
                });

                if (!result.Any()) _logSrv.Log(LogLevel.Information, string.Format("抓取專案簽核人員資料時，沒有取到對應簽核人員資料(EasyFlowConnString)，專案代號：{0},{1}", query.ProjId, extraInfo));

                return string.Join(";", result.Select(x => x.EmpNo));
            }
        }
        catch (Exception ex)
        {
            _logSrv.Log(LogLevel.Warning, ex, string.Format("抓取專案簽核人員資料出錯(EasyFlowConnString)，專案代號：{0},{1}", query.ProjId, extraInfo));
        }

        return string.Empty;
    }
}