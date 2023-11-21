using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using XFormDesigner.Framework;

/// <summary>
/// FRM006Service 的摘要描述
/// </summary>
public class FRM078Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "078";
    public FRM078Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }
    
    /// <summary>
    /// 取得會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationB(Form078Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN, formData.APP_EFORM_COMMON.IsCosignByAdd);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }
    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationA(Form078Data formData)
    {
        //預設
        var bpChainId = "supers-1";//執行長層級
        var chairman = "";
        if (formData.APP_EFORM_COMMON.Cocode=="H"|| formData.APP_EFORM_COMMON.Cocode == "H01")
        {
            bpChainId = "supers-3";
        }
        else if(IsEligibleEmpNo("T", formData.APP_EFORM_COMMON.ApplyEmpNo))
        {
            chairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman");
        }

        List<string> Users = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo).Split(';').ToList();

        if(chairman!="")
        {
            Users.Add(chairman);
        }
       
        var nextUsers = string.Join(";", Users.ToArray());

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    //判斷申請人是否為國際管理部同仁
    /// <summary>
    /// 判斷申請人是否為國際管理部同仁
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="empno"></param>
    /// <returns></returns>
    public bool IsEligibleEmpNo(string cocode, string empno)
    {
        DataTable dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.UMDBConnString))
        {
            try
            {
                dt=ee.ExecuteDataTable(string.Format(@"select cocode, empno, empnamec, location, quitdate, estatus 
                             from dcd003 
                             where cocode='{0}' and empno='{1}' and empno not like 'T%' and empno not like 'A%' 
                             and estatus <> '3' and (quitdate='' or quitdate is null)", cocode, empno));
                   
                if (dt != null && dt.Rows.Count > 0)
                    {
                        return true;
                    }              
            }
            catch (Exception EX)
            {
                throw new Exception(EX.Message);
            }
        return false;
        }
    }
}