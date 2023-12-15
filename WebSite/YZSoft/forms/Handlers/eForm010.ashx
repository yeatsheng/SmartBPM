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
        
        string proJempID = "";
        var coCode = context.Request.QueryString["cocode"];

        if(coCode=="Z" && !string.IsNullOrEmpty(formData.FRM010.ProjNo))
        {
            proJempID = _frmSrv.GetZProjectData(formData, LoginUser);
        }
        if((coCode=="H"||coCode=="H01") && !string.IsNullOrEmpty(formData.FRM010.ProjNo))
        {
            proJempID = _frmSrv.GetAllUsersInStationP(formData,LoginUser);
        }

        switch (bpStation)
        {
            case "B":
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                break;
            case "D":
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData,LoginUser);
                break;
            case "P":
                result.DestinationUserP = proJempID;
                
                break;
            case "Finish":
                break;
            default:
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData,LoginUser);
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                result.DestinationUserP = proJempID;
                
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

        DataTable BPMlatestContractDT =_frmSrv.CheckBPMlatestContract(coCode,FormInstID,ContractCode);

        DataTable K2latestContractDT =_frmSrv.CheckK2latestContract(coCode,FormInstID,ContractCode);

        DataTable EFlatestContractDT =_frmSrv.CheckEFlatestContract(coCode,FormInstID,ContractCode);

        string tResult = "";

        if (BPMlatestContractDT.Rows.Count > 0)
        {
            tResult = BPMlatestContractDT.Rows[0]["CNT"].ToString().Trim();
        }

        if (K2latestContractDT.Rows.Count > 0)
        {
            tResult = K2latestContractDT.Rows[0]["CNT"].ToString().Trim();
        }

        if (EFlatestContractDT.Rows.Count > 0)
        {
            tResult = EFlatestContractDT.Rows[0]["CNT"].ToString().Trim();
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


    ///// <summary>
    ///// 取得蘇州專案人員
    ///// </summary>
    ///// <param name="context"></param>
    ///// <returns></returns>
    //public string GetZProjectData(HttpContext context)
    //{
    //    var coCode = context.Request.QueryString["cocode"];
    //    var proJno = context.Request.QueryString["projno"];
    //    string proJempID = "";

    //    DataTable GetGetZProjectDT = _frmSrv.GetZProjectData(proJno);

    //    if (GetGetZProjectDT.Rows.Count > 0)
    //    {
    //        for (int i = 0; i < GetGetZProjectDT.Rows.Count; i++)
    //        {
    //            proJempID += GetGetZProjectDT.Rows[i]["EMPNO"].ToString().Trim()+";";
    //        }
    //    }

    //    return proJempID;
    //}
}
