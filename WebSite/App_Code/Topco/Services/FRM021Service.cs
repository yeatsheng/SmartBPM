using BPM.Client.ESB;
using iTextSharp.text;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Linq;
using System.ServiceModel.Channels;
using System.Web;
using Topco.DAL;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;

/// <summary>
/// FRM021Service 的摘要描述
/// </summary>
public class FRM021Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    private const string FORM_ID = "021";
    public FRM021Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
        _logSrv = new LogService();
    }
    /// <summary>
    /// 取得專案簽核的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationP(Form021Data formData, UserInfoModel loginUser)
    {
        var nextUser = string.Empty;

        if (!string.IsNullOrEmpty(formData.FRM021.ProjNo))
        {
            List<string> applylist = new List<string>();
            List<string> projempnolist = new List<string>();
            applylist.Add(formData.APP_EFORM_COMMON.ApplyEmpNo);
            var projectData = GetProjectData(formData, loginUser);
            if (projectData.Contains("_"))
            {
                var projectInfo = projectData.Split('_');
                if (!string.IsNullOrEmpty(projectInfo[1]))
                {
                    return "API_" + projectInfo[1];
                }
            }
            else
            {
                projempnolist = projectData.Split(';').ToList(); //專案簽核人員資料
            }

            List<string> stationASigners = GetAllUsersInStationA(formData).Split(';').ToList(); //階層主管簽核人員資料
            var projlist = projempnolist.Except(stationASigners); //撈取專案簽核人員不存在階層主管簽核人員，專案簽核人員存在階層主管簽核人員的，這邊不管，反正階層主管那邊會撈到
            projlist = projlist.Except(applylist);//專案簽核人員排除掉發起人
            nextUser = string.Join(";", projlist);
        }

        return nextUser;
    }
    /// <summary>
    /// 取得會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationH(Form021Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN, formData.APP_EFORM_COMMON.IsCosignByAdd);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }
    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationA(Form021Data formData)
    {
        var bpChainId = "supers-6";
        var appendUserId = "";
        var chairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman");
        var overseasGroupForm = new List<string>() { "T*", "Z*" };
        
        if (!string.IsNullOrEmpty(formData.FRM021.DocType) && formData.FRM021.DocType.Equals("E"))
        {
            bpChainId = "supers-1";
            if (!string.IsNullOrEmpty(formData.FRM021.GroupForm)
                && overseasGroupForm.Contains(formData.FRM021.GroupForm))
                appendUserId = chairman;
        }
        else if(!string.IsNullOrEmpty(formData.FRM021.NeedSeal) && formData.FRM021.NeedSeal.Equals("Y") 
                && !string.IsNullOrEmpty(formData.FRM021.GroupForm) && formData.FRM021.GroupForm.Equals("T*"))
        {
            bpChainId = "supers-2";
        }
        else if (!string.IsNullOrEmpty(formData.FRM021.ProjNo)
            || (GetIsSbu(formData) && !string.IsNullOrEmpty(formData.FRM021.GroupForm)
                && overseasGroupForm.Contains(formData.FRM021.GroupForm)))
        {
            bpChainId = "supers-3";
        }

        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo, appendUserId);
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    /// <summary>
    /// 取得會計處主管，崇越公司會計處(00220)的主管工號
    /// </summary>
    /// <returns></returns> 
    public string GetAccountingLeader()
    {
        var nextUser = _procSrv.GetLeader("A", "00220");
        return nextUser;
    }
    /// <summary>
    /// 取得財務長工號
    /// </summary>
    /// <param name="coCode">表單公司別</param>
    /// <returns>財務長工號</returns>
    public string GetCFO(string coCode)
    {
        return _procSrv.GetBPRoleUser(coCode, "CFO");
    }
    /// <summary>
    /// 取得專案簽核人員資料
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    private string GetProjectData(Form021Data formData, UserInfoModel loginUser)
    {
        var empnos = "";
        var msg = "";
        var msgresult = "";
        List<string> list = new List<string>();
        var result = string.Empty;
        var _commonSrv = new CommonService();
        var _configSrv = new ConfigService();
        var url = string.Format("{0}/CommonApi/EIP/{1}", _configSrv.GetSetting("PreSiteURL"), "GetProjEmpNo");
        object postdata = new { ProjNo = formData.FRM021.ProjNo };        
        try
        {
            var postapi = _commonSrv.PostAPI(formData.APP_EFORM_COMMON.ApplyEmpNo, loginUser.UserPwd, url, JsonConvert.SerializeObject(postdata), out result);
            if (postapi)
            {
                JsonTextReader jsonTextReader = new JsonTextReader(new StringReader(result));
                jsonTextReader.SupportMultipleContent = true;
                if (jsonTextReader.Read())
                {
                    var data = JsonConvert.DeserializeObject<Dictionary<string, object>>(result);
                    if (data["ResponseData"] != null)
                    {
                        var responsedata = data["ResponseData"].ToString();
                        var ProjEmpNoData = JsonConvert.DeserializeObject<ProjEmpNoObj[]>(responsedata);
                        foreach (var item in ProjEmpNoData)
                        {
                            list.Add(item.EmpNo);
                        }
                        empnos = string.Join(";", list);
                    }
                }
            }
            else
            {
                msg = result;
                _logSrv.Log(LogLevel.Information, result);
            }
        }
        catch (Exception ex)
        {
            msg = ex.Message;
            _logSrv.Log(LogLevel.Information, ex);
        }

        if (!string.IsNullOrEmpty(msg))
            msgresult = empnos + "_" + msg;
        else
            msgresult = empnos;

        return msgresult;
    }
    /// <summary>
    /// 取得是否為幕僚單位SQL語法
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    /// true是業務 false是其他部門
    private bool GetIsSbu(Form021Data formData)
    {
        object result = null;
        var issbu = false;
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = string.Format(@"select sbu from DCD002$master 
                                      where cocode=:cocode and deptno=:deptno");
            var sqlParams = new { cocode=formData.APP_EFORM_COMMON.Cocode,deptno=formData.APP_EFORM_COMMON.ApplyDeptNO };
            result = ee.ExecuteScalar(sql, sqlParams);
            string sbu = Convert.ToString(result);
            if (string.IsNullOrEmpty(sbu))
            {
                _logSrv.Log(LogLevel.Information, string.Format("GetIsSbu_{0}_{1}: the sbu is empty in dcd002$master.", 
                    formData.APP_EFORM_COMMON.Cocode, formData.APP_EFORM_COMMON.ApplyDeptNO));
            }
            else
            {
                if (sbu.Equals("1"))
                {
                    issbu = true;
                }
            }
        }
        return issbu;
    }
    /// <summary>
    /// 取得集董前一個簽核人
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    public string ReportToPreSigner(Form021Data formData)
    {
        var reporttopresigner = "";
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董
        List<string> stationASigners = GetAllUsersInStationA(formData).Split(';').ToList(); //階層主管簽核人員資料
        for (var i = 0; i < stationASigners.Count; i++)
        {
            if (stationASigners[i].Equals(groupChairman) && !i.Equals(0))
                reporttopresigner = stationASigners[i - 1];
        }
        return reporttopresigner;
    }

    #region UI Data
    /// <summary>
    /// 取得申請種類
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public IEnumerable<FRM021_R1> GetDoc(string cocode)
    {
        var sql = "";
        var result = new List<FRM021_R1>().AsEnumerable();
        var sqlParams = new { cocode = cocode };
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            sql = string.Format(@"SELECT FRM021_R1.DocNo, FRM021_R1.DocName, FRM021_R1.DocType, FRM021_R1.IsPersonal,FRM021_R1.TitleKey
                                  FROM FRM021_R3
                                  INNER JOIN FRM021_R1 ON FRM021_R3.GroupDoc = FRM021_R1.GroupDoc 
	                              AND ((FRM021_R1.StartDate IS NULL AND FRM021_R1.EndDate IS NULL)
		                          OR (FRM021_R1.StartDate IS NULL AND GETDATE() < FRM021_R1.EndDate)
		                          OR (FRM021_R1.EndDate IS NULL AND GETDATE() > FRM021_R1.StartDate)
		                          OR (FRM021_R1.StartDate IS NOT NULL AND FRM021_R1.EndDate IS NOT NULL 
			                      AND GETDATE() BETWEEN FRM021_R1.StartDate AND FRM021_R1.EndDate))
	                              AND FRM021_R1.Status = 'Y' 
                                  WHERE ((FRM021_R3.StartDate IS NULL AND FRM021_R3.EndDate IS NULL)
		                          OR (FRM021_R3.StartDate IS NULL AND GETDATE() < FRM021_R3.EndDate)
		                          OR (FRM021_R3.EndDate IS NULL AND GETDATE() > FRM021_R3.StartDate)
		                          OR (FRM021_R3.StartDate IS NOT NULL AND FRM021_R3.EndDate IS NOT NULL 
			                      AND GETDATE() BETWEEN FRM021_R3.StartDate AND FRM021_R3.EndDate))
	                              AND FRM021_R3.Status = 'Y' AND FRM021_R3.CoCode = @cocode
                                  ORDER BY FRM021_R1.OrderNo");
            if (ee.Query<FRM021_R1>(sql, sqlParams).Count().Equals(0))
            {
                sql = string.Format(@"SELECT FRM021_R1.DocNo, FRM021_R1.DocName, FRM021_R1.DocType, FRM021_R1.IsPersonal,FRM021_R1.TitleKey
                                      FROM FRM021_R3
                                      INNER JOIN FRM021_R1 ON FRM021_R3.GroupDoc = FRM021_R1.GroupDoc 
	                                  AND ((FRM021_R1.StartDate IS NULL AND FRM021_R1.EndDate IS NULL)
		                              OR (FRM021_R1.StartDate IS NULL AND GETDATE() < FRM021_R1.EndDate)
		                              OR (FRM021_R1.EndDate IS NULL AND GETDATE() > FRM021_R1.StartDate)
		                              OR (FRM021_R1.StartDate IS NOT NULL AND FRM021_R1.EndDate IS NOT NULL 
			                          AND GETDATE() BETWEEN FRM021_R1.StartDate AND FRM021_R1.EndDate))
	                                  AND FRM021_R1.Status = 'Y' 
                                      WHERE ((FRM021_R3.StartDate IS NULL AND FRM021_R3.EndDate IS NULL)
		                              OR (FRM021_R3.StartDate IS NULL AND GETDATE() < FRM021_R3.EndDate)
		                              OR (FRM021_R3.EndDate IS NULL AND GETDATE() > FRM021_R3.StartDate)
		                              OR (FRM021_R3.StartDate IS NOT NULL AND FRM021_R3.EndDate IS NOT NULL 
			                          AND GETDATE() BETWEEN FRM021_R3.StartDate AND FRM021_R3.EndDate))
	                                  AND FRM021_R3.Status = 'Y' AND FRM021_R3.CoCode = '*'
                                      ORDER BY FRM021_R1.OrderNo");
            }
            result = ee.Query<FRM021_R1>(sql, sqlParams);
        }

        return result;
    }
    #region JSON格式回傳的作法(先保留)
    //public string GetDoc(string cocode)
    //{
    //    var sql = "";
    //    var dt = new DataTable();
    //    var sqlParams = new { cocode = cocode };
    //    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
    //    {
    //        sql = string.Format(@"SELECT DocNo, DocName, DocType,DocClass, IsPersonal
    //                              FROM FRM021_R1
    //                              WHERE ((StartDate IS NULL AND EndDate IS NULL)
		  //                        OR (StartDate IS NULL AND GETDATE() < EndDate)
		  //                        OR (EndDate IS NULL AND GETDATE() > StartDate)
		  //                        OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate))
	   //                           AND Status = 'Y' AND CoCode = @cocode ORDER BY OrderNo");
    //        if (ee.ExecuteDataTable(sql,sqlParams).Rows.Count.Equals(0))
    //        {
    //            sql = string.Format(@"SELECT DocNo, DocName, DocType,DocClass, IsPersonal
    //                                  FROM FRM021_R1
    //                                  WHERE ((StartDate IS NULL AND EndDate IS NULL)
		  //                            OR (StartDate IS NULL AND GETDATE() < EndDate)
		  //                            OR (EndDate IS NULL AND GETDATE() > StartDate)
		  //                            OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate))
	   //                               AND Status = 'Y' AND CoCode = '*' AND CHARINDEX(@cocode, GroupCoCode) > 0 ORDER BY OrderNo");
    //            if (ee.ExecuteDataTable(sql, sqlParams).Rows.Count.Equals(0))
    //            {
    //                sql = string.Format(@"SELECT DocNo, DocName, DocType,DocClass, IsPersonal
    //                                      FROM FRM021_R1
    //                                      WHERE ((StartDate IS NULL AND EndDate IS NULL)
		  //                                OR (StartDate IS NULL AND GETDATE() < EndDate)
		  //                                OR (EndDate IS NULL AND GETDATE() > StartDate)
		  //                                OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate))
	   //                                   AND Status = 'Y' AND CoCode = '*' AND GroupCoCode = '*' ORDER BY OrderNo");
    //            }
    //        }
    //        dt = ee.ExecuteDataTable(sql, sqlParams);
    //    }
    //    var strJson = "";
    //    if (dt.Rows.Count > 0)
    //    {
    //        strJson = JsonConvert.SerializeObject(dt);
    //    }
    //    return strJson;
    //}
    #endregion
    /// <summary>
    /// 取得文件類型
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns> 
    public IEnumerable<FRM021_R2> GetDocClass(string cocode)
    {
        var sql = "";
        var result = new List<FRM021_R2>().AsEnumerable();
        var sqlParams = new { cocode = cocode };
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            sql = string.Format(@"SELECT FRM021_R2.*
                                  FROM FRM021_R3
                                  INNER JOIN FRM021_R2 ON FRM021_R3.GroupForm = FRM021_R2.GroupForm
	                              AND ((FRM021_R2.StartDate IS NULL AND FRM021_R2.EndDate IS NULL)
		                          OR (FRM021_R2.StartDate IS NULL AND GETDATE() < FRM021_R2.EndDate)
		                          OR (FRM021_R2.EndDate IS NULL AND GETDATE() > FRM021_R2.StartDate)
		                          OR (FRM021_R2.StartDate IS NOT NULL AND FRM021_R2.EndDate IS NOT NULL 
			                      AND GETDATE() BETWEEN FRM021_R2.StartDate AND FRM021_R2.EndDate))
	                              AND FRM021_R2.Status = 'Y' 
                                  WHERE ((FRM021_R3.StartDate IS NULL AND FRM021_R3.EndDate IS NULL)
		                          OR (FRM021_R3.StartDate IS NULL AND GETDATE() < FRM021_R3.EndDate)
		                          OR (FRM021_R3.EndDate IS NULL AND GETDATE() > FRM021_R3.StartDate)
		                          OR (FRM021_R3.StartDate IS NOT NULL AND FRM021_R3.EndDate IS NOT NULL 
				                  AND GETDATE() BETWEEN FRM021_R3.StartDate AND FRM021_R3.EndDate))
	                              AND FRM021_R3.Status = 'Y' AND FRM021_R3.CoCode = @cocode");
            if (ee.Query<FRM021_R2>(sql, sqlParams).Count().Equals(0))
            {
                sql = string.Format(@"SELECT FRM021_R2.*
                                      FROM FRM021_R3
                                      INNER JOIN FRM021_R2 ON FRM021_R3.GroupForm = FRM021_R2.GroupForm
	                                  AND ((FRM021_R2.StartDate IS NULL AND FRM021_R2.EndDate IS NULL)
		                              OR (FRM021_R2.StartDate IS NULL AND GETDATE() < FRM021_R2.EndDate)
		                              OR (FRM021_R2.EndDate IS NULL AND GETDATE() > FRM021_R2.StartDate)
		                              OR (FRM021_R2.StartDate IS NOT NULL AND FRM021_R2.EndDate IS NOT NULL 
			                          AND GETDATE() BETWEEN FRM021_R2.StartDate AND FRM021_R2.EndDate))
	                                  AND FRM021_R2.Status = 'Y' 
                                      WHERE ((FRM021_R3.StartDate IS NULL AND FRM021_R3.EndDate IS NULL)
		                              OR (FRM021_R3.StartDate IS NULL AND GETDATE() < FRM021_R3.EndDate)
		                              OR (FRM021_R3.EndDate IS NULL AND GETDATE() > FRM021_R3.StartDate)
		                              OR (FRM021_R3.StartDate IS NOT NULL AND FRM021_R3.EndDate IS NOT NULL 
				                      AND GETDATE() BETWEEN FRM021_R3.StartDate AND FRM021_R3.EndDate))
	                                  AND FRM021_R3.Status = 'Y' AND FRM021_R3.CoCode = '*'");                
            }
            result = ee.Query<FRM021_R2>(sql, sqlParams);
        }
        return result;
    }
    #endregion
}

class ProjEmpNoObj
{
    public string EmpNo { get; set; }
}