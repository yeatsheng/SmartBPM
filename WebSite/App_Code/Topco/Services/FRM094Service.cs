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
    /// 取得表單申請送出後，下一關的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="bpStation"></param>
    public string GetNextUserFromApply(Form094Data formData, UserInfoModel LoginUser, out string bpStation)
    {
        var nextUser = string.Empty;
        var station = string.Empty;

        nextUser = GetNextUserInStationD(formData, LoginUser.UserID, out station);

        #region D-會簽人員
        if (!string.IsNullOrEmpty(nextUser))
        {
            bpStation = station;
            return nextUser;
        }
        #endregion

        nextUser = GetNextUserInStationA(formData, LoginUser.UserID, out station);

        #region E-行政長
        if (string.IsNullOrEmpty(nextUser))
        {
            nextUser = GetNextUserInStationE(formData, LoginUser.UserID, out station);
            bpStation = station;
            return nextUser;
        }
        #endregion

        #region A-階層主管
        bpStation = station;
        return nextUser;
        #endregion
    }
    /// <summary>
    /// 取得會簽送出後，下一關的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="LoginUser"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns>
    public string GetNextUserFromStationD(Form094Data formData, UserInfoModel LoginUser, out string bpStation)
    {
        var station = string.Empty;
        var nextUser = GetNextUserInStationD(formData, LoginUser.UserID, out station);

        #region D-會簽人員
        if (!string.IsNullOrEmpty(nextUser))
        {
            bpStation = station;
            return nextUser;
        }
        #endregion

        nextUser = GetNextUserInStationA(formData, formData.APP_EFORM_COMMON.ApplyEmpNo, out station);

        #region E-行政長
        if (string.IsNullOrEmpty(nextUser))
        {
            nextUser = GetNextUserInStationE(formData, formData.APP_EFORM_COMMON.ApplyEmpNo, out station);
            bpStation = station;
            return nextUser;
        }
        #endregion

        #region A-階層主管
        bpStation = station;
        return nextUser;
        #endregion
    }
    /// <summary>
    /// 取得階層主管送出後，下一關的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="LoginUser"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns>
    public string GetNextUserFromStationA(Form094Data formData, UserInfoModel LoginUser, out string bpStation)
    {
        var station = string.Empty;
        var nextUser = GetNextUserInStationA(formData, LoginUser.UserID, out station);

        #region E-行政長
        if (string.IsNullOrEmpty(nextUser))
        {
            nextUser = GetNextUserInStationE(formData, formData.APP_EFORM_COMMON.ApplyEmpNo, out station);
            bpStation = station;
            return nextUser;
        }
        #endregion

        #region A-階層主管
        bpStation = station;
        return nextUser;
        #endregion
    }
    /// <summary>
    /// 取得行政長送出後，下一關的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="LoginUser"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns>
    public string GetNextUserFromStationE(Form094Data formData, UserInfoModel LoginUser, out string bpStation)
    {
        var station = string.Empty;
        var nextUser = GetNextUserInStationC(formData, LoginUser.UserID, out station);

        #region B-公告管理人
        if (string.IsNullOrEmpty(nextUser))
        {
            nextUser = GetNextUserInStationB(formData, formData.APP_EFORM_COMMON.ApplyEmpNo, out station);
            bpStation = station;
            return nextUser;
        }
        #endregion

        #region C-高階主管
        bpStation = station;
        return nextUser;
        #endregion
    }
    /// <summary>
    /// 取得公告管理人送出後，下一關的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="LoginUser"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns>
    public string GetNextUserFromStationB(Form094Data formData, UserInfoModel LoginUser, out string bpStation)
    {
        bpStation = "Finish";
        return formData.APP_EFORM_COMMON.ApplyEmpNo;
    }
    /// <summary>
    /// 取得會簽人員下一位的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="LoginUser"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns>
    private string GetNextUserInStationD(Form094Data formData, string currentUserId, out string bpStation)
    {
        var nextUser = _procSrv.GetBPCoSignNextUser(formData.APP_EFORM_COSIGN, formData.APP_EFORM_COMMON.ApplyEmpNo, currentUserId);

        if (string.IsNullOrEmpty(nextUser))
        {
            bpStation = string.Empty;
            return string.Empty;
        }

        bpStation = "D";
        return nextUser;
    }
    /// <summary>
    /// 取得階層主管下一位的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="LoginUser"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns>    
    private string GetNextUserInStationA(Form094Data formData, string currentUserId, out string bpStation)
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

        var nextUser = _procSrv.GetFoodChainNextUser(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyEmpNo, currentUserId);

        if (string.IsNullOrEmpty(nextUser) || gotoCList.Any(x => x == nextUser))
        {
            bpStation = string.Empty;
            return string.Empty;
        }

        bpStation = "A";
        return nextUser;
    }
    /// <summary>
    /// 取得行政長下一位的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="LoginUser"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns> 
    private string GetNextUserInStationE(Form094Data formData, string currentUserId, out string bpStation)
    {
        bpStation = "E";
        return _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Bulletin_Admin");
    }
    /// <summary>
    /// 取得高階主管下一位的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="LoginUser"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns> 
    private string GetNextUserInStationC(Form094Data formData, string currentUserId, out string bpStation)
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


        var nextUser = signUsers.SkipWhile(x => x != currentUserId).Skip(1).FirstOrDefault();

        if (string.IsNullOrEmpty(nextUser))
        {
            bpStation = string.Empty;
            return string.Empty;
        }

        bpStation = "C";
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