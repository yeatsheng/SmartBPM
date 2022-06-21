using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;

/// <summary>
/// FRM049Service 的摘要描述
/// </summary>
public class FRM049Service
{
    private readonly IDbService _dbSrv;
    public FRM049Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
    }

    /// <summary>
    /// 取得公司別資料
    /// </summary>
    /// <returns></returns>
    public DataTable GetCocodeDataTable(string cocode = "")
    {
        var str = !string.IsNullOrEmpty(cocode) ? " AND COCODE=:COCODE " : " ";
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = string.Format(@"SELECT COCODE, COABBV FROM DCD001$MASTER WHERE EIP_ACTIVE='Y'" + str + "ORDER BY COCODE");
            var sqlParams = new { COCODE = cocode };
            return ee.ExecuteDataTable(sql,sqlParams);
        }
    }
    /// <summary>
    /// 取得姓名(工號)資料
    /// </summary>
    /// <param name="cocode">公司別</param>
    /// <param name="empno">工號</param>
    /// <returns></returns>
    public DataTable BindEmployee(string cocode, string empno = "")
    {
        var str = !string.IsNullOrEmpty(empno) ? " AND E.EMPNO=:EMPNO " : " ";
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = string.Format(@"SELECT E.COCODE,E.EMPNO,E.EMPNAMEC,E.EMPNAMEC||'('||E.EMPNO||')' EMPLOYEE, E.DEPTNO, D.DEPTABBV, E.LEADER, E.DUTYSCRIPT, E.DCLASS, 
                                    E.JOB_TYPE FROM DCD003$MASTER E, DCD002$MASTER D 
                                    WHERE E.COCODE=D.COCODE AND E.DEPTNO=D.DEPTNO 
                                    AND E.DEPTNO NOT LIKE '*%' AND E.QUITDATE IS NULL AND E.ESTATUS <> '3' AND 
                                    E.EMPNO NOT IN ('00002','00003') 
                                    AND E.EMPNO NOT LIKE '?%' AND E.EMPNO NOT LIKE '*%' AND E.EMPNO NOT LIKE '#%' 
                                    AND E.EMPNO NOT LIKE '!%' AND E.EMPNO NOT LIKE '*%' 
                                    AND E.COCODE=:COCODE" + str + "ORDER BY E.DEPTNO, E.EMPNO");
            var sqlParams = new { COCODE = cocode, EMPNO = empno };
            return ee.ExecuteDataTable(sql, sqlParams);
        }
    }
    /// <summary>
    /// 取得單位部門資料
    /// </summary>
    /// <param name="cocode">公司別</param>
    /// <returns></returns>
    public DataTable GetDeptnoDataTable(string cocode = "",string deptno = "")
    {
        var str = string.Empty;
        str += !string.IsNullOrEmpty(cocode) ? " AND D.COCODE=:COCODE " : " ";
        str += !string.IsNullOrEmpty(deptno) ? " AND D.DEPTNO=:DEPTNO " : " ";
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = string.Format(@"SELECT DISTINCT D.COCODE, D.DEPTNO, D.DEPTABBV, REPLACE(D.LEADER,'?','0') LEADER,E.EMPNAMEC FROM DCD002$MASTER D, DCD003$MASTER E WHERE
                                    D.COCODE=E.COCODE AND D.LEADER=E.EMPNO AND D.STATUS='1'" + str + "ORDER BY D.DEPTNO");
            var sqlParams = new { COCODE = cocode , DEPTNO=deptno };
            return ee.ExecuteDataTable(sql,sqlParams);
        }
    }
    /// <summary>
    /// 取得職務類別資料
    /// </summary>
    public string GetJobTypeNamec(int JobType)
    {
        string[] array = { "", "行政", "業務", "工程" };
        return array[JobType];
    }
    /// <summary>
    /// 取得中文姓名資料
    /// </summary>
    /// <param name="cocode">公司別</param>
    /// <param name="empno">工號</param>
    /// <returns></returns>
    public string GetEmpName(string cocode, string empno)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = string.Format(@"Select empnamec from dcd003$master where cocode=:cocode and empno=:empno");
            var sqlParams = new { cocode = cocode, empno = empno };
            return ee.ExecuteDataTable(sql, sqlParams).Rows[0]["empnamec"].ToString();
        }
    }
    /// <summary>
    /// 取得職等資料
    /// </summary>
    public DataTable DCLASSInitialize()
    {
        DataTable dt = new DataTable();
        dt.Columns.Add("Value", typeof(string));
        dt.Columns.Add("Text", typeof(string));
        DataRow row = null;
        string Tempi = "";

        for (int i = 0; i <= 14; i++)
        {
            row = dt.NewRow();
            if (i < 10)
                Tempi = i.ToString().PadLeft(2, '0');
            else
                Tempi = i.ToString();
            row["Value"] = Tempi;
            if(i > 0)
                row["Text"] = GetDClassNamec(i)+"職等";
            dt.Rows.Add(row);
        }
        return dt;
    }
    /// <summary>
    /// 取得職稱資料
    /// </summary>
    /// <param name="cocode">公司別</param>
    /// <returns></returns>
    public DataTable ddlDutyBind(string cocode)
    {
        var str = cocode.Equals("Z") ? " Cocode IN ('" + cocode + "') " : " Cocode IN ('*','" + cocode + "') ";
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"SELECT DutyScript FROM FRM049_R1 WHERE " + str + " AND XStatus='Y' ORDER BY SortID");
            return ee.ExecuteDataTable(sql);
        }
    }
    /// <summary>
    /// 將數字職等轉成中文職等
    /// </summary>
    public string GetDClassNamec(int DCalss)
    {
        string[] array = { "", "一", "二", "三", "四", "五", "六", "七", "八", "九", "十", "十一", "十二", "十三", "十四" };
        return array[DCalss];
    }
    /// <summary>
    /// 取得上層主管資料
    /// </summary>
    /// <param name="cocode">公司別</param>
    /// <returns></returns>
    public DataTable GetLeaderDataTable(string cocode = "")
    {
        var str = !string.IsNullOrEmpty(cocode) ? " and cocode=:cocode " : " ";
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = string.Format(@"select empno,empnamec from dcd003$master where 1=1" + str + "and quitdate is null and empno not like '*%' and empno not like '?%' and empno not like '#%' and empno not like '!%'");
            var sqlParams = new { cocode = cocode};
            return ee.ExecuteDataTable(sql, sqlParams);
        }
    }
}