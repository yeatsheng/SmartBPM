using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;

/// <summary>
/// FRM010Service 的摘要描述
/// </summary>
public class FRM010Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "010";

    public FRM010Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }

    /// <summary>
    /// 取得所有會簽人員資料
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="LoginUser"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns>
    public string GetAllUsersInStationD(Form010Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN);

        if (string.IsNullOrEmpty(nextUser)) return string.Empty;

        return nextUser;
    }
    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    //public string GetAllUsersInStationB(Form010Data formData)
    //{
    //    if (formData.FRM010.ApplicationType != "1") return string.Empty;
    //    var bpChainId = "supers-6";//(部門主管)
    //    var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
        
    //    return nextUsers;

    //}

  
    public DataTable GetSealType(string cocode) 
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                        select SealTypeId,SealType from FRM010_R1 where CoCode ='{0}' and Status ='Y' group by SealTypeOrderNo,SealTypeId,SealType order by SealTypeOrderNo
                                     ", cocode);

            return ee.ExecuteDataTable(sql);

        }

    }

    public DataTable GetDocumentType(string cocode,string SealTypeId)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                        select DocumentTypeId,DocumentType from FRM010_R1 where CoCode ='{0}' and Status ='Y'  and SealTypeId ='{1}' order by DocumentTypeOrderNo
                                     ", cocode, SealTypeId);

            return ee.ExecuteDataTable(sql);

        }

    }

    public DataTable GetBPMContractCode(string cocode, string FormInstID)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                        select FormInstID from FRM106 where CoCode ='{0}' and  FormInstID ='{1}' 
                                     ", cocode, FormInstID);
            return ee.ExecuteDataTable(sql);
        }
    }

    public DataTable GetK2ContractCode(string cocode, string FormInstID)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
        {
            var sql = string.Format(@"
                        select FormInstID from FRM106 where CoCode ='{0}' and  FormInstID ='{1}' 
                                     ", cocode, FormInstID);
            return ee.ExecuteDataTable(sql);
        }
    }

    public DataTable GetEFContractCode(string cocode, string FormInstID)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EasyFlowConnString))
        {
            var sql = string.Format(@"
                        select odmga106002 from odmga106 where (cocode ='HXX' or cocode ='H01') and  odmga106002 ='{1}' 
                                     ", cocode, FormInstID);
            return ee.ExecuteDataTable(sql);
        }
    }

}