<%@ WebHandler Language="C#" Class="eForm010" %>

using System;
using System.Web;
using Topco.DAL.Services.DB;
using System.Collections.Generic;
using Newtonsoft.Json;
using Topco.DAL.Services.Encrypt;
using System.Linq;
using System.Text;
using Topco.DAL;
using Topco.Utility.Services;
using System.Data;

public class eForm010 : YZServiceHandler
{
    private readonly IMsgService _msgSrv;
    private readonly FRM010Service _frmSrv;
    private readonly ProcessService _processSrv;

    public eForm010()
    {
        _msgSrv = new MsgService();
        _frmSrv = new FRM010Service(_dbSrv);
        _processSrv = new ProcessService();
    }

    public object DoTransaction(HttpContext context)//控制流程，另一檔案FRM010DestinationUser裡控制
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form010Data>(); //Form010Data強行別的class去接，formData可以接到全部的資料，表、名稱、欄位
        var result = new FRM010DestinationUser(); //關卡相關
        var bpStation = GetBPstation(); //GetBPstation會告訴你當前再哪關卡
        result.BpStation = bpStation;

        string SingFinancial = "";
        var coCode = context.Request.QueryString["cocode"];

        if (_frmSrv.GetBPRoleFinAdmin(coCode) != _frmSrv.GetBPRoleFinEndorsementAdmin(coCode)) { SingFinancial = "Y"; }

        switch (bpStation)
        {
            case "B":
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                break;
            case "D":
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData,LoginUser);
                break;
            case "P":
                result.DestinationUserP = _frmSrv.GetAllUsersInStationP(formData, formData.APP_EFORM_COMMON.ApplyEmpNo, result.DestinationUserD);

                break;
            case "Finish":
                break;
            default:
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData,LoginUser);
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                result.DestinationUserP = _frmSrv.GetAllUsersInStationP(formData, formData.APP_EFORM_COMMON.ApplyEmpNo, result.DestinationUserD);
                result.SignFinManager = SingFinancial;

                break;
        }

        return result;
    }

    /// <summary>
    /// 取得文件信質
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public string GetDocumentType(HttpContext context)
    {

        var coCode = context.Request.QueryString["cocode"];
        var sealTypeId = context.Request.QueryString["SealTypeid"];

        DataTable DocumentTypeDT =_frmSrv.GetDocumentType(coCode,sealTypeId);

        string tResult = "";

        if (DocumentTypeDT.Rows.Count > 0)
        {
            for (int i = 0; i < DocumentTypeDT.Rows.Count; i++)
            {

                if (i != DocumentTypeDT.Rows.Count - 1)
                    tResult += DocumentTypeDT.Rows[i]["DocumentTypeId"].ToString().Trim() + "Φ" + DocumentTypeDT.Rows[i]["DocumentType"].ToString().Trim() + "§";
                else
                    tResult += DocumentTypeDT.Rows[i]["DocumentTypeId"].ToString().Trim() + "Φ" + DocumentTypeDT.Rows[i]["DocumentType"].ToString().Trim();

            }

        }

        return tResult;
    }

    /// <summary>
    /// 取得合約案號
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public string GetContractCode(HttpContext context)
    {

        var coCode = context.Request.QueryString["cocode"];
        var FormInstID = context.Request.QueryString["FormInstID"];

        DataTable BPMContractCodeDT =_frmSrv.GetBPMContractCode(coCode,FormInstID);

        DataTable K2ContractCodeDT =_frmSrv.GetK2ContractCode(coCode,FormInstID);

        DataTable EFContractCodeDT =_frmSrv.GetEFContractCode(coCode,FormInstID);

        string tResult = "";


        if (BPMContractCodeDT.Rows.Count > 0)
        {
            tResult = BPMContractCodeDT.Rows[0]["ContractCode"].ToString().Trim();
        }

        if (K2ContractCodeDT.Rows.Count > 0)
        {
            tResult = K2ContractCodeDT.Rows[0]["ContractCode"].ToString().Trim();
        }

        if (EFContractCodeDT.Rows.Count > 0)
        {
            tResult = EFContractCodeDT.Rows[0]["ContractCode"].ToString().Trim();
        }

        return tResult;
    }

    /// <summary>
    /// 計算該合約撰擬及審閱單被使用次數
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public string CountContractUse(HttpContext context)
    {

        var coCode = context.Request.QueryString["cocode"];
        var FormInstID = context.Request.QueryString["FormInstID"];

        DataTable BPMContractUsageCountDT =_frmSrv.GetBPMContractUsageCount(coCode,FormInstID);

        DataTable k2ContractUsageCountDT =_frmSrv.Getk2ContractUsageCount(coCode,FormInstID);

        DataTable EFContractUsageCountDT =_frmSrv.GetEFContractUsageCount(coCode,FormInstID);

        string tResultBPM = "0";
        string tResultK2 = "0";
        string tResultEF = "0";
        int tResultsum = 0;

        if (BPMContractUsageCountDT.Rows.Count > 0)
        {
            tResultBPM = BPMContractUsageCountDT.Rows[0]["CNT"].ToString().Trim();
        }


        if (k2ContractUsageCountDT.Rows.Count > 0)
        {
            tResultK2 = k2ContractUsageCountDT.Rows[0]["CNT"].ToString().Trim();
        }


        if (EFContractUsageCountDT.Rows.Count > 0)
        {
            tResultEF = EFContractUsageCountDT.Rows[0]["CNT"].ToString().Trim();
        }

        tResultsum = Convert.ToInt16(tResultBPM) + Convert.ToInt16(tResultK2) + Convert.ToInt16(tResultEF);

        return tResultsum.ToString();
    }

    /// <summary>
    /// 檢核該合約表單是否為該「合約案號」的最新合約表單
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public string ChecklatestContract(HttpContext context)
    {

        var coCode = context.Request.QueryString["cocode"];
        var FormInstID = context.Request.QueryString["FormInstID"];
        var ContractCode = context.Request.QueryString["ContractCode"];

        DataTable latestContractDT =_frmSrv.ChecklatestContract(coCode,FormInstID,ContractCode);   
        DataTable EFlatestContractDT =_frmSrv.CheckEFlatestContract(coCode,FormInstID,ContractCode);

        string tResult = "";

        if (latestContractDT.Rows.Count > 0)
        {
            tResult = latestContractDT.Rows[0]["FormInstID"].ToString().Trim();
        }

        if (EFlatestContractDT.Rows.Count > 0)
        {
            tResult = EFlatestContractDT.Rows[0]["FormInstID"].ToString().Trim();
        }

        return tResult;
    }


    /// <summary>
    /// 取得合約表單法務承辦
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public string GetLegal(HttpContext context)
    {

        var coCode = context.Request.QueryString["cocode"];
        var FormInstID = context.Request.QueryString["FormInstID"];

        DataTable BPMLegalSalesDT =_frmSrv.GetBPMLegal(coCode,FormInstID);

        DataTable K2LegalSalesDT =_frmSrv.GetK2Legal(coCode,FormInstID);

        DataTable EFLegalSalesDT =_frmSrv.GetEFLegal(coCode,FormInstID);

        string tResult = "";

        if (BPMLegalSalesDT.Rows.Count > 0)
        {
            tResult = BPMLegalSalesDT.Rows[0]["LSID"].ToString().Trim();
        }

        if (K2LegalSalesDT.Rows.Count > 0)
        {
            tResult = K2LegalSalesDT.Rows[0]["LSID"].ToString().Trim();
        }

        if (EFLegalSalesDT.Rows.Count > 0)
        {
            tResult = EFLegalSalesDT.Rows[0]["LSID"].ToString().Trim();
        }

        bool checkEmpQuit = _processSrv.IsEmployeeQuit("A",tResult);//固定帶A公司避免其他公司無法務虛擬工號問題

        if(checkEmpQuit==true){tResult = "";}

        return tResult;
    }

    /// <summary>
    /// 取得合約表單業務人員
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public string GetSales(HttpContext context)
    {

        var coCode = context.Request.QueryString["cocode"];
        var FormInstID = context.Request.QueryString["FormInstID"];

        DataTable BPMSalesDT =_frmSrv.GetBPMSales(coCode,FormInstID);

        DataTable K2SalesDT =_frmSrv.GetK2Sales(coCode,FormInstID);

        DataTable EFSalesDT =_frmSrv.GetEFSales(coCode,FormInstID);

        string tResult = "";

        if (BPMSalesDT.Rows.Count > 0)
        {
            tResult = BPMSalesDT.Rows[0]["SalesID"].ToString().Trim();
        }

        if (K2SalesDT.Rows.Count > 0)
        {
            tResult = K2SalesDT.Rows[0]["SalesID"].ToString().Trim();
        }

        if (EFSalesDT.Rows.Count > 0)
        {
            tResult = EFSalesDT.Rows[0]["SalesID"].ToString().Trim();
        }

        bool checkEmpQuit = _processSrv.IsEmployeeQuit(coCode,tResult);

        if(checkEmpQuit==true){tResult = "";}

        return tResult;
    }

    /// <summary>
    /// 更新合約的用印狀態
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public string UpDateConTract(HttpContext context)
    {
        var coCode = context.Request.QueryString["cocode"];
        var ContractCode = context.Request.QueryString["ContractCode"];
        var SignetStatus = context.Request.QueryString["SignetStatus"];

        string tResult = "";

        DataTable UpDateConTractDT =_frmSrv.UpDateConTract(coCode,ContractCode,SignetStatus);
        if (UpDateConTractDT.Rows.Count > 0)
        {
            tResult = "UpdateCompleted";
        }

        return tResult;
    }

    /// <summary>
    /// 取得執行秘書
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public string GetBPRoleSeal(HttpContext context)
    {
        var coCode = context.Request.QueryString["cocode"];
        string SealID = "";

        DataTable GetBPRoleSealDT = _frmSrv.GetBPRoleSeal(coCode);

        if (GetBPRoleSealDT.Rows.Count > 0)
        {
            SealID = GetBPRoleSealDT.Rows[0]["MemberEmpNo"].ToString().Trim();
        }

        return SealID;
    }

    /// <summary>
    /// 取得上海(T)人事承辦
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public string GetBPRoleHR(HttpContext context)
    {
        var coCode = context.Request.QueryString["cocode"];
        string HRID = "";

        DataTable GetBPRoleHRDT = _frmSrv.GetBPRoleHR(coCode);

        if (GetBPRoleHRDT.Rows.Count > 0)
        {
            HRID = GetBPRoleHRDT.Rows[0]["MemberEmpNo"].ToString().Trim();
        }

        return HRID;
    }
    /// <summary>
    /// 取得上海(T)關務部門負責人
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public string GetBPRoleCDL(HttpContext context)
    {
        //「文件性質」選擇報關文件(代碼為v2.5)，新增上海(T)關務部門負責人(簽核角色：CustomsDeptLeader)為第一位會簽人員
        var coCode = context.Request.QueryString["cocode"];
        string CDL = "";

        DataTable GetBPRoleCDL = _frmSrv.GetBPRoleCDL(coCode);

        if (GetBPRoleCDL.Rows.Count > 0)
        {
            CDL = GetBPRoleCDL.Rows[0]["MemberEmpNo"].ToString().Trim();
        }

        return CDL;
    }


    public string Checklegal(HttpContext context)
    {
        var coCode = context.Request.QueryString["cocode"];
        var empno = context.Request.QueryString["empno"];
        bool islegal = _frmSrv.Checklegal(coCode,empno);
        string tResult = "";
        if (islegal) { tResult = "allowed"; }

        return tResult;
    }



}
