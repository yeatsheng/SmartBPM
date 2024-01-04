using iTextSharp.text;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;

/// <summary>
/// FRM169Service 的摘要描述
/// </summary>
public class FRM169Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "169";
    public FRM169Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }
    
    /// <summary>
    /// 取得會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationA(Form169Data formData)
    {
        var Cosign = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN, formData.APP_EFORM_COMMON.IsCosignByAdd);
        List<string> Users = new List<string>();
        if (!string.IsNullOrEmpty(Cosign))
        {
            Users= Cosign.Split(';').ToList();
           
        }
          
        var nextUser = string.Join(";", Users.ToArray());
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }
    /// <summary>
    /// 取得D-受理人階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationD(Form169Data formData)
    {
        var bpChainId = "supers-6";
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.FRM169.AuditCoCode, bpChainId, formData.FRM169.AuditDeptno, formData.FRM169.AuditEmpno);
        
        if (string.IsNullOrEmpty(nextUsers))
        {
            return string.Empty;
        }
        return nextUsers;
    }
    /// <summary>
    /// 取得F-發起人階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationF(Form169Data formData)
    {
        var bpChainId = "supers-6";
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    /// <summary>
    /// 取得G-管理代表的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationG(Form169Data formData)
    {
        var nextUsers = "";
        List<string> Users=new List<string>();
        List<string> UsersTemp = new List<string>();
        
        for(int i=0;i< formData.FRM169_D1.Count;i++)
        {
            Users.Add(_procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, formData.FRM169_D1[i].BpRoleID));
        }
        if(formData.FRM169.SHAdmin!="")
        {
            Users.Add(formData.FRM169.SHAdmin);
        }
        UsersTemp= Users.Distinct().ToList();
        nextUsers = _procSrv.SortByBP(string.Join(";", UsersTemp.ToArray()));
        
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }

   

    /// <summary>
    /// 取得條文資料
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public IEnumerable<FRM169_R2> GetClause(string cocode)
    {
        var sql = "";
        var result = new List<FRM169_R2>().AsEnumerable();
        var sqlParams = new { cocode = cocode };
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            sql = string.Format(@"SELECT FRM169_R2.*
                                FROM FRM169_R1 INNER JOIN FRM169_R2 ON FRM169_R1.GroupForm = FRM169_R2.GroupForm
	                                AND ((FRM169_R2.StartDate IS NULL AND FRM169_R2.EndDate IS NULL)
		                                  OR (FRM169_R2.StartDate IS NULL AND GETDATE() < FRM169_R2.EndDate)
		                                  OR (FRM169_R2.EndDate IS NULL AND GETDATE() > FRM169_R2.StartDate)
		                                  OR (FRM169_R2.StartDate IS NOT NULL AND FRM169_R2.EndDate IS NOT NULL 
			                                AND GETDATE() BETWEEN FRM169_R2.StartDate AND FRM169_R2.EndDate))
	                                AND FRM169_R2.Status = 'Y' 
                                WHERE ((FRM169_R1.StartDate IS NULL AND FRM169_R1.EndDate IS NULL)
		                                  OR (FRM169_R1.StartDate IS NULL AND GETDATE() < FRM169_R1.EndDate)
		                                  OR (FRM169_R1.EndDate IS NULL AND GETDATE() > FRM169_R1.StartDate)
		                                  OR (FRM169_R1.StartDate IS NOT NULL AND FRM169_R1.EndDate IS NOT NULL 
			                                AND GETDATE() BETWEEN FRM169_R1.StartDate AND FRM169_R1.EndDate))
	                                AND FRM169_R1.Status = 'Y' AND FRM169_R1.CoCode = @cocode");
            if (ee.Query<FRM169_R2>(sql, sqlParams).Count().Equals(0))
            {
                sql = string.Format(@"SELECT FRM169_R2.*
                                    FROM FRM169_R1 INNER JOIN FRM169_R2 ON FRM169_R1.GroupForm = FRM169_R2.GroupForm
	                                    AND ((FRM169_R2.StartDate IS NULL AND FRM169_R2.EndDate IS NULL)
		                                      OR (FRM169_R2.StartDate IS NULL AND GETDATE() < FRM169_R2.EndDate)
		                                      OR (FRM169_R2.EndDate IS NULL AND GETDATE() > FRM169_R2.StartDate)
		                                      OR (FRM169_R2.StartDate IS NOT NULL AND FRM169_R2.EndDate IS NOT NULL 
			                                    AND GETDATE() BETWEEN FRM169_R2.StartDate AND FRM169_R2.EndDate))
	                                    AND FRM169_R2.Status = 'Y' 
                                    WHERE ((FRM169_R1.StartDate IS NULL AND FRM169_R1.EndDate IS NULL)
		                                      OR (FRM169_R1.StartDate IS NULL AND GETDATE() < FRM169_R1.EndDate)
		                                      OR (FRM169_R1.EndDate IS NULL AND GETDATE() > FRM169_R1.StartDate)
		                                      OR (FRM169_R1.StartDate IS NOT NULL AND FRM169_R1.EndDate IS NOT NULL 
			                                    AND GETDATE() BETWEEN FRM169_R1.StartDate AND FRM169_R1.EndDate))
	                                    AND FRM169_R1.Status = 'Y' AND FRM169_R1.CoCode ='*' ");
            }
            result = ee.Query<FRM169_R2>(sql, sqlParams);
        }

        return result;
    }
    /// <summary>
    /// 取得受稽核單位/人員公司別 資料
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetAuditEmpno(string cocode)
    {
        DataTable dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            string othersql = "";
            if (cocode == "H")
            {
                othersql = " or e.cocode='H01'";
            }
            var sql = string.Format(@"
                          SELECT distinct e.cocode, e.empno, e.empnamec, d.deptno, d.deptabbv, d.deptabbv ||' '|| e.empnamec as deptempnamec
                            FROM dcd003$master e, dcd002$master d 
                            WHERE e.cocode=d.cocode and e.deptno=d.deptno
                            and e.estatus <> '3' and e.quitdate is null
                             and (e.cocode='{0}' {1})
                            Order by e.cocode,d.deptno,e.empno
                                ", cocode, othersql);
            dt = ee.ExecuteDataTable(sql);
        }

        return dt;
    }
    /// <summary>
    /// 取得陪稽人員 資料
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetAccompany(string cocode)
    {
        DataTable dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            string othersql = "";
            if (cocode=="H")
            {
                othersql = " or e.cocode='H01'";
            }
               
            var sql = string.Format(@"
                          SELECT distinct e.cocode, e.empno, e.empnamec, d.deptno, d.deptabbv
                            FROM dcd003$master e, dcd002$master d 
                            WHERE e.cocode=d.cocode and e.deptno=d.deptno
                           and e.estatus <> '3' and e.quitdate is null
                             and (e.cocode='{0}' {1})
                            Order by e.cocode,d.deptno,e.empno
                                ", cocode, othersql);
            dt = ee.ExecuteDataTable(sql);
        }

        return dt;
    }
}