using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;

/// <summary>
/// FRM073Service 的摘要描述
/// </summary>
public class FRM073Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    private const string FORM_ID = "073";
    public FRM073Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }
    /// <summary>
    /// 取得商品類別資料
    /// </summary>
    /// <param cocode=""></param>
    /// <param empno=""></param>
    /// <returns></returns>
    public DataTable GetSubsidyMoney(string cocode,string empno)
    {
        DataTable dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = string.Format(@"SELECT YY,BEGIN_Date,this_amt,ship_amt,Ship_a_amt,ship_c_amt,ship_c_qty,conf_amt,conf_a_amt,conf_c_amt,conf_c_qty FROM twf_emp_master_V
                                    where cocode=:cocode and empno=:empno and YY=:ym");
            var sqlParams = new { cocode = cocode, empno= empno, ym = DateTime.Now.ToString("yyyy") };
            dt = ee.ExecuteDataTable(sql, sqlParams);
        }
        return dt;
    }
    /// <summary>
    /// 取得商品類別資料
    /// </summary>
    /// <param cocode=""></param>
    /// <returns></returns>
    public DataTable GetData_Type(string cocode)
    {
        DataTable dtType = new DataTable();
        DataTable dtShowType = new DataTable();
        DataTable dtTypeName = new DataTable();
        
        using (var ff = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sqlType = string.Format(@"SELECT DATA_TYPE FROM TWF_BUGT_TYPE  WHERE YY = :ym AND COCODE =:cocode AND BUGT_TYPE = 'A' AND DATA_TYPE LIKE 'D%' ORDER BY DATA_TYPE");
            var sqlTypeParams = new { cocode = cocode, ym = DateTime.Now.ToString("yyyy") };
            dtType=ff.ExecuteDataTable(sqlType, sqlTypeParams);
            //string Data_Type = "";
            if(dtType.Rows.Count > 0)
            {
                var TypeTemp = "";
                bool bFirst = false;
                foreach (DataRow row in dtType.Rows)
                {
                    if (bFirst)
                    {
                        TypeTemp += ",";
                    }
                    TypeTemp +=  "'"+row["DATA_TYPE"]+"'";
                    bFirst = true;
                }
                TypeTemp = "(" + TypeTemp + ")";

                using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
                {
                    var sqlShowType = string.Format(@"SELECT DISTINCT Data_Type FROM TOPCO_BPM.dbo.FRM073_R1 WHERE cocode='{0}' and data_type in {1}
                                                    AND ((StartDate IS NULL AND EndDate IS NULL)
                                                    OR(CONVERT(varchar(10), GETDATE(), 111) between StartDate and EndDate)
                                                    OR (StartDate IS NULL AND CONVERT(varchar(10), GETDATE(), 111) <= CONVERT(varchar(10), EndDate, 111))
                                                    OR (EndDate IS NULL AND CONVERT(varchar(10), GETDATE(), 111) >= CONVERT(varchar(10), StartDate, 111)))", cocode, TypeTemp);
                    dtShowType = ee.ExecuteDataTable(sqlShowType);
                    
                }
                if(dtShowType.Rows.Count > 0)
                {
                    var Data_TypeTemp = "";
                    bFirst = false;
                    foreach (DataRow row in dtShowType.Rows)
                    {
                        if (bFirst)
                        {
                            Data_TypeTemp += ",";
                        }
                        Data_TypeTemp += "'" + row["Data_Type"] + "'";
                        bFirst = true;
                    }
                    Data_TypeTemp = "(" + Data_TypeTemp + ")";
                    var sqlTypeName = string.Format(@"SELECT DATA_TYPE , DATA_DESC FROM TWF_BUGT_TYPE  WHERE YY = :ym AND COCODE = :cocode AND DATA_TYPE in {0} AND BUGT_TYPE = 'A' AND DATA_TYPE LIKE 'D%' ORDER BY DATA_TYPE", Data_TypeTemp);
                    var sqlTypeNameParams = new { cocode = cocode, ym = DateTime.Now.ToString("yyyy") };
                    dtTypeName = ff.ExecuteDataTable(sqlTypeName, sqlTypeNameParams);
                }
               
            }
           
        }
        return dtTypeName;
    }

    /// <summary>
    /// 取得注意事項連結資料
    /// </summary>
    /// <param cocode=""></param>
    /// <returns></returns>
    public DataTable GetNoteUrlMain(string cocode)
    {
        DataTable dtNoteUrl = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
                var sql = string.Format(@"SELECT UrlName,Url FROM FRM073_R3
                                                WHERE cocode='{0}'
                                                AND ((StartDate IS NULL AND EndDate IS NULL)
                                                OR(CONVERT(varchar(10), GETDATE(), 111) between StartDate and EndDate)
                                                OR (StartDate IS NULL AND CONVERT(varchar(10), GETDATE(), 111) <= CONVERT(varchar(10), EndDate, 111))
                                                OR (EndDate IS NULL AND CONVERT(varchar(10), GETDATE(), 111) >= CONVERT(varchar(10), StartDate, 111)))
                                                ", cocode);
            dtNoteUrl = ee.ExecuteDataTable(sql);
        }
            return dtNoteUrl;
    }
    /// <summary>
    /// 取得注意事項連結資料
    /// </summary>
    /// <param cocode=""></param>
    /// <returns></returns>
    public DataTable GetNoteUrlMinor()
    {
        DataTable dtNoteUrl = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {           
                string sql = string.Format(@"SELECT UrlName,Url FROM FRM073_R3
                                        WHERE cocode='*'
                                        AND ((StartDate IS NULL AND EndDate IS NULL)
                                        OR(CONVERT(varchar(10), GETDATE(), 111) between StartDate and EndDate)
                                        OR (StartDate IS NULL AND CONVERT(varchar(10), GETDATE(), 111) <= CONVERT(varchar(10), EndDate, 111))
                                        OR (EndDate IS NULL AND CONVERT(varchar(10), GETDATE(), 111) >= CONVERT(varchar(10), StartDate, 111)))");
                dtNoteUrl = ee.ExecuteDataTable(sql);   
        }
        return dtNoteUrl;
    }
    /// <summary>
    /// 取得公司別福委資訊
    /// </summary>
    /// <param cocode=""></param>
    /// <returns></returns>
    public DataTable GetWelfare(string Cocode)
    {
        DataTable dt = new DataTable();
        string UserId = _procSrv.GetBPRoleUser(Cocode, "WelfareMember5");
        if (UserId != "")
        {
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
            {
                var sql = string.Format(@"SELECT EMPNAMEC, EXT_NO FROM DCD003$MASTER WHERE EMPNO = :EMPNO AND ESTATUS <> '3' AND EXT_NO IS NOT NULL GROUP BY EMPNAMEC, EXT_NO");
                var sqlParams = new { EMPNO = UserId };
                dt = ee.ExecuteDataTable(sql, sqlParams);
            }
        }
        return dt;
    }

    public DataTable GetProduct(Product formData)
    {
        DataTable dt = new DataTable();


        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlShowType = string.Format(@"SELECT ProductNo,ProductName,ProductPrice FROM TOPCO_BPM.dbo.FRM073_R1 WHERE cocode='{0}' and data_type='{1}'
                                                AND ((StartDate IS NULL AND EndDate IS NULL)
                                                OR(CONVERT(varchar(10), GETDATE(), 111) between StartDate and EndDate)
                                                OR (StartDate IS NULL AND CONVERT(varchar(10), GETDATE(), 111) <= CONVERT(varchar(10), EndDate, 111))
                                                OR (EndDate IS NULL AND CONVERT(varchar(10), GETDATE(), 111) >= CONVERT(varchar(10), StartDate, 111)))
                                                ", formData.cocode, formData.data_type);
            dt = ee.ExecuteDataTable(sqlShowType);

        }
        return dt;
    }

    public string SetDataStation(Form167Data formData)
    {
        DateTime now = DateTime.Now;
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            try
            {
                ee.BeginTransaction();
                var sqlParams = new { CoCode = formData.APP_EFORM_COMMON.Cocode, ApplyEmpNo = formData.APP_EFORM_COMMON.ApplyEmpNo, ApplyEmpName = formData.APP_EFORM_COMMON.ApplyEmpName, Time = now.ToString("yyyy-MM-dd HH:mm:ss"), FormInstID = formData.APP_EFORM_COMMON.FormInstID, IPR_ID = formData.FRM167.IPR_ID, PT_RegisterNo = formData.FRM167.PT_RegisterNo, PT_ApplyCaseNo = formData.FRM167.PT_ApplyCaseNo };
                ee.Execute(string.Format(@"insert into [TOPCO_CONTRACT].[dbo].[IPR_FORM] (CoCode, Category, XUser, XUserName, XDateTime, XStatus, FormID, FormInstID, IPR_ID) 
                                            values (@CoCode,'PT',@ApplyEmpNo,@ApplyEmpName,@Time,0,'167',@FormInstID,@IPR_ID)"), sqlParams);

                ee.Execute(string.Format(@"update [TOPCO_CONTRACT].[dbo].[IPR_MAIN] set ApplyCaseNo=@PT_ApplyCaseNo,RegisterNo=@PT_RegisterNo where CoCode=@CoCode and Category='PT' and IPR_ID=@IPR_ID"), sqlParams);
                ee.Commit();
                return "true";
            }
            catch (Exception ex)
            {
                ee.Rollback();
                _logSrv.Log(LogLevel.Warning, ex, string.Format("資料異動處置失敗,{0},{1}", formData.APP_EFORM_COMMON.FormInstID, ex.ToString()));
                return string.Empty;
            }
        }

    }
    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationA(Form073Data formData)
    {
        //預設
        var bpChainId = "supers-1";//執行長層級
        var appendUserId = "";

        if (formData.APP_EFORM_COMMON.Cocode == "H" || formData.APP_EFORM_COMMON.Cocode == "H01")
        {
            bpChainId = "supers-3";
        }
        else if (BizDCD.IsEligibleEmpNo("T", formData.APP_EFORM_COMMON.ApplyEmpNo))
        {
            appendUserId = _procSrv.GetBPRoleUser("T", "Chairman");
        }

        //撈取原本要簽核的人+董事長
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo, appendUserId);

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    /// <summary>
    /// 取得核准通知人員
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    public string MailReceiver(Form073Data formData)
    {
        List<string> UsersTemp = new List<string>();
        //(1)   取得服務公司別
        var dt = BizDCD.GetServiceCoCode(formData.APP_EFORM_COMMON.Cocode, formData.APP_EFORM_COMMON.ApplyEmpNo);
        var cocode = BizDCD.GetParentCocode(formData.APP_EFORM_COMMON.ApplyEmpNo);
        if (dt.Rows.Count > 0)
        {
            cocode = dt.Rows[0]["PRACTICE_COCODE"].ToString();
        }

        if (formData.APP_EFORM_COMMON.Cocode.IndexOf("Z") < 0)
        {
            IEnumerable<string> BPRoleUsersEnumerable = _procSrv.GetBPRoleUsers(formData.APP_EFORM_COMMON.Cocode, "Return_Assist1");
            foreach (var item in BPRoleUsersEnumerable)
            {
                if (!string.IsNullOrEmpty(item))
                {
                    UsersTemp.Add(item);
                }             
            }
            //(2)崇越秘書
            var Return_Assist1 = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Return_Assist1");
            if (!string.IsNullOrEmpty(Return_Assist1))
            {
                UsersTemp.Add(Return_Assist1);
            }
            //(3)崇越人事承辦
            var HR_Assist2=_procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "HR_Assist2");
            if (!string.IsNullOrEmpty(HR_Assist2))
            {
                UsersTemp.Add(HR_Assist2);
            }
            //(4)崇越會計一部(00221)主管
            var Dept00221=BizDCD.GetLeaderByDeptno(formData.APP_EFORM_COMMON.Cocode, "00221");
            if (!string.IsNullOrEmpty(Dept00221))
            {
                UsersTemp.Add(Dept00221);
            }
            //(5)崇越會計二部(00222)主管
            var Dept00222= BizDCD.GetLeaderByDeptno(formData.APP_EFORM_COMMON.Cocode, "00222");
            if (!string.IsNullOrEmpty(Dept00222))
            {
                UsersTemp.Add(Dept00222);
            }

            if (cocode != "")
            {
                //(6)服務公司別不為空
                var HR_Assist2Temp=_procSrv.GetBPRoleUser(cocode, "HR_Assist2");
                if (!string.IsNullOrEmpty(HR_Assist2Temp))
                {
                    UsersTemp.Add(HR_Assist2Temp);
                }
                var Account_Admin=_procSrv.GetBPRoleUser(cocode, "Account_Admin");
                if (!string.IsNullOrEmpty(Account_Admin))
                {
                    UsersTemp.Add(Account_Admin);
                }
            }
            else// (7) 服務公司別為空
            {
                var HR_Assist2T=_procSrv.GetBPRoleUser("T", "HR_Assist2");
                if (!string.IsNullOrEmpty(HR_Assist2T))
                {
                    UsersTemp.Add(HR_Assist2T);
                }
                var S3010=BizDCD.GetLeaderByDeptno("T", "S3010");
                if (!string.IsNullOrEmpty(S3010))
                {
                    UsersTemp.Add(S3010);
                }
                var HR_Assist2Z=_procSrv.GetBPRoleUser("Z", "HR_Assist2");
                if (!string.IsNullOrEmpty(HR_Assist2Z))
                {
                    UsersTemp.Add(HR_Assist2Z);
                }
               var Z0001=BizDCD.GetLeaderByDeptno("Z", "Z0001");
                if (!string.IsNullOrEmpty(Z0001))
                {
                    UsersTemp.Add(Z0001);
                }
            }
        }
        else
        {
           var HR_Assist2Z=_procSrv.GetBPRoleUser("Z", "HR_Assist2");
            if (!string.IsNullOrEmpty(HR_Assist2Z))
            {
                UsersTemp.Add(HR_Assist2Z);
            }
            var Z0001 = BizDCD.GetLeaderByDeptno("Z", "Z0001");
            if (!string.IsNullOrEmpty(Z0001))
            {
                UsersTemp.Add(Z0001);
            }
        }

        List<string> UsersList =UsersTemp.Distinct().ToList();
        var nextUser = string.Join(";", UsersList.ToArray());
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }
  
}