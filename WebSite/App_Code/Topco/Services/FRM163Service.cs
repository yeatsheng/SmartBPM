using iTextSharp.text;
using NPOI.OpenXmlFormats.Dml.Diagram;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;

/// <summary>
/// FRM163Service 的摘要描述
/// </summary>
public class FRM163Service
{
    private readonly IDbService _dbSrv;
    private readonly ILogService _logSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "163";
    public FRM163Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _logSrv = new LogService();
        _procSrv = new ProcessService();
    }
    
    /// <summary>
    /// 取得會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationA(Form163Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN, formData.APP_EFORM_COMMON.IsCosignByAdd);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }
    /// <summary>
    /// 取得階層主管
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationH(Form163Data formData)
    {
        var bpChainId = "supers-1";
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);

        if (new string[] { "H", "H01" }.Contains(formData.APP_EFORM_COMMON.Cocode))
        {
            var appendUserId = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman");
            nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo, appendUserId);           
        }

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    /// <summary>
    /// 取得法務承辦
    /// </summary>
    /// <param name="Cocode"></param>
    /// <returns></returns>
    public string GetLegal_IPR(string Cocode)
    {
        return _procSrv.GetBPRoleUser(Cocode, "Legal_IPR");
    }
    /// <summary>
    /// 取得國別資料
    /// </summary>
    /// <param name=""></param>
    /// <returns></returns>
    public IEnumerable<FRM163_NationName> GetNation()
    {
        var result = new List<FRM163_NationName>().AsEnumerable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {   
            var sql = string.Format(@"
                          SELECT SID, NationName
                            FROM [TOPCO_CONTRACT].[dbo].[IPR_NATION] 
                            ORDER BY SID");
            result= ee.Query<FRM163_NationName>(sql);
        }
        return result;
    }
    /// <summary>
    /// 取得當前專利系統編號
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="year"></param>
    /// <returns></returns>
    public int GetPatentNumber(string cocode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"SELECT CurrentNo FROM [TOPCO_CONTRACT].[dbo].[IPR_ID] WHERE CoCode = @cocode AND Category='TM' AND YM= @ym");
            var sqlParams = new { cocode = cocode, ym = DateTime.Now.ToString("yyyy") };
            return Convert.ToInt16(ee.ExecuteScalar(sql, sqlParams));
        }
    }
    /// <summary>
    /// 更新專利系統編號
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public string UpdatePatentNumber(Form163Data formData)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            ee.BeginTransaction();
            try
            {
                var sql = string.Format(@"UPDATE [TOPCO_CONTRACT].[dbo].[IPR_ID] SET CurrentNo = CurrentNo + 1 WHERE CoCode = @cocode AND Category='TM' AND YM= @ym");
                var sqlParams = new { cocode = formData.APP_EFORM_COMMON.Cocode, ym = DateTime.Now.ToString("yyyy") };
                ee.Execute(sql, sqlParams);
                ee.Commit();
                return "true";
            }
            catch (Exception ex)
            {
                ee.Rollback();
                _logSrv.Log(LogLevel.Warning, ex, string.Format("更新智財編號資料失敗,{0},{1}", formData.APP_EFORM_COMMON.FormInstID, ex.ToString()));
                return string.Empty;
            }
        }
    }
    public string SetDataStationFinish(Form163Data formData)
    {
        DateTime now = DateTime.Now;
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            try
            {
                ee.BeginTransaction();
                var IPRTemp1_SqlParams = new { FormInstID = formData.APP_EFORM_COMMON.FormInstID };
                var data = Convert.ToInt32(ee.ExecuteScalar(string.Format(@"select count(*) from [TOPCO_CONTRACT].[dbo].[IPR_MAIN] where FormInstID  = @FormInstID"), IPRTemp1_SqlParams));
                if (data == 0)
                {
                    var IPRMain_SqlParams = new { CoCode = formData.APP_EFORM_COMMON.Cocode, IPR_ID = formData.FRM163.IPR_ID, FormInstID = formData.APP_EFORM_COMMON.FormInstID, ApplyEmpNo = formData.APP_EFORM_COMMON.ApplyEmpNo, ApplyEmpName = formData.APP_EFORM_COMMON.ApplyEmpName, Time = now.ToString("yyyy-MM-dd HH:mm:ss"), NationName = formData.FRM163_D1[0].TM_NationName, TM_Name = formData.FRM163_D1[0].TM_Name, TM_Color = formData.FRM163_D1[0].TM_Color, TM_ProductName = formData.FRM163_D1[0].TM_Products };

                    ee.Execute(string.Format(@"insert into [TOPCO_CONTRACT].[dbo].[IPR_MAIN] (CoCode, Category, IPR_ID, FormInstID, SUser, SUserName, SDateTime, XUser, XUserName, XDateTime, XStatus, NationName, TM_Name, TM_Color, TM_ProductName) 
                                            values (@CoCode,'TM',@IPR_ID,@FormInstID,@ApplyEmpNo,@ApplyEmpName,@Time,@ApplyEmpNo,@ApplyEmpName,@Time,'1',@NationName,@TM_Name,@TM_Color,@TM_ProductName)"), IPRMain_SqlParams);
                }
                var IPRTemp2_SqlParams = new { CoCode = formData.APP_EFORM_COMMON.Cocode, IPR_ID = formData.FRM163.IPR_ID };
                data = Convert.ToInt32(ee.ExecuteScalar(string.Format(@"select count(*) from [TOPCO_CONTRACT].[dbo].[IPR_FILE] where CoCode=@CoCode and Category='TM' and IPR_ID  = @IPR_ID"), IPRTemp2_SqlParams));
                if (data == 0)
                {
                    var IPRFile_SqlParams = new { CoCode = formData.APP_EFORM_COMMON.Cocode, IPR_ID = formData.FRM163.IPR_ID, ApplyEmpNo = formData.APP_EFORM_COMMON.ApplyEmpNo, ApplyEmpName = formData.APP_EFORM_COMMON.ApplyEmpName, Time = now.ToString("yyyy-MM-dd HH:mm:ss"), TM_LogoName = formData.FRM163_D1[0].TM_LogoName };

                    ee.Execute(string.Format(@"insert into [TOPCO_CONTRACT].[dbo].[IPR_FILE] (CoCode, XUser, XUserName, XDateTime, Category, FileTypeName, IPR_ID, FileName) 
                                            values (@CoCode,@ApplyEmpNo,@ApplyEmpName,@Time,'TM',N'商標圖形',@IPR_ID,@TM_LogoName)"), IPRFile_SqlParams);
                }

                data = Convert.ToInt32(ee.ExecuteScalar(string.Format(@"select count(*) from [TOPCO_CONTRACT].[dbo].[IPR_FORM] where FormInstID  = @FormInstID"), IPRTemp1_SqlParams));
                if (data == 0)
                {
                    var IPRForm_SqlParams = new { CoCode = formData.APP_EFORM_COMMON.Cocode, IPR_ID = formData.FRM163.IPR_ID, FormInstID = formData.APP_EFORM_COMMON.FormInstID, ApplyEmpNo = formData.APP_EFORM_COMMON.ApplyEmpNo, ApplyEmpName = formData.APP_EFORM_COMMON.ApplyEmpName, Time = now.ToString("yyyy-MM-dd HH:mm:ss") };

                    ee.Execute(string.Format(@"insert into [TOPCO_CONTRACT].[dbo].[IPR_FORM] (CoCode, Category, XUser, XUserName, XDateTime, XStatus, FormID, FormInstID, IPR_ID) 
                                            values (@CoCode,'TM',@ApplyEmpNo,@ApplyEmpName,@Time,0,'163',@FormInstID,@IPR_ID)"), IPRForm_SqlParams);

                }
                ee.Commit();
                return "true";
            }
            catch (Exception ex)
            {
                ee.Rollback();
                _logSrv.Log(LogLevel.Warning, ex, string.Format("資料寫入智財權平台失敗,{0},{1}", formData.APP_EFORM_COMMON.FormInstID, ex.ToString()));
                return "";
            }
        }

    }


}