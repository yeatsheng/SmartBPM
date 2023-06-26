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
    //054
    public object DoTransaction(HttpContext context)//控制流程，另一檔案FRM106DestinationUser裡控制
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form106Data>(); //Form106Data強行別的class去接，formData可以接到全部的資料，表、名稱、欄位
        var result = new FRM106DestinationUser(); //關卡相關
        var bpStation = GetBPstation(); //GetBPstation會告訴你當前再哪關卡
        result.BpStation = bpStation;
        //var frm106_d1 = formData.FRM106_D1;
        //var tid = yzReq.GetString("tid");
        //_frmSrv.UPDATE_CONTRACTCONTRACT(formData,LoginUser);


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
                //case "A":
                //case "L":
                //    break;
                //default:
                //    result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);//會簽
                //    result.DestinationUserL = _frmSrv.GetAllUsersInStationL(formData);//階層主管
                //    break;
        }


        if (bpStation == "B")//法務主管(B)關卡 且 「合約案號」為空：送單後寫入合約資料
        {
            //_frmSrv.UPDATE_CONTRACTCONTRACT(formData,LoginUser);

            string ContractRequirementIdValue = formData.FRM106.ContractRequirementId;
            string ContractCodeValue = formData.FRM106.ContractCode;
            if (ContractRequirementIdValue == "1" || ContractCodeValue == "")
            {
                _frmSrv.INSERT_CONTRACTCONTRACT(formData, LoginUser);

            }
            if (ContractRequirementIdValue == "2") //2 – 既有合約(續約、增補、終止)-接續前一案號
            {
                _frmSrv.UPDATE_CONTRACTCONTRACT(formData, LoginUser);

            }

        }

        return result;
    }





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

        //var yz = new YZRequest(context);
        //var Cocode = yz.GetString("CoCode");
        //var Empno = yz.GetString("EmpNo");
        //var RespData = new RespData();

        //var UserInfo_dt = _frmSrv.BindEmployee(Cocode,Empno);
        //return new RespData
        //{
        //    success = true,
        //    cocode = UserInfo_dt.Rows[0]["COCODE"].ToString(),


        //    //coabbv = _frmSrv.GetCocodeDataTable(UserInfo_dt.Rows[0]["COCODE"].ToString()).Rows[0]["COABBV"].ToString(),
        //    deptno = UserInfo_dt.Rows[0]["DEPTNO"].ToString(),
        //    deptabbv = UserInfo_dt.Rows[0]["DEPTABBV"].ToString(),
        //    duty = UserInfo_dt.Rows[0]["DutyScript"].ToString(),
        //    dclass=UserInfo_dt.Rows[0]["DCLASS"].ToString(),
        //    leader = UserInfo_dt.Rows[0]["LEADER"].ToString(),

        //    //leadername = !string.IsNullOrEmpty(UserInfo_dt.Rows[0]["LEADER"].ToString()) ? _frmSrv.GetEmpName(UserInfo_dt.Rows[0]["COCODE"].ToString(), UserInfo_dt.Rows[0]["LEADER"].ToString()) : "",
        //    leadername = !string.IsNullOrEmpty(UserInfo_dt.Rows[0]["LEADER"].ToString()) ? _frmSrv.GetExtNo(UserInfo_dt.Rows[0]["COCODE"].ToString(), UserInfo_dt.Rows[0]["LEADER"].ToString()) : "",

        //};
    }


    //public void GetSalesmanEmpNo(HttpContext context)
    //{
    //    var yz = new YZRequest(context);
    //    var cacheName = yz.GetString("cacheName", "");
    //    var empno = yz.GetString("empno");
    //    //var cocode = yz.GetString("cocode");
    //    //var cocode = "A";
    //    //var dt = _frmSrv.GetFrom(empno,cocode);
    //    HttpContext.Current.Session[cacheName] = dt;
    //}

    //public System.Data.DataTable GetFiler(HttpContext context)
    //{
    //    var yz = new YZRequest(context);
    //    var cocode = yz.GetString("newcocode");
    //    var empno = yz.GetString("empno");
    //    return _frmSrv.GetFiler(empno,cocode);
    //}

    //205
    public System.Data.DataTable GetDeptList(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cocode = yz.GetString("newcocode");
        return _frmSrv.GetDeptList(cocode);
    }
    //public void SetAssistListCache(HttpContext context)
    //{
    //    var yzReq = new YZRequest(context);
    //    var cacheName = yzReq.GetString("cacheName", "");
    //    var cocode = yzReq.GetString("newcocode");

    //    //TODO 依照傳遞過來的參數抓出對應的資料
    //    var dt = _frmSrv.GetFrom(cocode);

    //    HttpContext.Current.Session[cacheName] = dt;
    //}

    //public System.Data.DataTable GetFrom(HttpContext context)
    //{
    //    var yz = new YZRequest(context);
    //    var cocode = yz.GetString("newcocode");
    //    return _frmSrv.GetFrom(cocode);
    //}

}
