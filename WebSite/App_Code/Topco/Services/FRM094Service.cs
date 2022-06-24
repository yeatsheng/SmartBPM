using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;

/// <summary>
/// FRM094Service 的摘要描述
/// </summary>
public class FRM094Service
{
    private readonly IDbService _dbSrv;
    public FRM094Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
    }
    /// <summary>
    /// 例行性公告部門選項資料
    /// </summary>
    /// <param name="cocode">公司別</param>
    /// <returns></returns>
    public DataTable GetRoutineAnnounceDeptno(IExecutionEngine ee, string cocode)
    {
        var sql = @"
            SELECT DeptNo, DeptName + '--' + Notice AS Deptname 
            FROM FRM094_R2 
            WHERE Cocode = @Cocode 
            ORDER BY DeptNo
        ";
        return GetFinalData(ee, sql, cocode);
    }
    /// <summary>
    /// 取得EIP公告部門選項資料
    /// </summary>
    /// <param name="ee"></param>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetEIPAnnounceDept(IExecutionEngine ee, string cocode)
    {
        var sql = "SELECT CateId, NoticeDept FROM Frm094_R1 WHERE Cocode=@Cocode ORDER BY SortNo";
        return GetFinalData(ee, sql, cocode);
    }
    /// <summary>
    /// 取得EIP公告類別選項資料
    /// </summary>
    /// <param name="ee"></param>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetEIPAnnounceClass(IExecutionEngine ee, string cocode)
    {
        var sql = "SELECT ClassNameVaue, ClassName FROM Frm094_R3 WHERE Cocode=@Cocode";
        return GetFinalData(ee, sql, cocode);
    }
    /// <summary>
    /// 取得EIP公告公司別選項資料
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetEIPAnnounceCocode(string cocode)
    {
        var sql = @"
            with dgl as (
              SELECT COCODE
              FROM DGL900
              WHERE COCODE='A'
              OR (PDBLINK NOT LIKE '*%')
              AND EIP_ACTIVE='Y'
              AND COCODE   <> 'S'
            )
            SELECT m1.COCODE,m1.COABBV
            FROM DCD001$MASTER m1
            inner join dgl on m1.cocode = dgl.cocode
            ORDER BY m1.COCODE
        ";
        object sqlParams = null;

        if (cocode == "J23")
        {
            sql = "SELECT COCODE,COABBV FROM DCD001$MASTER WHERE COCODE=:COCODE";
            sqlParams = new
            {
                COCODE = cocode
            };
        }

        //電腦程式需求單(J23-031.22.3)：表單公司別為J23(光宇工程)，發單，EIP公告公司別預設光宇工程
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString))
        {
            return ee.ExecuteDataTable(sql, sqlParams);
        }
    }
    /// <summary>
    /// 取得Email公告公司別選項資料
    /// </summary>
    /// <param name="ee"></param>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetEmailAnnounceCocode(IExecutionEngine ee, string cocode)
    {
        var sql = "SELECT EmailID, DisplayText FROM FRM094_R4 WHERE CoCode=@Cocode AND XStatus='Y'";
        var sqlParams = new
        {
            Cocode = cocode
        };
        return ee.ExecuteDataTable(sql, sqlParams);
    }

    /// <summary>
    /// 取得最後的資料
    /// </summary>
    /// <param name="sql"></param>
    /// <param name="cocode"></param>
    /// <returns></returns>
    private DataTable GetFinalData(IExecutionEngine ee, string sql, string cocode)
    {
        var result = ee.ExecuteDataTable(sql, new
        {
            Cocode = cocode
        });

        if (result != null && result.Rows.Count > 0) return result;

        result = ee.ExecuteDataTable(sql, new
        {
            Cocode = "*"
        });

        return result;
    }
}