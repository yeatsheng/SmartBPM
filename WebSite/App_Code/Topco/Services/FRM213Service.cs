using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;

/// <summary>
/// FRM213Service 的摘要描述
/// </summary>
public class FRM213Service
{
    private readonly IDbService _dbSrv;
    public FRM213Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
    }

    /// <summary>
    /// 取得變更DB選項資料
    /// </summary>
    /// <returns></returns>
    public DataTable GetTargetDB()
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = "SELECT [DataSourceName] + '(' + [Host] + '/' + [ServiceName] + ')' as txt ,[DataSourceName] as val FROM [TOPCO_BPM].[dbo].[FRM213_R1]";
            return ee.ExecuteDataTable(sql);            
        }
    }
}