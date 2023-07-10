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
                        select ContractCode from FRM106 where CoCode ='{0}' and  FormInstID ='{1}' 
                                     ", cocode, FormInstID);
            return ee.ExecuteDataTable(sql);
        }
    }

    public DataTable GetK2ContractCode(string cocode, string FormInstID)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
        {
            var sql = string.Format(@"
                        select ContractCode from FRM106 where CoCode ='{0}' and  FormInstID ='{1}' 
                                     ", cocode, FormInstID);
            return ee.ExecuteDataTable(sql);
        }
    }

    public DataTable GetEFContractCode(string cocode, string FormInstID)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EasyFlowConnString))
        {
            var sql = string.Format(@"
                        select contractcode from odmga106 where (cocode ='HXX' or cocode ='H01') and  odmga106002 ='{1}' 
                                     ", cocode, FormInstID);
            return ee.ExecuteDataTable(sql);
        }
    }

    public DataTable GetBPMContractUsageCount(string cocode, string AttachForm)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                        select COUNT(*) AS CNT FROM FRM010,BPMDB.dbo.BPMInstTasks,TOPCO_BPM.dbo.APP_EFORM_COMMON
                        where 1=1
                        and FRM010.TaskID = BPMInstTasks.TaskID
                        and FRM010.TaskID =　APP_EFORM_COMMON.TaskID
                        and BPMInstTasks.State <>'Deleted'
                        and FRM010.CoCode ='{0}'
                        and APP_EFORM_COMMON.AttachForm ='{1}' 
                                     ", cocode, AttachForm);
            return ee.ExecuteDataTable(sql);
        }
    }

    public DataTable Getk2ContractUsageCount(string cocode, string AttachForm)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
        {
            var sql = string.Format(@"
                        
              SELECT COUNT(*) AS CNT FROM FRM010 
              WHERE COCODE='{0}' AND AttachList='{1}' AND (Status <> 'DELETED' AND Status <> 'TEMPORARY')
 
                                     ", cocode, AttachForm);
            return ee.ExecuteDataTable(sql);
        }
    }

    public DataTable GetEFContractUsageCount(string cocode, string AttachForm)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EasyFlowConnString))
        {
            var sql = string.Format(@"
                        
              SELECT COUNT(*) AS CNT FROM odmga011,resda
              WHERE cocode='{0}' AND attachlist='{1}' 
             and odmga011.odmga011001 = resda.resda001
             and odmga011.odmga011002 = resda.resda002
             and resda.resda021 <>'4'
 
                                     ", cocode, AttachForm);
            return ee.ExecuteDataTable(sql);
        }
    }

    public DataTable CheckBPMlatestContract(string cocode, string AttachForm, string ContractCode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                        select COUNT(*) AS CNT FROM FRM106,BPMDB.dbo.BPMInstTasks,TOPCO_BPM.dbo.APP_EFORM_COMMON
                        where 1=1
                        and FRM106.TaskID = BPMInstTasks.TaskID
                        and FRM106.TaskID =　APP_EFORM_COMMON.TaskID
                        and BPMInstTasks.State ='Approved'
                        and FRM106.CoCode ='{0}'
                        and FRM106.FormInstID ='{1}'
                        and FRM106.ContractCode ='{2}' 
                                     ", cocode, AttachForm, ContractCode);
            return ee.ExecuteDataTable(sql);
        }
    }

    public DataTable CheckK2latestContract(string cocode, string AttachForm, string ContractCode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
        {
            var sql = string.Format(@"
                        select COUNT(*) AS CNT FROM FRM106
                        where 1=1
                        and FRM106.Status ='FILED'
                        and FRM106.Action = 'FINISH'
                        and FRM106.CoCode ='{0}'
                        and FRM106.FormInstID ='{1}'
                        and FRM106.ContractCode ='{2}' 
                                     ", cocode, AttachForm, ContractCode);
            return ee.ExecuteDataTable(sql);
        }
    }

    public DataTable CheckEFlatestContract(string cocode, string AttachForm, string ContractCode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EasyFlowConnString))
        {
            var sql = string.Format(@"
                        select COUNT(*) AS CNT from odmga106,resda 

                        where (cocode ='HXX' or cocode ='H01')
                        and odmga106.odmga106001 = resda.resda001
                        and odmga106.odmga106002 = resda.resda002
                        and odmga106.odmga106002 ='{1}'
                        and odmga106.contractcode ='{2}'
                        and resda.resda021='2'
                                     ", cocode, AttachForm, ContractCode);
            return ee.ExecuteDataTable(sql);
        }
    }

    public DataTable GetBPMLegalSales(string cocode, string FormInstID)
    {//LegalEmpNo SalesmanEmpNo
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                        select LegalEmpNo+':'+SalesmanEmpNo as LSID from FRM106 where CoCode ='{0}' and  FormInstID ='{1}' 
                                     ", cocode, FormInstID);
            return ee.ExecuteDataTable(sql);
        }
    }

    public DataTable GetK2LegalSales(string cocode, string FormInstID)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
        {
            var sql = string.Format(@"
                        select AssignUser as LSID from FRM106 where CoCode ='{0}' and  FormInstID ='{1}' 
                                     ", cocode, FormInstID);
            return ee.ExecuteDataTable(sql);
        }
    }

    public DataTable GetEFLegalSales(string cocode, string FormInstID)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EasyFlowConnString))
        {
            var sql = string.Format(@"
                        select assignuser+':'+sempno as LSID from odmga106 where (cocode ='HXX' or cocode ='H01') and  odmga106002 ='{1}' 
                                     ", cocode, FormInstID);
            return ee.ExecuteDataTable(sql);
        }
    }

}