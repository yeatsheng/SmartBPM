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
/// FRM207Service 的摘要描述
/// </summary>
public class FRM207Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "207";

    public FRM207Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }
    public DataTable GetMainItemByDept(string cocode, List<string> ym, string deptno, string deptname)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = @"with mainitem_first_month as (
	SELECT CoCode, CoName, GroupNo, GroupName, DivNo, DivAbbv, DeptNo, DeptAbbv, ProdGroup, ProdGroupName, Sum(RevBG) as RevBG, Sum(GrossBG) as GrossBG, YM
	FROM TOPCO_WARROOM.dbo.mea_mainitem
	WHERE ym = @firstYM
	GROUP BY CoCode, CoName, GroupNo, GroupName, DivNo, DivAbbv, DeptNo, DeptAbbv, ProdGroup, ProdGroupName, YM
),
mainitem_second_month as (
	SELECT CoCode, CoName, GroupNo, GroupName, DivNo, DivAbbv, DeptNo, DeptAbbv, ProdGroup, ProdGroupName, Sum(RevBG) as RevBG, Sum(GrossBG) as GrossBG, YM
	FROM TOPCO_WARROOM.dbo.mea_mainitem
	WHERE ym = @secondYM
	GROUP BY CoCode, CoName, GroupNo, GroupName, DivNo, DivAbbv, DeptNo, DeptAbbv, ProdGroup, ProdGroupName, YM
),
mainitem_third_month as (
	SELECT CoCode, CoName, GroupNo, GroupName, DivNo, DivAbbv, DeptNo, DeptAbbv, ProdGroup, ProdGroupName, Sum(RevBG) as RevBG, Sum(GrossBG) as GrossBG, YM
	FROM TOPCO_WARROOM.dbo.mea_mainitem
	WHERE ym = @thirdYM
	GROUP BY CoCode, CoName, GroupNo, GroupName, DivNo, DivAbbv, DeptNo, DeptAbbv, ProdGroup, ProdGroupName, YM
)
select a.DeptNo, a.DeptAbbv, a.ProdGroup, a.ProdGroupName, 
case when a.RevBG is not null then a.RevBG else 0 end as LeftRevBG, 
case when a.GrossBG is not null then a.GrossBG else 0 end as LeftGrossBG, 
case when b.RevBG is not null then b.RevBG else 0 end as MiddleRevBG, 
case when b.GrossBG is not null then b.GrossBG else 0 end as MiddleGrossBG, 
case when c.RevBG is not null then c.RevBG else 0 end  as RightRevBG, 
case when c.GrossBG is not null then c.GrossBG else 0 end as RightGrossBG
from mainitem_first_month a
left join mainitem_second_month b on a.CoCode=b.CoCode and a.GroupNo=b.GroupNo and a.DivNo=b.DivNo and a.DeptNo=b.DeptNo and a.ProdGroup=b.ProdGroup
left join mainitem_third_month c on a.CoCode=c.CoCode and a.GroupNo=c.GroupNo and a.DivNo=c.DivNo and a.DeptNo=c.DeptNo and a.ProdGroup=c.ProdGroup
where a.CoCode = @cocode and a.DeptNo = @deptno order by case when a.ProdGroup = 'OTHER' then 999 end, ProdGroup";

            var sqlParams = new
            {
                firstYM = ym[0],
                secondYM = ym[1],
                thirdYM = ym[2],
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
                drOther["MiddleRevBG"] = 0;
                drOther["MiddleGrossBG"] = 0;
                drOther["RightRevBG"] = 0;
                drOther["RightGrossBG"] = 0;
                dt.Rows.Add(drOther);
                dt.AcceptChanges();
            }

            return dt;
        }
    }
    public IEnumerable<DeptBudgetInfo> GetDeptBudgetInfo(string cocode, List<string> ym, string deptno)
    {
        return GetDeptBudgetInfo(cocode, ym, new List<string> { deptno });
    }
    public IEnumerable<DeptBudgetInfo> GetDeptBudgetInfo(string cocode, List<string> ym, List<string> deptno)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"with budget_rev_profit_dept as (
    select distinct year, Month, YM, Sum(RevBG) as RevBG, Sum(ProfitBG) as ProfitBG from TOPCO_WARROOM.dbo.MEA_PERFORMANCE where cocode = '{0}' and deptno in ('{2}') and ym in ('{1}') group by year, Month, YM 
), 
budget_expense as (
    select YM,Year,Month,Sum(ExpAmt) as ExpAmt,Sum(ExpBudget) as ExpBudget from TOPCO_WARROOM.dbo.mea_expense where cocode = '{0}' and deptno in ('{2}') and ym in ('{1}') GROUP BY YM,Year,Month 
) 
select a.YM, a.RevBG, a.ProfitBG, b.ExpBudget from budget_rev_profit_dept a left join budget_expense b on a.YM = b.YM", cocode, string.Join("','", ym), string.Join("','", deptno));
            List<DeptBudgetInfo> dbis = ee.Query<DeptBudgetInfo>(sql).OrderBy(o => o.YM).ToList();
            if (dbis.Count() < 3)
            {
                for (int i = 0; i < 3; i++)
                {
                    if (dbis.Count() == i)
                    {
                        dbis.Add(new DeptBudgetInfo
                        {
                            YM = ym[i],
                            RevBG = 0,
                            ProfitBG = 0,
                            ExpBudget = 0
                        });
                    }
                }
            }
            return dbis.OrderBy(o => o.YM);
        }
    }
    public IEnumerable<FRM207_D1_Last> GetLastEstimate(string cocode, string deptno, List<string> ym)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"select CoCode, DeptNo, DeptName, ProductNo, ProductName, Year, Month, RevEsti, GrossEsti from TOPCO_WARROOM.dbo.MEA_FORECAST_EFORM207 where cocode = @cocode and deptno = @deptno and [Year] + [Month] in ('{0}')", string.Join("','", ym));
            var sqlParams = new
            {
                cocode = cocode,
                deptno = deptno
            };
            return ee.Query<FRM207_D1_Last>(sql, sqlParams);
        }
    }
    public DataTable AppendLastEstimate(DataTable dt, IEnumerable<FRM207_D1_Last> lastEstimates)
    {
        var idx = 0;
        //附加上次營收預估(來自戰情室MEA_FORECAST_EFORM207)
        dt.Columns.Add("LeftRevLastesti");
        dt.Columns.Add("LeftGrossLastesti");
        dt.Columns.Add("MiddleRevLastesti");
        dt.Columns.Add("MiddleGrossLastesti");
        dt.Columns.Add("RightRevLastesti");
        dt.Columns.Add("RightGrossLastesti");

        foreach (DataRow dr in dt.Rows)
        {
            dr["LeftRevLastesti"] = "0";
            dr["LeftGrossLastesti"] = "0";
            dr["MiddleRevLastesti"] = "0";
            dr["MiddleGrossLastesti"] = "0";
            dr["RightRevLastesti"] = "0";
            dr["RightGrossLastesti"] = "0";

            idx = 0;
            foreach (var item in lastEstimates.Where(w => w.ProductNo == dr["ProdGroup"].ToString()).OrderBy(o => o.Year).ThenBy(o => o.Month))
            {
                if (idx == 0)
                {
                    dr["LeftRevLastesti"] = item.RevEsti;
                    dr["LeftGrossLastesti"] = item.GrossEsti;
                }
                else if (idx == 1)
                {
                    dr["MiddleRevLastesti"] = item.RevEsti;
                    dr["MiddleGrossLastesti"] = item.GrossEsti;
                }
                else if (idx == 2)
                {
                    dr["RightRevLastesti"] = item.RevEsti;
                    dr["RightGrossLastesti"] = item.GrossEsti;
                }
                idx++;
            }
        }

        return dt;
    }
    public DataTable AppendThisEstimate(DataTable dt, Form207Data formData)
    {
        var idx = 0;
        //附加上主要產品營收預估
        dt.Columns.Add("LeftRevThisEsti");
        dt.Columns.Add("LeftGrossThisEsti");
        dt.Columns.Add("MiddleRevThisEsti");
        dt.Columns.Add("MiddleGrossThisEsti");
        dt.Columns.Add("RightRevThisEsti");
        dt.Columns.Add("RightGrossThisEsti");

        dt.Columns.Add("LeftRevRate");
        dt.Columns.Add("LeftGrossRate");
        dt.Columns.Add("MiddleRevRate");
        dt.Columns.Add("MiddleGrossRate");
        dt.Columns.Add("RightRevRate");
        dt.Columns.Add("RightGrossRate");
        foreach (DataRow dr in dt.Rows)
        {
            if (dr["LeftRevLastesti"].ToString() != "-" && dr["LeftGrossLastesti"].ToString() != "-")
            {
                dr["LeftRevThisEsti"] = dr["LeftRevLastesti"];
                dr["LeftGrossThisEsti"] = dr["LeftGrossLastesti"];
                dr["LeftRevRate"] = Convert.ToDouble(dr["LeftRevBG"]) > 0 && Convert.ToDouble(dr["LeftRevLastesti"]) > 0 ? (Convert.ToDouble(dr["LeftRevLastesti"]) / Convert.ToDouble(dr["LeftRevBG"]) * 100).ToString("F0") + "%" : "-";
                dr["LeftGrossRate"] = Convert.ToDouble(dr["LeftGrossBG"]) > 0 && Convert.ToDouble(dr["LeftGrossLastesti"]) > 0 ? (Convert.ToDouble(dr["LeftGrossLastesti"]) / Convert.ToDouble(dr["LeftGrossBG"]) * 100).ToString("F0") + "%" : "-";
            }
            if (dr["MiddleRevLastesti"].ToString() != "-" && dr["MiddleGrossLastesti"].ToString() != "-")
            {
                dr["MiddleRevThisEsti"] = dr["MiddleRevLastesti"];
                dr["MiddleGrossThisEsti"] = dr["MiddleGrossLastesti"];
                dr["MiddleRevRate"] = Convert.ToDouble(dr["MiddleRevBG"]) > 0 && Convert.ToDouble(dr["MiddleRevLastesti"]) > 0 ? (Convert.ToDouble(dr["MiddleRevLastesti"]) / Convert.ToDouble(dr["MiddleRevBG"]) * 100).ToString("F0") + "%" : "-";
                dr["MiddleGrossRate"] = Convert.ToDouble(dr["MiddleGrossBG"]) > 0 && Convert.ToDouble(dr["MiddleGrossLastesti"]) > 0 ? (Convert.ToDouble(dr["MiddleGrossLastesti"]) / Convert.ToDouble(dr["MiddleGrossBG"]) * 100).ToString("F0") + "%" : "-";
            }
            if (dr["RightRevLastesti"].ToString() != "-" && dr["RightGrossLastesti"].ToString() != "-")
            {
                dr["RightRevThisEsti"] = dr["RightRevLastesti"];
                dr["RightGrossThisEsti"] = dr["RightGrossLastesti"];
                dr["RightRevRate"] = Convert.ToDouble(dr["RightRevBG"]) > 0 && Convert.ToDouble(dr["RightRevLastesti"]) > 0 ? (Convert.ToDouble(dr["RightRevLastesti"]) / Convert.ToDouble(dr["RightRevBG"]) * 100).ToString("F0") + "%" : "-";
                dr["RightGrossRate"] = Convert.ToDouble(dr["RightGrossBG"]) > 0 && Convert.ToDouble(dr["RightGrossLastesti"]) > 0 ? (Convert.ToDouble(dr["RightGrossLastesti"]) / Convert.ToDouble(dr["RightGrossBG"]) * 100).ToString("F0") + "%" : "-";
            }

            idx = 0;
            foreach (var item in formData.FRM207_D1.Where(w => w.ProductNo == dr["ProdGroup"].ToString()).OrderBy(o => o.Year_D).ThenBy(o => o.Month_D))
            {
                if (idx == 0)
                {
                    dr["LeftRevThisEsti"] = item.RevEsti;
                    dr["LeftGrossThisEsti"] = item.GrossEsti;
                    dr["LeftRevRate"] = Convert.ToDouble(dr["LeftRevBG"]) > 0 && item.RevEsti > 0 ? (item.RevEsti / Convert.ToDecimal(dr["LeftRevBG"]) * 100).ToString("F0") + "%" : "-";
                    dr["LeftGrossRate"] = Convert.ToDouble(dr["LeftGrossBG"]) > 0 && item.GrossEsti > 0 ? (item.GrossEsti / Convert.ToDecimal(dr["LeftGrossBG"]) * 100).ToString("F0") + "%" : "-";
                }
                else if (idx == 1)
                {
                    dr["MiddleRevThisEsti"] = item.RevEsti;
                    dr["MiddleGrossThisEsti"] = item.GrossEsti;
                    dr["MiddleRevRate"] = Convert.ToDouble(dr["MiddleRevBG"]) > 0 && item.RevEsti > 0 ? (item.RevEsti / Convert.ToDecimal(dr["MiddleRevBG"]) * 100).ToString("F0") + "%" : "-";
                    dr["MiddleGrossRate"] = Convert.ToDouble(dr["MiddleGrossBG"]) > 0 && item.GrossEsti > 0 ? (item.GrossEsti / Convert.ToDecimal(dr["MiddleGrossBG"]) * 100).ToString("F0") + "%" : "-";
                }
                else if (idx == 2)
                {
                    dr["RightRevThisEsti"] = item.RevEsti;
                    dr["RightGrossThisEsti"] = item.GrossEsti;
                    dr["RightRevRate"] = Convert.ToDouble(dr["RightRevBG"]) > 0 && item.RevEsti > 0 ? (item.RevEsti / Convert.ToDecimal(dr["RightRevBG"]) * 100).ToString("F0") + "%" : "-";
                    dr["RightGrossRate"] = Convert.ToDouble(dr["RightGrossBG"]) > 0 && item.GrossEsti > 0 ? (item.GrossEsti / Convert.ToDecimal(dr["RightGrossBG"]) * 100).ToString("F0") + "%" : "-";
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
    public string GetAllUsersInStationA(Form207Data formData)
    {
        var bpChainId = "supers-6";
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
}