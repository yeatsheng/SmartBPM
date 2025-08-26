using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Data;
using System.Linq;
using System.Runtime.Remoting.Messaging;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;


/// <summary>
/// FRM210Service 的摘要描述
/// </summary>
public class FRM210Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "210";

    public FRM210Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }
    public DataTable GetMainItemByDept(string cocode, string ym, string deptno, string deptname)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"with mainitem_first_month as (
	SELECT CoCode, CoName, GroupNo, GroupName, DivNo, DivAbbv, DeptNo, DeptAbbv, ProdGroup, ProdGroupName, Sum(RevBG) as RevBG, Sum(GrossBG) as GrossBG, YM
	FROM TOPCO_WARROOM.dbo.mea_mainitem
	WHERE ym = @ym
	GROUP BY CoCode, CoName, GroupNo, GroupName, DivNo, DivAbbv, DeptNo, DeptAbbv, ProdGroup, ProdGroupName, YM
)
select DeptNo, DeptAbbv, ProdGroup, ProdGroupName, 
case when RevBG is not null then RevBG else 0 end as LeftRevBG, 
case when GrossBG is not null then GrossBG else 0 end as LeftGrossBG
from mainitem_first_month 
where CoCode = @cocode and DeptNo = @deptno order by case when ProdGroup = 'OTHER' then 999 end, ProdGroup", ym, deptno);
            var sqlParams = new
            {
                ym = ym,
                cocode = cocode,
                deptno = deptno
            };

            DataTable dtMainitemBudget = ee.ExecuteDataTable(sql, sqlParams);

            var dt = dtMainitemBudget;
            //若沒有其他 需手動加上
            if (dt.Rows.Count == 0 || dt.Select("ProdGroup = 'OTHER'").Count() == 0)
            {
                DataRow drOther = dt.NewRow();
                drOther["DeptNo"] = deptno;
                drOther["DeptAbbv"] = deptname;
                drOther["ProdGroup"] = "OTHER";
                drOther["ProdGroupName"] = "其他";
                drOther["LeftRevBG"] = 0;
                drOther["LeftGrossBG"] = 0;
                dt.Rows.Add(drOther);
                dt.AcceptChanges();
            }
            return dt;
        }
    }
    public IEnumerable<DeptBudgetInfo> GetDeptBudgetInfo(string cocode, string ym, string deptno)
    {
        return GetDeptBudgetInfo(cocode, ym, new List<string> { deptno });
    }
    public IEnumerable<DeptBudgetInfo> GetDeptBudgetInfo(string cocode, string ym, List<string> deptno)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"with budget_rev_profit_dept as (
    select distinct year, Month, YM, Sum(RevBG) as RevBG, Sum(ProfitBG) as ProfitBG from TOPCO_WARROOM.dbo.MEA_PERFORMANCE where cocode = '{0}' and deptno in ('{2}') and ym in ('{1}') group by year, Month, YM 
), 
budget_expense as (
    select YM,Year,Month,Sum(ExpAmt) as ExpAmt,Sum(ExpBudget) as ExpBudget from TOPCO_WARROOM.dbo.mea_expense where cocode = '{0}' and deptno in ('{2}') and ym in ('{1}') GROUP BY YM,Year,Month 
) 
select a.YM, a.RevBG, a.ProfitBG, b.ExpBudget from budget_rev_profit_dept a left join budget_expense b on a.YM = b.YM", cocode, ym, string.Join("','", deptno));
            List<DeptBudgetInfo> dbis = ee.Query<DeptBudgetInfo>(sql).OrderBy(o => o.YM).ToList();
            if (dbis.Count() < 1)
            {
                dbis.Add(new DeptBudgetInfo
                {
                    YM = ym,
                    RevBG = 0,
                    ProfitBG = 0,
                    ExpBudget = 0
                });
            }
            return dbis.OrderBy(o => o.YM);
        }
    }
    /// <summary>
    /// 取得上次業績預估資料(抓戰情室預估資料表)
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="deptno"></param>
    /// <param name="ym"></param>
    /// <returns></returns>
    public IEnumerable<FRM210_D1_Last> GetLastEstimate(string cocode, string deptno, string ym)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = @"select CoCode, DeptNo, DeptName, ProductNo, ProductName, Year, Month, RevEsti, GrossEsti from TOPCO_WARROOM.dbo.MEA_FORECAST_EFORM207 where cocode = @cocode and deptno = @deptno and [Year] + [Month] = @ym";
            var sqlParams = new
            {
                cocode = cocode,
                deptno = deptno,
                ym = ym
            };
            return ee.Query<FRM210_D1_Last>(sql, sqlParams);
        }
    }
    /// <summary>
    /// 附加上次營收預估(來自戰情室MEA_FORECAST_EFORM207)
    /// </summary>
    /// <param name="dt"></param>
    /// <param name="lastEstimates"></param>
    /// <returns></returns>
    public DataTable AppendLastEstimate(DataTable dt, IEnumerable<FRM210_D1_Last> lastEstimates)
    {
        var idx = 0;
        dt.Columns.Add("LeftRevLastesti");
        dt.Columns.Add("LeftGrossLastesti");

        foreach (DataRow dr in dt.Rows)
        {
            dr["LeftRevLastesti"] = "0";
            dr["LeftGrossLastesti"] = "0";

            idx = 0;
            foreach (var item in lastEstimates.Where(w => w.ProductNo == dr["ProdGroup"].ToString()).OrderBy(o => o.Year).ThenBy(o => o.Month))
            {
                if (idx == 0)
                {
                    dr["LeftRevLastesti"] = item.RevEsti;
                    dr["LeftGrossLastesti"] = item.GrossEsti;
                }
                idx++;
            }
        }

        return dt;
    }
    /// <summary>
    /// 附加上主要產品營收預估
    /// </summary>
    /// <param name="dt"></param>
    /// <param name="formData"></param>
    /// <returns></returns>
    public DataTable AppendThisEstimate(DataTable dt, Form210Data formData)
    {
        var idx = 0;

        dt.Columns.Add("LeftRevThisEsti");
        dt.Columns.Add("LeftGrossThisEsti");

        dt.Columns.Add("LeftRevRate");
        dt.Columns.Add("LeftGrossRate");
        foreach (DataRow dr in dt.Rows)
        {
            if (dr["LeftRevLastesti"].ToString() != "-" && dr["LeftGrossThisEsti"].ToString() != "-")
            {
                dr["LeftRevThisEsti"] = dr["LeftRevLastesti"];
                dr["LeftGrossThisEsti"] = dr["LeftGrossLastesti"];
                dr["LeftRevRate"] = Convert.ToDouble(dr["LeftRevBG"]) > 0 && Convert.ToDouble(dr["LeftRevLastesti"]) > 0 ? (Convert.ToDouble(dr["LeftRevLastesti"]) / Convert.ToDouble(dr["LeftRevBG"]) * 100).ToString("F0") + "%" : "-";
                dr["LeftGrossRate"] = Convert.ToDouble(dr["LeftGrossBG"]) > 0 && Convert.ToDouble(dr["LeftGrossLastesti"]) > 0 ? (Convert.ToDouble(dr["LeftGrossLastesti"]) / Convert.ToDouble(dr["LeftGrossBG"]) * 100).ToString("F0") + "%" : "-";
            }

            idx = 0;
            foreach (var item in formData.FRM210_D1.Where(w => w.ProductNo == dr["ProdGroup"].ToString()).OrderBy(o => o.Year_D).ThenBy(o => o.Month_D))
            {
                if (idx == 0)
                {
                    dr["LeftRevThisEsti"] = item.RevEsti;
                    dr["LeftGrossThisEsti"] = item.GrossEsti;
                    dr["LeftRevRate"] = Convert.ToDouble(dr["LeftRevBG"]) > 0 && item.RevEsti > 0 ? (item.RevEsti / Convert.ToDecimal(dr["LeftRevBG"]) * 100).ToString("F0") + "%" : "-";
                    dr["LeftGrossRate"] = Convert.ToDouble(dr["LeftGrossBG"]) > 0 && item.GrossEsti > 0 ? (item.GrossEsti / Convert.ToDecimal(dr["LeftGrossBG"]) * 100).ToString("F0") + "%" : "-";
                }
                idx++;
            }
        }
        return dt;
    }
    public DataTable FormateDataTable(DataTable dt)
    {
        foreach (DataRow dr in dt.Rows)
        {
            foreach (DataColumn dc in dt.Columns)
            {
                dt.Columns[dc.ColumnName].ReadOnly = false;
                if (dc.ColumnName.Contains("BG") || dc.ColumnName.Contains("Lastesti") || dc.ColumnName.Contains("Esti") || dc.ColumnName.Contains("Rate"))
                {
                    if (dr[dc].ToString() != "-" && dr[dc].ToString().Length > 0)
                    {
                        if (dr[dc].ToString().Contains("%"))
                        {
                            dr[dc] = Convert.ToDecimal(dr[dc].ToString().Replace("%", "")).ToString("N0") + "%";
                        }
                        else
                        {
                            dr[dc] = Convert.ToDecimal(dr[dc].ToString()).ToString("N0");
                        }
                    }
                    else
                    {
                        dr[dc] = "-";
                    }
                }
            }
        }
        return dt;
    }
    public string GetCurrencyByCocode(string cocode, string lang)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var colCurrName = "CurrName";
            switch (lang)
            {
                case "zh_CN":
                    colCurrName = "CurrName_SC";
                    break;
                case "en_US":
                    colCurrName = "CurrName_EN";
                    break;
                case "ja_JP":
                    colCurrName = "CurrName_JP";
                    break;
                case "zh_TW":
                default:
                    break;
            }
            var sql = "select " + colCurrName + " from TOPCO_WARROOM.dbo.FCT_COMPANY where cocode = @cocode";
            var sqlParams = new
            {
                cocode = cocode
            };
            return Convert.ToString(ee.ExecuteScalar(sql, sqlParams));
        }
    }
    public string GetMonthFormatByLanguage(DateTime dt, string lang)
    {
        switch (lang)
        {
            case "zh_CN":
            case "zh_TW":
                return dt.ToString("yyyy年MM月");
            case "en_US":
            case "ja_JP":
            default:
                return dt.ToString("yyyy/MM");
        }
    }
}