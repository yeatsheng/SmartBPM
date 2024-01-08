using iTextSharp.text;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;

/// <summary>
/// FRM163Service 的摘要描述
/// </summary>
public class FRM163Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "163";
    public FRM163Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }
    
    /// <summary>
    /// 取得會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationA(Form163Data formData)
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
    public string GetAllUsersInStationD(Form163Data formData)
    {
        var bpChainId = "supers-6";
        var nextUsers = "";// _procSrv.GetFoodChainAllUsers(FORM_ID, formData.FRM163.AuditCoCode, bpChainId, formData.FRM163.AuditDeptno, formData.FRM163.AuditEmpno);
        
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
    public string GetAllUsersInStationF(Form163Data formData)
    {
        var bpChainId = "supers-6";
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
   


    /// <summary>
    /// 取得受稽核單位/人員公司別 資料
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public IEnumerable<FRM163_NationName> GetNation()
    {
        var result = new List<FRM163_NationName>().AsEnumerable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {   
            var sql = string.Format(@"
                          SELECT SID, NationName
                            FROM [TOPCO_CONTRACT].[dbo].[IPR_NATION] 
                            ORDER BY SID");
            result= ee.Query<FRM163_NationName>(sql);
        }
        return result;
    }
    
}