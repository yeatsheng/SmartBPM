<%@ WebHandler Language = "C#" Class="eForm118" %>

using System;
using System.Web;
using System.Text;
using System.IO;
using System.Web.UI;
using System.Web.SessionState;
using System.Collections.Generic;
using System.Linq;
using Topco.DAL.Services.DB;
using Topco.Utility.Services;
using System.Data;

public class eForm118 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly FRM118Service _frmSrv;
    private readonly IMsgService _msgSrv;
    private readonly ILogService _logSrv;

    public eForm118()
    {
        _dbSrv = new DbService();
        _frmSrv = new FRM118Service(_dbSrv);
        _msgSrv = new MsgService();
        _logSrv = new LogService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form118Data>();
        var result = new FRM118DestinationUser();
        var bpStation = GetBPstation();
        switch (bpStation)
        {
            case "":
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                //result.FRM118_R2_D1 = setFRM118_R2_D1(formData);
                //result.FRM118_R1 = setFRM118_R1(formData);
                //result.FRM118_R2 = setFRM118_R2(formData); //ok

                break;
            case "B":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                break;
            case "A":
            case "FINISH":
                //—	將主表欄位資料抄寫至客戶供應商B2B帳號設定表(FRM118_R1)
                //—	將主表欄位窗口人員資料抄寫至客戶供應商B2B帳號核准人員(FRM118_R2)，並設定Status欄位值為1
                //—	將主表欄位窗口人員資料以及B2B新增帳號申請單申請執行之作業範圍(FRM118_D1)抄寫至客戶供應商B2B帳號核准人員執行之作業範圍(FRM118_R2_D1)

                break;
        }

        return result;
    }

    public FRM118_R1 setFRM118_R1(Form118Data data)
    {
        FRM118 frm118 = new FRM118();
        FRM118_R1 frm118_R1 = new FRM118_R1();

        frm118_R1.CoCode = data.FRM118.CoCode;
        //frm118_R1.CoCode = "A";//測試用
        frm118_R1.B2BName = data.FRM118.B2BName;
        frm118_R1.B2BUrl = data.FRM118.B2BUrl;
        frm118_R1.AccountName = data.FRM118.AccountName;
        frm118_R1.SubAccountName = data.FRM118.SubAccountName;
        frm118_R1.PersonalUse = data.FRM118.PersonalUse;
        frm118_R1.PersonalUseName = data.FRM118.PersonalUseName;
        frm118_R1.ContactCoCode = data.FRM118.ContactCoCode;
        frm118_R1.ContactDeptNo = data.FRM118.ContactDeptNo;
        frm118_R1.ContactDeptName = data.FRM118.ContactDeptName;
        frm118_R1.ContactEmpNo = data.FRM118.ContactEmpNo;
        frm118_R1.ContactEmpName = data.FRM118.ContactEmpName;
        frm118_R1.ContactEmail = data.FRM118.ContactEmail;
        frm118_R1.PassLength = data.FRM118.PassLength;
        frm118_R1.PassUpdateFreq = data.FRM118.PassUpdateFreq;
        frm118_R1.PassUpdateFreqName = data.FRM118.PassUpdateFreqName;
        frm118_R1.PassCanChange = data.FRM118.PassCanChange;
        frm118_R1.PassFormat = data.FRM118.PassFormat;
        frm118_R1.PassFormatName = data.FRM118.PassFormatName;
        //frm118_R1.ExPassword = data.FRM118.ExPassword;//沒資料來源
        //frm118_R1.ExPasswordDate = data.FRM118.ExPasswordDate;//沒資料來源
        frm118_R1.NowPassword = data.FRM118.NowPassword;
        //frm118_R1.NowPasswordDate = data.FRM118.NowPasswordDate;//沒資料來源
        frm118_R1.Remarks = data.FRM118.Remarks;
        //frm118_R1.XUser = data.FRM118.XUser;//沒資料來源
        //frm118_R1.XUserName = data.FRM118.XUserName;//沒資料來源
        //frm118_R1.XDateTime = data.FRM118.XDateTime;//沒資料來源


        return frm118_R1;
    }
    public FRM118_R2 setFRM118_R2(Form118Data data)
    {
        FRM118 frm118 = new FRM118();
        FRM118_R2 frm118_R2 = new FRM118_R2();

        frm118_R2.B2BUrl = data.FRM118.B2BUrl;
        frm118_R2.AccountName = data.FRM118.AccountName;
        frm118_R2.SubAccountName = data.FRM118.SubAccountName;
        frm118_R2.PermitCoCode = data.FRM118.ContactCoCode;
        frm118_R2.PermitDeptNo = data.FRM118.ContactDeptNo;
        frm118_R2.PermitDeptName = data.FRM118.ContactDeptName;
        frm118_R2.PermitEmpNo = data.FRM118.ContactEmpNo;
        frm118_R2.PermitEmpName = data.FRM118.ContactEmpName;
        frm118_R2.PermitEmail = data.FRM118.ContactEmail;
        frm118_R2.Status = "1";//固定1

        return frm118_R2;
    }
    public List<FRM118_R2_D1> setFRM118_R2_D1(Form118Data data)
    {
        List<FRM118_R2_D1> list = new List<FRM118_R2_D1>();
        string B2BUrl = data.FRM118.B2BUrl;
        string AccountName = data.FRM118.AccountName;
        string SubAccountName = data.FRM118.SubAccountName;
        string PermitCoCode = data.FRM118.ContactCoCode;
        string PermitDeptNo = data.FRM118.ContactDeptNo;
        string PermitEmpNo = data.FRM118.ContactEmpNo;
        foreach (var item in data.FRM118_D1)
        {
            FRM118_R2_D1 frm118_R2_D1 = new FRM118_R2_D1();
            //frm118_R2_D1.TaskID = item.TaskID;
            //frm118_R2_D1.CoCode = item.CoCode;
            //frm118_R2_D1.FormInstID = item.FormInstID;
            frm118_R2_D1.TaskID = 123;//測試用
            frm118_R2_D1.CoCode = "A";//測試用
            frm118_R2_D1.FormInstID = "123";//測試用
            frm118_R2_D1.DocSeq = item.DocSeq;
            frm118_R2_D1.B2BUrl = B2BUrl;
            frm118_R2_D1.AccountName = AccountName;
            frm118_R2_D1.SubAccountName = SubAccountName;
            frm118_R2_D1.PermitCoCode = PermitCoCode;
            frm118_R2_D1.PermitDeptNo = PermitDeptNo;
            frm118_R2_D1.PermitEmpNo = PermitEmpNo;
            frm118_R2_D1.WorkScopeID = item.WorkScopeID;
            frm118_R2_D1.WorkScopeName = item.WorkScopeName;
            frm118_R2_D1.WorkScopeItemID = item.WorkScopeItemID;
            frm118_R2_D1.WorkScopeItemName = item.WorkScopeItemName;
            list.Add(frm118_R2_D1);

        }
        return list;
    }










    #region UI Data
    //取得窗口人員-測試使用
    public DataTable GetContact(HttpContext context)
    {
        DataTable dt = new DataTable();
        var yzReq = new YZRequest(context);
        dt = _frmSrv.GetContact(yzReq.GetString("coCode"));
        return dt;
    }
    //取得窗口申請執行之作業範圍-測試使用
    public DataTable GetWorkScope(HttpContext context)
    {
        DataTable dt = new DataTable();
        var yzReq = new YZRequest(context);
        dt = _frmSrv.GetWorkScope("1", "118");//測試用
        return dt;
    }
    //取得窗口申請執行之作業範圍-測試使用
    public DataTable CheckAccountInfo(HttpContext context)
    {
        DataTable dt = new DataTable();
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form118Data>();
        dt = _frmSrv.CheckAccountInfo(formData.FRM118.Url, formData.FRM118.Account, formData.FRM118.SubAccount);
        return dt;
    }

    #endregion
}
