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

        var result = new FRM106DestinationUser(); //關卡相關
        var bpStation = GetBPstation(); //GetBPstation會告訴你當前再哪關卡
        result.BpStation = bpStation;

        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form106Data>();

        string ContractRequirementIdValue = formData.FRM106.ContractRequirementId;
        if (bpStation == "B" )//法務主管(B)關卡 且 「合約案號」為空：送單後寫入合約資料
        {
            //string ContractRequirementIdValue = formData.FRM106.ContractRequirementId;
            string ContractCodeValue = formData.FRM106.ContractCode; //因為這裡是空所以重撈一次合約號碼，因為沒有databind抓不到
            if (ContractRequirementIdValue == "1" || ContractCodeValue == "" || ContractRequirementIdValue == "3")//0126新增需求=3判斷
            {
                try
                {
                    //js的applyDoTransactionu案號為空有先執行ContractCodeDoTransaction，底下先隱藏不執行insert
                    //_frmSrv.INSERT_CONTRACTCONTRACT(formData, LoginUser);

                }
                catch (Exception ex)
                {

                }

            }
            if (ContractRequirementIdValue == "2") //2 – 既有合約(續約、增補、終止)-接續前一案號
            {
                //20231211改為非[既有合約]、[接續] //20240523再改成相反邏輯
                _frmSrv.UPDATE_CONTRACTCONTRACT(formData, LoginUser);

            }

        }
        //if (bpStation == "B" && ContractRequirementIdValue == "2")//ContractRequirementIdValue無值改在TOPCO.FnBeforeSubmit值行傳值
        //{
        //    //20240524測試需求=3執行insert語法看是否status更新為4，因為選取接續前一案號原先status=5
        //    //_frmSrv.INSERT_CONTRACTCONTRACT(formData, LoginUser);
        //    _frmSrv.UPDATE_CONTRACTCONTRACT(formData, LoginUser);
        //}


        //20240523開放寫finish
        if (bpStation == "FINISH")
        {
            _frmSrv.FINISHUPDATE_CONTRACTCONTRACT(formData, LoginUser);
        }

        return new RespData
        {
            success = true,
            DestinationUserL = _frmSrv.GetAllUsersInStationL(formData),
            cosignusers = _frmSrv.GetAllUsersInStationA(formData),
        };
    }

    public object UPDATEtoCONTRACTCONTRACT(HttpContext context)
    {

        var result = new FRM106DestinationUser(); //關卡相關
        var bpStation = GetBPstation(); //GetBPstation會告訴你當前再哪關卡
        result.BpStation = bpStation;

        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form106Data>();
        var caseNumberElement = yzReq.GetString("caseNumberElement");
        var Title = yzReq.GetString("Title");
        var CoCode = yzReq.GetString("CoCode");
        var LegalTaker = yzReq.GetString("LegalTaker");
        var LegalTakerName = yzReq.GetString("LegalTakerName");
        //Title, CoCode, LegalTaker, LegalTakerName
        _frmSrv.UPDATE_CONTRACTCONTRACT123(caseNumberElement,Title, CoCode, LegalTaker, LegalTakerName);
        return true;
    }

    public object ContractCodeDoTransaction(HttpContext context)
    {

        var result = new FRM106DestinationUser(); //關卡相關
        var bpStation = GetBPstation(); //GetBPstation會告訴你當前再哪關卡
        result.BpStation = bpStation;
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form106Data>();

        if (bpStation == "B" )//法務主管(B)關卡 且 「合約案號」為空：送單後寫入合約資料
        {
            string ContractRequirementIdValue = formData.FRM106.ContractRequirementId;
            string ContractCodeValue = formData.FRM106.ContractCode; //因為這裡是空所以重撈一次合約號碼，因為沒有databind抓不到
            if (ContractRequirementIdValue == "1" || ContractCodeValue == "" || ContractRequirementIdValue == "3")//0126新增需求=3
            {
                try
                {
                    _frmSrv.INSERT_CONTRACTCONTRACT(formData, LoginUser);

                }
                catch (Exception ex)
                {

                }

            }
            if (ContractRequirementIdValue == "2") //2 – 既有合約(續約、增補、終止)-接續前一案號
            {//20031211改為非[既有合約]、[接續] 20240326再改回選擇[既有合約]、[接續前一案號]
                _frmSrv.UPDATE_CONTRACTCONTRACT(formData, LoginUser);

            }
        }

        return new RespData
        {
            success = true,
            DestinationUserL = _frmSrv.GetAllUsersInStationL(formData),
            cosignusers = _frmSrv.GetAllUsersInStationA(formData),
        };

        //return result;
    }
    class RespData
    {
        public bool success { get; set; }
        public string DestinationUserL { get; set; }
        public string cosignusers { get; set; }

    }
    public object GetDBOldCosignUsers(HttpContext context)//單號取會簽
    {
        var yz = new YZRequest(context);
        var cocode = yz.GetString("cocode", "A");
        //var empno = yz.GetString("empno");
        var FormInstIDValue = yz.GetString("FormInstIDValue", "");
        var formData = yz.GetFromPostData<Form106Data>();
        //var FormInstID = formData.FRM106.FormInstID;
        return new RespData1
        {
            success = true,
            cosignusers = _frmSrv.GetDBOldCosignUsers(FormInstIDValue)

            //cosignusers = _frmSrv.GetAllUsersInStationA(formData)
        };
    }
    class RespData1
    {
        public bool success { get; set; }
        public string cosignusers { get; set; }

    }
    //public object GetAPP_EFORM_COSIGN_CosignUsers(HttpContext context)
    //{
    //    var yz = new YZRequest(context);
    //    var cocode = yz.GetString("cocode", "A");
    //    var FormInstIDValue = yz.GetString("FormInstIDValue", "");
    //    var formData = yz.GetFromPostData<Form106Data>();

    //    List<CosignUserInfo> cosignUsers = _frmSrv.GetAPP_EFORM_COSIGN_CosignUsers(FormInstIDValue);

    //    return new RespData3
    //    {
    //        success = true,
    //        cosignusers = cosignUsers
    //    };
    //}

        public object GetAPP_EFORM_COSIGN111(HttpContext context)//單號取會簽APP_EFORM_COSIG
        {
            var yz = new YZRequest(context);
            var cocode = yz.GetString("cocode", "A");
            //var empno = yz.GetString("empno");
            var FormInstIDValue = yz.GetString("FormInstIDValue", "");
            var formData = yz.GetFromPostData<Form106Data>();
            //var FormInstID = formData.FRM106.FormInstID;
            return new RespData3
            {
                success = true,
                cosignusers = _frmSrv.GetAPP_EFORM_COSIGN_CosignUsers(FormInstIDValue)

                //cosignusers = _frmSrv.GetAllUsersInStationA(formData)
            };
        }
        class RespData3
        {
            public bool success { get; set; }
            public string cosignusers { get; set; }

        }



    






    public object GetDBOldFormInstIDVal(HttpContext context)
    {
        try
        {
            var yz = new YZRequest(context);
            var ContractCodeVal = yz.GetString("ContractCodeVal", "");
            var formInstIDValue = _frmSrv.GetDBOldFormInstIDVal(ContractCodeVal);

            return new RespData2
            {
                success = true,
                FormInstIDValue = formInstIDValue
            };
        }
        catch (Exception ex)
        {
            // Logging the exception
            System.Diagnostics.Debug.WriteLine("Error in GetDBOldFormInstIDVal: " + ex.Message);
            return new RespData2
            {
                success = false,
                FormInstIDValue = null
            };
        }
    }
    class RespData2
    {
        public bool success { get; set; }
        public string FormInstIDValue { get; set; }
    }

    //public object GetDBOldFormInstIDVal(HttpContext context)//案號取單號
    //{
    //    var yz = new YZRequest(context);
    //    var cocode = yz.GetString("cocode", "A");
    //        var empno = yz.GetString("empno");
    //    var contractCodeVal = yz.GetString("contractCodeVal", "");
    //    var formData = yz.GetFromPostData<Form106Data>();
    //    //var FormInstID = formData.FRM106.FormInstID;
    //    return new RespData2
    //    {
    //        success = true,
    //        FormInstIDValue = _frmSrv.GetDBOldFormInstIDVal(contractCodeVal)

    //        //cosignusers = _frmSrv.GetAllUsersInStationA(formData)
    //    };
    //}
    //class RespData2
    //{
    //    public bool success { get; set; }
    //    public string FormInstIDValue { get; set; }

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
        //2024402計算合約使用次數,需要加上本次點選此張案號的次數，所以底下+1
        var yz = new YZRequest(context);
        var cacheName = yz.GetString("cacheName", "");
        var ContractCode = yz.GetString("ContractCode");
        var cocode = yz.GetString("cocode");
        var val12 = _frmSrv.GetCnt(cocode, ContractCode);

        /// 轉為整數
        int result;
        if (int.TryParse(val12, out result))
        {
            // 如果成功轉換對其進行+1
            result += 1;
            //將結果轉回字串返回
            return result.ToString();
        }
        else
        {
            // 如果無法轉換則返回原始字串
            return val12;
        }
    }

    //205
    public System.Data.DataTable GetDeptList(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cocode = yz.GetString("newcocode");
        return _frmSrv.GetDeptList(cocode);
    }

    public string SQLUpdate(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cacheName = yz.GetString("cacheName", "");
        var ContractCode = yz.GetString("ContractCode");
        var cocode = yz.GetString("cocode");

        _frmSrv.sqlFinishUpdate_CONTRACT(cocode,ContractCode);
        return "ok";
    }
    public string UpdateFolio(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cacheName = yz.GetString("cacheName", "");
        var snValue = yz.GetString("FormInstID");
        var folioVal = yz.GetString("folioVal");

        _frmSrv.UpdateFolio(snValue,folioVal);
        return "ok";
    }


    public object GetFolio(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cocode = yz.GetString("cocode", "A");
        var snValue = yz.GetString("FormInstID");

        return new folioData
        {
            success = true,
            folioVal = _frmSrv.sqlGetFolio(snValue)
        };
    }
    class folioData
    {
        public bool success { get; set; }
        public string folioVal { get; set; }

    }

}
