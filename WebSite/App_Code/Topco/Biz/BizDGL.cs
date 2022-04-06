using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;

/// <summary>
/// BizDGL 的摘要描述
/// </summary>
public class BizDGL : IBizDGL
{
    private readonly IDbService _dbSrv;
    public BizDGL()
    {
        _dbSrv = new DbService();
    }
    public Dictionary<string, decimal> GetChargeAccountAmt(string cocode, string empno)
    {
        var sql = @"
            select accode,sum(amt) as amt 
            from emp_charge_account_tbl 
            where cocode = :cocode and empno = :empno
            group by accode
        ";
        var sqlParams = new
        {
            cocode = cocode,
            empno = empno
        };

        using (var _ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.UMDBConnString, cocode))
        {
            return _ee.Query<ChargeAccountAmt>(sql, sqlParams).ToDictionary(row => row.accode, row => row.amt);            
        }
    }
}

class ChargeAccountAmt
{
    public string accode { get; set; }
    public decimal amt { get; set; }
}