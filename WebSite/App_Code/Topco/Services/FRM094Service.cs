using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;

/// <summary>
/// FRM094Service 的摘要描述
/// </summary>
public class FRM094Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "094";

    public FRM094Service(IDbService dbSrv)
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
    public string GetAllUsersInStationD(Form094Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN);

        if (string.IsNullOrEmpty(nextUser)) return string.Empty;

        return nextUser;
    }
    /// <summary>
    /// 取得階層主管所有簽核人員
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="LoginUser"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns>    
    public string GetAllUsersInStationA(Form094Data formData)
    {
        var bpChainId = "supers-3";
        var gotoCList = new List<string>
        {
            _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "CEO"),
            _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman"),
            _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman")
        };

        //表單公司別非敏盛且公告種類為例行性公告或簽呈類公告簽核至協理(supers-5)
        if (formData.APP_EFORM_COMMON.Cocode != "M"
            && new List<string> { "01", "02" }.Any(x => formData.FRM094.AnnounceRangeClassValue == x)) bpChainId = "supers-5";

        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyEmpNo);

        if(string.IsNullOrEmpty(nextUsers)) return string.Empty;

        if (gotoCList.Any(x => nextUsers.Contains(x)))
        {
            nextUsers = string.Join(";", nextUsers.Split(';').Where(x => !string.IsNullOrEmpty(x)));
        }

        return nextUsers;
    }
    /// <summary>
    /// 取得所有高階主管簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="LoginUser"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationC(Form094Data formData)
    {
        var gMan = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman");
        var isCross = false;
        var signUsers = new List<string>
        {
             _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "CEO"),
            _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman")
        };

        if (!string.IsNullOrEmpty(formData.FRM094.EIPAnnounceCocodeList)
            && !formData.FRM094.EIPAnnounceCocodeList.Split(',').Any(x => x == formData.APP_EFORM_COMMON.Cocode))
        {
            isCross = true;
        }

        if (!string.IsNullOrEmpty(formData.FRM094.EmailAnnounceCocodeList)
            && !formData.FRM094.EmailAnnounceCocodeList.Split(',').Any(x => x == formData.APP_EFORM_COMMON.Cocode))
        {
            isCross = true;
        }

        if (isCross || signUsers.Contains(gMan))
        {
            signUsers.Add(gMan);
        }

        var nextUser = string.Join(";", signUsers);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;

        return nextUser;
    }
    /// <summary>
    /// 取得公告管理人下一位的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="LoginUser"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns> 
    private string GetNextUserInStationB(Form094Data formData, string currentUserId, out string bpStation)
    {
        var nextUser = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Bulletin");

        bpStation = "B";
        return nextUser;
    }

    #region UI Data
    /// <summary>
    /// 例行性公告部門選項資料
    /// </summary>
    /// <param name="cocode">公司別</param>
    /// <returns></returns>
    public DataTable GetRoutineAnnounceDeptno(IExecutionEngine ee, string cocode)
    {
        var sql = @"
            SELECT DeptNo, DeptName + '--' + Notice AS Deptname 
            FROM FRM094_R2 
            WHERE Cocode = @Cocode 
            ORDER BY DeptNo
        ";
        return GetFinalData(ee, sql, cocode);
    }
    /// <summary>
    /// 取得EIP公告部門選項資料
    /// </summary>
    /// <param name="ee"></param>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetEIPAnnounceDept(IExecutionEngine ee, string cocode)
    {
        var sql = "SELECT CateId, NoticeDept FROM Frm094_R1 WHERE Cocode=@Cocode ORDER BY SortNo";
        return GetFinalData(ee, sql, cocode);
    }
    /// <summary>
    /// 取得EIP公告類別選項資料
    /// </summary>
    /// <param name="ee"></param>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetEIPAnnounceClass(IExecutionEngine ee, string cocode)
    {
        var sql = "SELECT ClassNameVaue, ClassName FROM Frm094_R3 WHERE Cocode=@Cocode";
        return GetFinalData(ee, sql, cocode);
    }
    /// <summary>
    /// 取得EIP公告公司別選項資料
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetEIPAnnounceCocode(string cocode)
    {
        var sql = @"
            with dgl as (
              SELECT COCODE
              FROM DGL900
              WHERE COCODE='A'
              OR (PDBLINK NOT LIKE '*%')
              AND EIP_ACTIVE='Y'
              AND COCODE   <> 'S'
            )
            SELECT m1.COCODE,m1.COABBV
            FROM DCD001$MASTER m1
            inner join dgl on m1.cocode = dgl.cocode
            ORDER BY m1.COCODE
        ";
        object sqlParams = null;

        if (cocode == "J23")
        {
            sql = "SELECT COCODE,COABBV FROM DCD001$MASTER WHERE COCODE=:COCODE";
            sqlParams = new
            {
                COCODE = cocode
            };
        }

        //電腦程式需求單(J23-031.22.3)：表單公司別為J23(光宇工程)，發單，EIP公告公司別預設光宇工程
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString))
        {
            return ee.ExecuteDataTable(sql, sqlParams);
        }
    }
    /// <summary>
    /// 取得Email公告公司別選項資料
    /// </summary>
    /// <param name="ee"></param>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetEmailAnnounceCocode(IExecutionEngine ee, string cocode)
    {
        var sql = "SELECT EmailID, DisplayText FROM FRM094_R4 WHERE CoCode=@Cocode AND XStatus='Y'";
        var sqlParams = new
        {
            Cocode = cocode
        };
        return ee.ExecuteDataTable(sql, sqlParams);
    }
    /// <summary>
    /// 取得最後的資料
    /// </summary>
    /// <param name="sql"></param>
    /// <param name="cocode"></param>
    /// <returns></returns>
    private DataTable GetFinalData(IExecutionEngine ee, string sql, string cocode)
    {
        var result = ee.ExecuteDataTable(sql, new
        {
            Cocode = cocode
        });

        if (result != null && result.Rows.Count > 0) return result;

        result = ee.ExecuteDataTable(sql, new
        {
            Cocode = "*"
        });

        return result;
    }
    /// <summary>
    /// 取得排除部門的選項資料
    /// </summary>
    /// <returns></returns>
    public DataTable GetExcludeDeptData()
    {
        var sql = @"
            select m1.cocode,m1.coabbv,m2.deptno,m2.deptabbv,m1.coabbv ||'(' || m1.cocode||')' || m2.deptabbv || '('||m2.deptno||')' as text
            from dcd001$master m1
            inner join dcd002$master m2 on m1.cocode = m2.cocode 
            where m1.eip_active = 'Y' and m2.status = '1' and m2.pdeptno is not null
            order by m2.cocode,m2.deptno
        ";
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            return ee.ExecuteDataTable(sql);
        }
    }
    #endregion
}