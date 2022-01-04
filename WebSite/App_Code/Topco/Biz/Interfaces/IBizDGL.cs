using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// IBizDGL 的摘要描述
/// </summary>
public interface IBizDGL
{
    /// <summary>
    /// 獲取員工帳款餘額(使用emp_charge_account_tbl)
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="empno"></param>
    /// <returns></returns>
    Dictionary<string, decimal> GetChargeAccountAmt(string cocode, string empno);
}