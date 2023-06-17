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
            case "A":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                break;
            case "B":
            case "C":
            case "D":
                break;
            case "L":
                result.DestinationUserL = _frmSrv.GetAllUsersInStationL(formData);
                break;
            
                default:
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);//會簽
                result.DestinationUserL = _frmSrv.GetAllUsersInStationL(formData);//階層主管
                break;
        }


        if (bpStation == "B")//法務主管(B)關卡 且 「合約案號」為空：送單後寫入合約資料
        {
            //_frmSrv.UPDATE_CONTRACTCONTRACT(formData,LoginUser);

            string  ContractRequirementIdValue = formData.FRM106.ContractRequirementId;
            string ContractCodeValue = formData.FRM106.ContractCode;
            if (ContractRequirementIdValue == "1" || ContractCodeValue == "")
            {
                  
                _frmSrv.INSERT_CONTRACTCONTRACT(formData,LoginUser);

            }
            if (ContractRequirementIdValue =="2") //2 – 既有合約(續約、增補、終止)-接續前一案號
            {
                _frmSrv.UPDATE_CONTRACTCONTRACT(formData,LoginUser);

            }

            //using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
            //{
            //    var sql = string.Format(@"
            //                MERGE [TOPCO_CONTRACT].[dbo].[CONTRACT_CONTRACT] AS t
            //USING [TOPCO_CONTRACT].[dbo].[CONTRACT_CONTRACT] AS s
            //ON t.Code = s.Code and t.CoCode = s.CoCode
            //WHEN MATCHED THEN
            //    UPDATE SET [Title] = @Title,

            //               [CurrentVersion] = @CurrentVersion,
            //               [CoCode] = @CoCode,
            //               [ApplyDeptNo] = @ApplyDeptNo,
            //               [ApplyDeptName] = @ApplyDeptName,
            //               [ApplyUser] = @ApplyUser,
            //               [ApplyUserName] = @ApplyUserName,
            //               [LegalTaker] = @LegalTaker,
            //               [LegalTakerName] = @LegalTakerName,
            //               [ApplyDate] = @ApplyDate,
            //               [Type] = @Type,
            //               [Memo] = @Memo,
            //               [EscalationDate] = @EscalationDate,
            //               [EscalationPeriod] = @EscalationPeriod,
            //               [SignetStatus] = @SignetStatus,
            //               [XStatus] = @XStatus,
            //               [XUser] = @XUser,
            //               [XUserName] = @XUserName,
            //               [XDatetime] = @XDatetime
            //WHEN NOT MATCHED BY TARGET THEN
            //INSERT ([Title], [CurrentVersion], [CoCode], [ApplyDeptNo],
            //            [ApplyDeptName], [ApplyUser], [ApplyUserName], [LegalTaker], [LegalTakerName], [ApplyDate], [Type], [Memo], [EscalationDate], [EscalationPeriod],
            //            [SignetStatus], [XStatus], [XUser], [XUserName], [XDatetime])

            //VALUES (@Title, @CurrentVersion, @CoCode, @ApplyDeptNo,
            //            @ApplyDeptName, @ApplyUser, @ApplyUserName, @LegalTaker, @LegalTakerName, @ApplyDate, @Type, @Memo, @EscalationDate, @EscalationPeriod,
            //            @SignetStatus, @XStatus, @XUser, @XUserName, @XDatetime);
            //");

            //    object sqlParams = new
            //    {
            //        Title = "測試合約名稱444",
            //        CurrentVersion = "1",
            //        CoCode = "A",
            //        ApplyDeptNo = "00252",
            //        ApplyDeptName = "資訊處 應用系統軟體部",
            //        ApplyUser = "03273",
            //        ApplyUserName = "郭思吟",
            //        LegalTaker = formData.FRM106.LegalEmpNo,
            //        LegalTakerName = formData.FRM106.LegalEmpName,
            //        ApplyDate = DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss"),
            //        Type = "1",
            //        //Memo = string.Empty,
            //        Memo = "testBPM",
            //        EscalationDate = null as DateTime?,
            //        EscalationPeriod = "3",
            //        SignetStatus = "4",
            //        XStatus = "0",
            //        XUser = LoginUser.UserID,
            //        XUserName = LoginUser.UserName,
            //        //XDatetime = DateTime.Now,
            //        XDatetime = DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss"),

            //        //Title = formData.FRM106.ContractName,
            //        ////Object = formData.FRM106_D1.OtherSideFullName,
            //        //CurrentVersion = "1",
            //        //CoCode = formData.APP_EFORM_COMMON.Cocode,
            //        //ApplyDeptNo = formData.APP_EFORM_COMMON.ApplyDeptNO,
            //        //ApplyDeptName = formData.APP_EFORM_COMMON.ApplyDeptName,
            //        //ApplyUser = formData.FRM106.SalesmanEmpNo,
            //        //ApplyUserName = formData.FRM106.SalesmanEmpName,
            //        //LegalTaker = formData.FRM106.LegalEmpNo,
            //        //LegalTakerName = formData.FRM106.LegalEmpName,
            //        //ApplyDate = "2023-05-13 11:38:27.000", //DateTime.Now.Date,
            //        //Type = "1",
            //        ////Memo = string.Empty,
            //        //Memo = "testBPM",
            //        //EscalationDate = null as DateTime?,
            //        //EscalationPeriod = "3",
            //        //SignetStatus = "4",
            //        //XStatus = "0",
            //        //XUser = LoginUser.UserID,
            //        //XUserName = LoginUser.UserName,
            //        ////XDatetime = DateTime.Now,
            //        //XDatetime = "2023-05-13 11:38:27.000",
            //        //XDatetime = DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss"),

            //    };


            //    //if (ee.ExecuteDataTable(sql,sqlParams).Rows.Count.Equals(0))
            //    //{
            //    //    //sqlParams = new
            //    //    //{
            //    //    //    Title = Title,
            //    //    //    CoCode = CoCode,
            //    //    //    CurrentVersion = CurrentVersion,
            //    //    //    ApplyDeptNo = ApplyDeptNo,
            //    //    //    ApplyDeptName = ApplyDeptName,
            //    //    //    ApplyUser = ApplyUser,
            //    //    //    ApplyUserName = ApplyUserName,
            //    //    //    LegalTaker = LegalTaker,
            //    //    //    LegalTakerName = LegalTakerName,
            //    //    //    ApplyDate = ApplyDate,
            //    //    //    Type = Type,
            //    //    //    Memo = Memo,
            //    //    //    EscalationDate = EscalationDate,
            //    //    //    EscalationPeriod = EscalationPeriod,
            //    //    //    SignetStatus = SignetStatus,
            //    //    //    XStatus = XStatus,
            //    //    //    XUser = XUser,
            //    //    //    XUserName = XUserName,
            //    //    //    XDatetime = XDatetime,
            //    //    //};
            //    //}

            //    //ee.BeginTransaction();

            //    //int.TryParse(Convert.ToString(ee.ExecuteScalar(sql, sqlParams)), out cntid);

            //    //if (formData.FRM106_D1.Any())
            //    //{
            //    //    //sql = "INSERT INTO [dbo].[CONTRACT_CONTRACT]([Object]) VALUES(@ExcludeOtherSideFullName)";
            //    //    sql = "UPDATE [dbo].[CONTRACT_CONTRACT] SET [Object] = 'test123' WHERE code = '2020333333'";
            //    //    foreach (var d1 in formData.FRM106_D1)
            //    //    {
            //    //        ee.Execute(sql, new
            //    //        {
            //    //            FormInstID = d1.FormInstID,
            //    //            ExcludeOtherSideFullName = d1.OtherSideFullName,

            //    //        });
            //    //    }
            //    //}

            //    //ee.Commit();

            //    return ee.ExecuteDataTable(sql,sqlParams);
            //}

        }

        return result;
    }

    //049
    class RespData
    {//AJAX用到的欄位
        public bool success { get; set; }
        public string cocode { get; set; }
        public string coabbv { get; set; }
        public string deptno { get; set; }
        public string deptabbv { get; set; }
        public string duty { get; set; }
        public string dclass { get; set; }
        public string dclassname { get; set; }
        public string leader { get; set; }
        public string leadername { get; set; }
        public string jobtype { get; set; }
        public string jobtypename { get; set; }
    }



    public void GetFrom(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cacheName = yz.GetString("cacheName", "");
        var empno = yz.GetString("empno");
        var cocode = yz.GetString("cocode");
        //var cocode = "A";
        var dt = _frmSrv.GetFrom(empno,cocode);
        HttpContext.Current.Session[cacheName] = dt;
    }

    public void GetEmpData(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cacheName = yz.GetString("cacheName", "");
        var empno = yz.GetString("empno");
        var cocode = yz.GetString("cocode");
        //var cocode = "A";
        var dt = _frmSrv.GetFrom(empno,cocode);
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
