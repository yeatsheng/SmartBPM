using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;

/// <summary>
/// FRM011Service 的摘要描述
/// </summary>
public class FRM011Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "011";
    public FRM011Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }
    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationA(Form011Data formData)
    {
        var bpChainId = "supers-6";
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }

    #region UI Data
    /// <summary>
    /// 取得印製數量註解
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public IEnumerable<FRM011_R5> GetPrintQty(string cocode)
    {
        var sql = "";
        var result = new List<FRM011_R5>().AsEnumerable();
        var sqlParams = new { cocode = cocode };
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            sql = string.Format(@"SELECT FRM011_R5.*
                                  FROM FRM011_R1
                                  INNER JOIN FRM011_R5 ON FRM011_R1.GroupForm = FRM011_R5.GroupForm 
	                              AND ((FRM011_R5.StartDate IS NULL AND FRM011_R5.EndDate IS NULL)
		                          OR (FRM011_R5.StartDate IS NULL AND GETDATE() < FRM011_R5.EndDate)
		                          OR (FRM011_R5.EndDate IS NULL AND GETDATE() > FRM011_R5.StartDate)
		                          OR (FRM011_R5.StartDate IS NOT NULL AND FRM011_R5.EndDate IS NOT NULL 
			                      AND GETDATE() BETWEEN FRM011_R5.StartDate AND FRM011_R5.EndDate))
	                              AND FRM011_R5.Status = 'Y' 
                                  WHERE ((FRM011_R1.StartDate IS NULL AND FRM011_R1.EndDate IS NULL)
		                          OR (FRM011_R1.StartDate IS NULL AND GETDATE() < FRM011_R1.EndDate)
		                          OR (FRM011_R1.EndDate IS NULL AND GETDATE() > FRM011_R1.StartDate)
		                          OR (FRM011_R1.StartDate IS NOT NULL AND FRM011_R1.EndDate IS NOT NULL 
			                      AND GETDATE() BETWEEN FRM011_R1.StartDate AND FRM011_R1.EndDate))
	                              AND FRM011_R1.Status = 'Y' AND FRM011_R1.CoCode = @cocode");
            if (ee.Query<FRM011_R5>(sql, sqlParams).Count().Equals(0))
            {
                sql = string.Format(@"SELECT FRM011_R5.*
                                      FROM FRM011_R1
                                      INNER JOIN FRM011_R5 ON FRM011_R1.GroupForm = FRM011_R5.GroupForm 
	                                  AND ((FRM011_R5.StartDate IS NULL AND FRM011_R5.EndDate IS NULL)
		                              OR (FRM011_R5.StartDate IS NULL AND GETDATE() < FRM011_R5.EndDate)
		                              OR (FRM011_R5.EndDate IS NULL AND GETDATE() > FRM011_R5.StartDate)
		                              OR (FRM011_R5.StartDate IS NOT NULL AND FRM011_R5.EndDate IS NOT NULL 
			                          AND GETDATE() BETWEEN FRM011_R5.StartDate AND FRM011_R5.EndDate))
	                                  AND FRM011_R5.Status = 'Y' 
                                      WHERE ((FRM011_R1.StartDate IS NULL AND FRM011_R1.EndDate IS NULL)
		                              OR (FRM011_R1.StartDate IS NULL AND GETDATE() < FRM011_R1.EndDate)
		                              OR (FRM011_R1.EndDate IS NULL AND GETDATE() > FRM011_R1.StartDate)
		                              OR (FRM011_R1.StartDate IS NOT NULL AND FRM011_R1.EndDate IS NOT NULL 
			                          AND GETDATE() BETWEEN FRM011_R1.StartDate AND FRM011_R1.EndDate))
	                                  AND FRM011_R1.Status = 'Y' AND FRM011_R1.CoCode = '*'");
            }
            result = ee.Query<FRM011_R5>(sql, sqlParams);
        }

        return result;
    }
    /// <summary>
    /// 取得中英文地址
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetCompanyAddress(string cocode)
    {
        var sql = "";
        var sqlParams = new { cocode = cocode };
        var dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            sql = string.Format(@"SELECT DISTINCT FRM011_R4.CompanyAddressC,FRM011_R4.CompanyAddressE,FRM011_R4.OrderNo
                                      FROM FRM011_R1
                                      INNER JOIN FRM011_R4 ON FRM011_R1.GroupAddress = FRM011_R4.GroupAddress 
	                                  AND ((FRM011_R4.StartDate IS NULL AND FRM011_R4.EndDate IS NULL)
		                              OR (FRM011_R4.StartDate IS NULL AND GETDATE() < FRM011_R4.EndDate)
		                              OR (FRM011_R4.EndDate IS NULL AND GETDATE() > FRM011_R4.StartDate)
		                              OR (FRM011_R4.StartDate IS NOT NULL AND FRM011_R4.EndDate IS NOT NULL 
			                          AND GETDATE() BETWEEN FRM011_R4.StartDate AND FRM011_R4.EndDate))
	                                  AND FRM011_R4.Status = 'Y' 
                                      WHERE ((FRM011_R1.StartDate IS NULL AND FRM011_R1.EndDate IS NULL)
		                              OR (FRM011_R1.StartDate IS NULL AND GETDATE() < FRM011_R1.EndDate)
		                              OR (FRM011_R1.EndDate IS NULL AND GETDATE() > FRM011_R1.StartDate)
		                              OR (FRM011_R1.StartDate IS NOT NULL AND FRM011_R1.EndDate IS NOT NULL 
			                          AND GETDATE() BETWEEN FRM011_R1.StartDate AND FRM011_R1.EndDate))
	                                  AND FRM011_R1.Status = 'Y' AND FRM011_R1.CoCode = @cocode
                                      ORDER BY FRM011_R4.OrderNo");
            dt = ee.ExecuteDataTable(sql, sqlParams);
            if (dt.Rows.Count.Equals(0))
            {
                sql = string.Format(@"SELECT DISTINCT FRM011_R4.CompanyAddressC,FRM011_R4.CompanyAddressE,FRM011_R4.OrderNo
                                      FROM FRM011_R1
                                      INNER JOIN FRM011_R4 ON FRM011_R1.GroupAddress = FRM011_R4.GroupAddress 
	                                  AND ((FRM011_R4.StartDate IS NULL AND FRM011_R4.EndDate IS NULL)
		                              OR (FRM011_R4.StartDate IS NULL AND GETDATE() < FRM011_R4.EndDate)
		                              OR (FRM011_R4.EndDate IS NULL AND GETDATE() > FRM011_R4.StartDate)
		                              OR (FRM011_R4.StartDate IS NOT NULL AND FRM011_R4.EndDate IS NOT NULL 
			                          AND GETDATE() BETWEEN FRM011_R4.StartDate AND FRM011_R4.EndDate))
	                                  AND FRM011_R4.Status = 'Y' 
                                      WHERE ((FRM011_R1.StartDate IS NULL AND FRM011_R1.EndDate IS NULL)
		                              OR (FRM011_R1.StartDate IS NULL AND GETDATE() < FRM011_R1.EndDate)
		                              OR (FRM011_R1.EndDate IS NULL AND GETDATE() > FRM011_R1.StartDate)
		                              OR (FRM011_R1.StartDate IS NOT NULL AND FRM011_R1.EndDate IS NOT NULL 
			                          AND GETDATE() BETWEEN FRM011_R1.StartDate AND FRM011_R1.EndDate))
	                                  AND FRM011_R1.Status = 'Y' AND FRM011_R1.CoCode = '*' 
                                      ORDER BY FRM011_R4.OrderNo");
                dt = ee.ExecuteDataTable(sql, sqlParams);
            }
            return dt;
        }
    }
    /// <summary>
    /// 取得公司電話
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetCompanyTelephone(string cocode)
    {
        var sql = "";
        var sqlParams = new { cocode = cocode };
        var dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            sql = string.Format(@"SELECT DISTINCT FRM011_R3.CompanyTelephone,FRM011_R3.OrderNo
                                  FROM FRM011_R1
                                  INNER JOIN FRM011_R3 ON FRM011_R1.GroupTelephone = FRM011_R3.GroupTelephone 
	                              AND ((FRM011_R3.StartDate IS NULL AND FRM011_R3.EndDate IS NULL)
		                          OR (FRM011_R3.StartDate IS NULL AND GETDATE() < FRM011_R3.EndDate)
		                          OR (FRM011_R3.EndDate IS NULL AND GETDATE() > FRM011_R3.StartDate)
		                          OR (FRM011_R3.StartDate IS NOT NULL AND FRM011_R3.EndDate IS NOT NULL 
			                      AND GETDATE() BETWEEN FRM011_R3.StartDate AND FRM011_R3.EndDate))
	                              AND FRM011_R3.Status = 'Y' 
                                  WHERE ((FRM011_R1.StartDate IS NULL AND FRM011_R1.EndDate IS NULL)
		                          OR (FRM011_R1.StartDate IS NULL AND GETDATE() < FRM011_R1.EndDate)
		                          OR (FRM011_R1.EndDate IS NULL AND GETDATE() > FRM011_R1.StartDate)
		                          OR (FRM011_R1.StartDate IS NOT NULL AND FRM011_R1.EndDate IS NOT NULL 
			                      AND GETDATE() BETWEEN FRM011_R1.StartDate AND FRM011_R1.EndDate))
	                              AND FRM011_R1.Status = 'Y' AND FRM011_R1.CoCode = @cocode
                                  ORDER BY FRM011_R3.OrderNo");
            dt = ee.ExecuteDataTable(sql, sqlParams);
            if (dt.Rows.Count.Equals(0))
            {
                sql = string.Format(@"SELECT DISTINCT FRM011_R3.CompanyTelephone,FRM011_R3.OrderNo
                                      FROM FRM011_R1
                                      INNER JOIN FRM011_R3 ON FRM011_R1.GroupTelephone = FRM011_R3.GroupTelephone 
	                                   AND ((FRM011_R3.StartDate IS NULL AND FRM011_R3.EndDate IS NULL)
		                               OR (FRM011_R3.StartDate IS NULL AND GETDATE() < FRM011_R3.EndDate)
		                               OR (FRM011_R3.EndDate IS NULL AND GETDATE() > FRM011_R3.StartDate)
		                               OR (FRM011_R3.StartDate IS NOT NULL AND FRM011_R3.EndDate IS NOT NULL 
			                           AND GETDATE() BETWEEN FRM011_R3.StartDate AND FRM011_R3.EndDate))
	                                   AND FRM011_R3.Status = 'Y' 
                                       WHERE ((FRM011_R1.StartDate IS NULL AND FRM011_R1.EndDate IS NULL)
		                               OR (FRM011_R1.StartDate IS NULL AND GETDATE() < FRM011_R1.EndDate)
		                               OR (FRM011_R1.EndDate IS NULL AND GETDATE() > FRM011_R1.StartDate)
		                               OR (FRM011_R1.StartDate IS NOT NULL AND FRM011_R1.EndDate IS NOT NULL 
			                           AND GETDATE() BETWEEN FRM011_R1.StartDate AND FRM011_R1.EndDate))
	                                   AND FRM011_R1.Status = 'Y' AND FRM011_R1.CoCode = '*'
                                       ORDER BY FRM011_R3.OrderNo");
                dt = ee.ExecuteDataTable(sql, sqlParams);
            }
            return dt;
        }
    }
    /// <summary>
    /// 取得傳真
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetCompanyFax(string cocode)
    {
        var sql = "";
        var sqlParams = new { cocode = cocode };
        var dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            sql = string.Format(@"SELECT DISTINCT FRM011_R2.CompanyFax,FRM011_R2.OrderNo
                                  FROM FRM011_R1
                                  INNER JOIN FRM011_R2 ON FRM011_R1.GroupFax = FRM011_R2.GroupFax 
	                              AND ((FRM011_R2.StartDate IS NULL AND FRM011_R2.EndDate IS NULL)
		                          OR (FRM011_R2.StartDate IS NULL AND GETDATE() < FRM011_R2.EndDate)
		                          OR (FRM011_R2.EndDate IS NULL AND GETDATE() > FRM011_R2.StartDate)
		                          OR (FRM011_R2.StartDate IS NOT NULL AND FRM011_R2.EndDate IS NOT NULL 
			                      AND GETDATE() BETWEEN FRM011_R2.StartDate AND FRM011_R2.EndDate))
	                              AND FRM011_R2.Status = 'Y' 
                                  WHERE ((FRM011_R1.StartDate IS NULL AND FRM011_R1.EndDate IS NULL)
		                          OR (FRM011_R1.StartDate IS NULL AND GETDATE() < FRM011_R1.EndDate)
		                          OR (FRM011_R1.EndDate IS NULL AND GETDATE() > FRM011_R1.StartDate)
		                          OR (FRM011_R1.StartDate IS NOT NULL AND FRM011_R1.EndDate IS NOT NULL 
			                      AND GETDATE() BETWEEN FRM011_R1.StartDate AND FRM011_R1.EndDate))
	                              AND FRM011_R1.Status = 'Y' AND FRM011_R1.CoCode = @cocode
                                  ORDER BY FRM011_R2.OrderNo");
            dt = ee.ExecuteDataTable(sql, sqlParams);
            if (dt.Rows.Count.Equals(0))
            {
                sql = string.Format(@"SELECT DISTINCT FRM011_R2.CompanyFax,FRM011_R2.OrderNo
                                      FROM FRM011_R1
                                      INNER JOIN FRM011_R2 ON FRM011_R1.GroupFax = FRM011_R2.GroupFax 
	                                  AND ((FRM011_R2.StartDate IS NULL AND FRM011_R2.EndDate IS NULL)
		                              OR (FRM011_R2.StartDate IS NULL AND GETDATE() < FRM011_R2.EndDate)
		                              OR (FRM011_R2.EndDate IS NULL AND GETDATE() > FRM011_R2.StartDate)
		                              OR (FRM011_R2.StartDate IS NOT NULL AND FRM011_R2.EndDate IS NOT NULL 
			                          AND GETDATE() BETWEEN FRM011_R2.StartDate AND FRM011_R2.EndDate))
	                                  AND FRM011_R2.Status = 'Y' 
                                      WHERE ((FRM011_R1.StartDate IS NULL AND FRM011_R1.EndDate IS NULL)
		                              OR (FRM011_R1.StartDate IS NULL AND GETDATE() < FRM011_R1.EndDate)
		                              OR (FRM011_R1.EndDate IS NULL AND GETDATE() > FRM011_R1.StartDate)
		                              OR (FRM011_R1.StartDate IS NOT NULL AND FRM011_R1.EndDate IS NOT NULL 
			                          AND GETDATE() BETWEEN FRM011_R1.StartDate AND FRM011_R1.EndDate))
	                                  AND FRM011_R1.Status = 'Y' AND FRM011_R1.CoCode = '*'
                                      ORDER BY FRM011_R2.OrderNo");
                dt = ee.ExecuteDataTable(sql, sqlParams);
            }
            return dt;
        }
    }

    public IEnumerable<Coabbv> GetCoabbv(string cocode)
    {
        var sql = "";
        var sqlParams = new { cocode = cocode };
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            sql = string.Format(@"select coabbv, coabbve from dcd001$master where cocode=:cocode");
            var list = ee.Query<Coabbv>(sql, sqlParams).ToList();
            return list;
        }
    }
    #endregion
}