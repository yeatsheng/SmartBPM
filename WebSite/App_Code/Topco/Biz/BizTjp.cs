using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;

/// <summary>
/// BizTjp 的摘要描述
/// </summary>
public class BizTjp : IBizTjp
{
    private static readonly IDbService _dbSrv = new DbService();

    public static decimal getSeq_WorkID()
    {
        decimal seq = 0;
        var sql = string.Format(@"SELECT Tjp_MASTER_seq.nextval FROM dual");

        using (var _ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.MYRPTConnString))
        {
            seq = Convert.ToDecimal(_ee.ExecuteScalar(sql));
        }
        return seq;
    }
}
