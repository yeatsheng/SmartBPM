<%@ WebHandler Language="C#" Class="eForm106" %>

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

public class eForm106 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly IEncryptService _encryptSrv;
    private readonly IConfigService _configSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private readonly ILogService _logSrv;
    private readonly IMsgService _msgSrv;
    private readonly FRM106Service _frmSrv;
    private readonly ProcessService _processSrv;

    public eForm106()
    {

        _dbSrv = new DbService();
        _encryptSrv = new EncryptService();
        _configSrv = new ConfigService();
        _bpmClientSrv = new BPMClientService();
        _logSrv = new LogService();
        _msgSrv = new MsgService();
        _frmSrv = new FRM106Service(_dbSrv);
        _processSrv = new ProcessService();
    }
    public object DoTransaction(HttpContext context)//控制流程，另一檔案FRM106DestinationUser裡控制
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form106Data>(); //Form106Data強行別的class去接，formData可以接到全部的資料，表、名稱、欄位
        var result = new FRM106DestinationUser(); //關卡相關
        var bpStation = GetBPstation(); //GetBPstation會告訴你當前再哪關卡
        result.BpStation = bpStation;
        var FormInstID = formData.FRM106.FormInstID;
        //var resultFrm106 = new FRM106(); //主表

        switch (bpStation)
        {
            case "":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.DestinationUserL = _frmSrv.GetAllUsersInStationL(formData);
                break;
            case "A":
            case "B":
            case "C":
            case "D":
                result.DestinationUserL = _frmSrv.GetAllUsersInStationL(formData);
                break;
            case "L":
                result.DestinationUserL = _frmSrv.GetAllUsersInStationL(formData);
                break;
            case "Finish":
                break;
            default:
                //result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                //result.DestinationUserL = _frmSrv.GetAllUsersInStationL(formData);
                break;

        }


        if (bpStation == "B")//法務主管(B)關卡 且 「合約案號」為空：送單後寫入合約資料
        {
            string ContractRequirementIdValue = formData.FRM106.ContractRequirementId;
            string ContractCodeValue = formData.FRM106.ContractCode;
            if (ContractRequirementIdValue == "1" || ContractCodeValue == "")
            {
                //_frmSrv.INSERT_CONTRACTCONTRACT(formData, LoginUser);
                //result.AfterInsertContractCode = _frmSrv.INSERT_CONTRACTCONTRACT(formData, LoginUser);
                try
                {
                    _frmSrv.INSERT_CONTRACTCONTRACT(formData, LoginUser);
                }
                catch (Exception ex)
                {
                    // 记录异常信息
                    Console.WriteLine("Error in DoTransaction: " + ex.Message);
                }



            }
            if (ContractRequirementIdValue == "2") //2 – 既有合約(續約、增補、終止)-接續前一案號
            {
                _frmSrv.UPDATE_CONTRACTCONTRACT(formData, LoginUser);

            }

        }

        return result;
    }

    //public string DoTransactionFRM106(HttpContext context)
    //{
    //    var yzReq = new YZRequest(context);
    //    var formData = yzReq.GetFromPostData<Form106Data>();
    //    var result = new FRM106DestinationUser(); //關卡相關
    //    var bpStation = GetBPstation(); //GetBPstation會告訴你當前再哪關卡
    //    result.BpStation = bpStation;
    //    var FormInstID = formData.FRM106.FormInstID;
    //    var resultFrm106 = new FRM106(); //主表
    //    var value106 = "TESTHADLERS";

    //    if (bpStation == "B")//法務主管(B)關卡 且 「合約案號」為空：送單後寫入合約資料
    //    {
    //        string ContractRequirementIdValue = formData.FRM106.ContractRequirementId;
    //        string ContractCodeValue = formData.FRM106.ContractCode;
    //        if (ContractRequirementIdValue == "1" || ContractCodeValue == "")
    //        {
    //            _frmSrv.INSERT_CONTRACTCONTRACT(formData, LoginUser);
    //            //value106 = _frmSrv.INSERT_CONTRACTCONTRACT(formData, LoginUser);
    //            //resultFrm106.AfterInsertContractCode = _frmSrv.INSERT_CONTRACTCONTRACT(formData, LoginUser);

    //        }
    //        if (ContractRequirementIdValue == "2") //2 – 既有合約(續約、增補、終止)-接續前一案號
    //        {
    //            _frmSrv.UPDATE_CONTRACTCONTRACT(formData, LoginUser);

    //        }

    //    }
    //    //return resultFrm106;
    //    return value106;

    //}




    //主要是將自動完成的CatchName換掉，來達到資料的替換
    public void GetFrom(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cacheName = yz.GetString("cacheName", "");
        var empno = yz.GetString("empno");
        var cocode = yz.GetString("cocode");
        //var cocode = "A";
        var dt = _frmSrv.GetFrom(empno, cocode);
        HttpContext.Current.Session[cacheName] = dt;
    }

    public void GetEmpData(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cacheName = yz.GetString("cacheName", "");
        var empno = yz.GetString("empno");
        var cocode = yz.GetString("cocode");
        //var cocode = "A";
        var dt = _frmSrv.GetFrom(empno, cocode);
        HttpContext.Current.Session[cacheName] = dt;

    }

    public string GetCnt(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cacheName = yz.GetString("cacheName", "");
        var ContractCode = yz.GetString("ContractCode");
        var cocode = yz.GetString("cocode");
        //var cocode = "A";
        //var dt = _frmSrv.GetCnt(cocode, ContractCode);
        //HttpContext.Current.Session[cacheName] = dt;
        var val12 = _frmSrv.GetCnt(cocode,ContractCode);
        //return _frmSrv.GetCnt(cocode,ContractCode);
        return val12;
    }

    //205
    public System.Data.DataTable GetDeptList(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cocode = yz.GetString("newcocode");
        return _frmSrv.GetDeptList(cocode);
    }

}
