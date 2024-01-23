using iTextSharp.text;
using iTextSharp.text.pdf.parser.clipper;
using Newtonsoft.Json;
using NLog.LayoutRenderers;
using System;
using System.Collections.Generic;
using System.Data;
using System.Diagnostics;
using System.IO;
using System.Linq;
using System.Web;
using System.Windows.Forms;
using Topco.DAL;
using Topco.DAL.Services.DB;
using Topco.Utility.Extends;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;

/// <summary>
/// FRM022Service 的摘要描述
/// </summary>
public class FRM022Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    private const string FORM_ID = "022";
    private const string FORM_NO = "FRM022";
    public FRM022Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
        _logSrv = new LogService();
    }
    /// <summary>
    /// 取得相關會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationB(Form022Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN, formData.APP_EFORM_COMMON.IsCosignByAdd);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }

    /// <summary>
    /// 取得負責人員階層主管資料
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationA(Form022Data formData)
    {

        var bpChainId = "";
        DataTable dt = new DataTable();
        //取得簽核層級SQL語法
        dt = GetBPChainID(formData.APP_EFORM_COMMON.Cocode, formData.FRM022.ApplyType);
        foreach (DataRow row in dt.Rows)
        {
            bpChainId = row["BPChainID"].ToString();
        }
        //取得簽核人員清單
        List<string> Users = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo).Split(';').ToList();

        string UsersStationE = GetAllUsersInStationE(formData);

        //2.取得的所有簽核人員移除含有執行長(CEO)的簽核人員
        string CEO = GetCEO(formData);
        Users.Remove(CEO);

        var directLeader = _procSrv.GetLeaderFromEmployee(formData.APP_EFORM_COMMON.Cocode, formData.APP_EFORM_COMMON.ApplyEmpNo);
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董

        //所有簽核人員含有集董(GroupChairman) 且 申請人員直屬主管是集董 且 主表{ DestinationUserE } 不包含集董
        if (Users.Contains(groupChairman) && directLeader.Equals(groupChairman) && UsersStationE.Equals(groupChairman))
        {
            Users.Remove(groupChairman);
        }

        //所有簽核人員含有集董(GroupChairman) 且 申請人員直屬主管不是集董 且((表單公司別 = J10 或 主表{ ApplyEmpPraCoCode } = J10)
        //且 主表{ HasClassA } = N 且 主表{ HasClassC } = N 且 主表{ HasClassB } = Y)
        if (Users.Contains(groupChairman) && !directLeader.Equals(groupChairman) && (formData.APP_EFORM_COMMON.Cocode == "J10" || formData.FRM022.ApplyEmpPraCoCode == "J10") && formData.FRM022.HasClassB == "Y")
        {
            Users.Remove(groupChairman);
        }

        var nextUsers = string.Join(";", Users.ToArray());

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;

    }
    /// <summary>
    /// E-權責主管
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationE(Form022Data formData)
    {
        var BPRoleID = "CEO"; //1.預設簽核角色CEO
        var bpChainId = "supers-5";//協理
        List<string> Users = new List<string>();
        var CEO = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, BPRoleID).Split(';').ToList();
        //2.若申請類別ApplyType = 5(調撥移轉)，則取得簽核至協理層級的最後一人
        if (formData.FRM022.ApplyType == "5")
        {
            Users.Add(_procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo).Split(';').ToList().Last());
        }
        else
        {
            Users = CEO;
        }
        var directLeader = _procSrv.GetLeaderFromEmployee(formData.APP_EFORM_COMMON.Cocode, formData.APP_EFORM_COMMON.ApplyEmpNo);
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董
        //所有簽核人員含有集董(GroupChairman) 且 申請人員直屬主管是集董 且 簽核角色(CEO)不是集董
        if (Users.Contains(groupChairman) && directLeader.Equals(groupChairman) && !CEO.Contains(groupChairman))
        {
            Users.Remove(groupChairman);
        }
        //所有簽核人員含有集董(GroupChairman) 且 申請人員直屬主管不是集董 且 ((表單公司別 =J10或 主表{ApplyEmpPraCoCode})=J10) 且 主表{HasClassB}=Y
        if (Users.Contains(groupChairman) && !directLeader.Equals(groupChairman) &&
            (formData.APP_EFORM_COMMON.Cocode == "J10" || formData.FRM022.ApplyEmpPraCoCode == "J10") && formData.FRM022.HasClassB == "Y")
        {
            Users.Remove(groupChairman);
        }

        var nextUsers = string.Join(";", Users.ToArray());

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;

    }



    /// <summary>
    /// 取得公司簽核層級SQL語法(取得一般簽核層級SQL語法)
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="ApplyType"></param>
    /// <returns></returns>
    public DataTable GetBPChainID(string cocode, string ApplyType)
    {
        DataTable dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParams = new { cocode = cocode, ApplyType = ApplyType };
            //取得公司簽核層級SQL語法
            var sqlByCoCode = string.Format(@"
                SELECT BPChainID FROM FRM022_R1
                WHERE ((StartDate IS NULL AND EndDate IS NULL)
		                  OR (StartDate IS NULL AND GETDATE() < EndDate)
		                  OR (EndDate IS NULL AND GETDATE() > StartDate)
		                  OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate))
	                  AND CoCode = @cocode AND ApplyType = @ApplyType  
                                    ");
            dt = ee.ExecuteDataTable(sqlByCoCode, sqlParams);
            //若撈取出的資料筆數為0，改撈取一般簽核層級
            if (dt.Rows.Count == 0)
            {
                dt.Clear();
                //取得一般簽核層級SQL語法
                var sql = string.Format(@"
                SELECT BPChainID FROM FRM022_R1
                WHERE ((StartDate IS NULL AND EndDate IS NULL)
		                  OR (StartDate IS NULL AND GETDATE() < EndDate)
		                  OR (EndDate IS NULL AND GETDATE() > StartDate)
		                  OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate))
	                  AND CoCode = '*' AND ApplyType = @ApplyType

                                    ");
                dt = ee.ExecuteDataTable(sql, sqlParams);
            }
        }
        return dt;
    }


    /// <summary>
    /// GetCEO
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetCEO(Form022Data formData)
    {
        var BPRoleID = "CEO"; //1.預設簽核角色CEO
        List<string> Users = new List<string>();

        Users = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, BPRoleID).Split(';').ToList();

        var nextUsers = string.Join(";", Users.ToArray());

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;

    }

    #region UI Data

    /// <summary>
    ///取得公司申請類別的SQL
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetApplyType(string cocode)
    {
        DataTable dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParamsByFormCocode = new { cocode = cocode };
            var sqlByFormCocode = string.Format(@"
                                SELECT ApplyType, ApplyTypeName, TitleKey
                                FROM FRM022_R1 
                                WHERE ((StartDate IS NULL AND EndDate IS NULL)
		                                OR (StartDate IS NULL AND GETDATE() < EndDate)
		                                OR (EndDate IS NULL AND GETDATE() > StartDate)
		                                OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate))
	                                AND CoCode = @cocode
                                ORDER BY OrderNo
                                    ");
            dt = ee.ExecuteDataTable(sqlByFormCocode, sqlParamsByFormCocode);
            //若撈取出的資料筆數為0，改撈取一般公司的申請類別
            if (dt.Rows.Count == 0)
            {
                var sqlParams = new { cocode = cocode };
                var sql = string.Format(@"
                                SELECT ApplyType, ApplyTypeName, TitleKey
                                FROM FRM022_R1 
                                WHERE ((StartDate IS NULL AND EndDate IS NULL)
		                                  OR (StartDate IS NULL AND GETDATE() < EndDate)
		                                  OR (EndDate IS NULL AND GETDATE() > StartDate)
		                                  OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate))
	                                  AND CoCode = '*'
                                ORDER BY OrderNo
                                    ");
                dt = ee.ExecuteDataTable(sql, sqlParams);
            }

        }

        return dt;
    }

    /// <summary>
    ///取得預設資產資料的SQL
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetAsNo(string cocode)
    {
        DataTable dt = new DataTable();
        {
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString))
            {
                var sqlParamsByFormCocode = new { cocode = cocode };
                var sqlByFormCocode = string.Format(@"
                            select a.cocode, a.astype, a.asno, a.asdesc, a.getdate, 
		                            a.leeamt, a.keepuser, b.empnamec keepusername, a.storage  
                            from dfx011 a
                            left join dcd003 b on a.cocode = b.cocode and a.keepuser = b.empno 
                            where a.asstatus = '0' and a.astype in ('A', 'B', 'C') and a.cocode =:cocode
                            order by a.storage, a.glsort, a.asno

                                    ");
                dt = ee.ExecuteDataTable(sqlByFormCocode, sqlParamsByFormCocode);
            }
        }
        return dt;
    }
    ////呼叫api
    //public DataTable GetAsNoByTT(string cocode, out string msg)
    //{
    //    var stopwatch = Stopwatch.StartNew();
    //    msg = string.Empty;
    //    DataTable dt = new DataTable();
    //    List<string> list = new List<string>();
    //    var result = string.Empty;
    //    string Proj_Name = "FRM022";
    //    var _commonSrv = new CommonService();
    //    var _configSrv = new ConfigService();
    //    var url = string.Format("{0}/CommonApi/EIP/{1}", _configSrv.GetSetting("PreSiteURL"), "GetClassABCAssets");
    //    object postdata = new { CoCode = cocode.PadRight(3, 'X') };
    //    try
    //    {
    //        var postapi = _commonSrv.PostAPI("", "", url, JsonConvert.SerializeObject(postdata), out result);
    //        if (postapi)
    //        {
    //            JsonTextReader jsonTextReader = new JsonTextReader(new StringReader(result));
    //            jsonTextReader.SupportMultipleContent = true;
    //            if (jsonTextReader.Read())
    //            {
    //                var data = JsonConvert.DeserializeObject<Dictionary<string, object>>(result);
    //                if (data["ResponseNo"].ToString() == "0000")
    //                {
    //                    if (data["ResponseData"] != null)
    //                    {
    //                        var responsedata = data["ResponseData"].ToString();
    //                        dt = JsonConvert.DeserializeObject<DataTable>(responsedata);
    //                        msg = string.Empty;
    //                    }
    //                }
    //                else//API錯誤
    //                {
    //                    dt = null;
    //                    msg = result;
    //                    _logSrv.Log(LogLevel.Information, string.Format("{0}：{1}：{2}", Proj_Name, "GetClassABCAssets", result));
    //                }
    //            }
    //        }///連線相關錯誤
    //        else
    //        {
    //            dt = null;
    //            msg = result;
    //            _logSrv.Log(LogLevel.Information, string.Format("{0}：{1}：{2}", Proj_Name, "GetClassABCAssets", result));
    //        }
    //    }
    //    catch (Exception ex)
    //    {
    //        dt = null;
    //        _logSrv.Log(LogLevel.Information, string.Format("{0}：{1}：{2}\r\n {3}", Proj_Name, "GetClassABCAssets", ex.Message, ex.StackTrace));
    //    }

    //    stopwatch.Stop();
    //    _logSrv.Log(LogLevel.Information, string.Format("{0}：{1}：所花費時間為：{2}毫秒", Proj_Name, "GetClassABCAssets", stopwatch.ElapsedMilliseconds));
    //    return dt;
    //}

    /// <summary>
    ///取得人員資料SQL語法
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetNewKeepUser()
    {
        DataTable dt = new DataTable();
        {
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
            {
                //var sqlParamsByFormCocode = new { cocode = cocode };
                var sqlByFormCocode = string.Format(@"
                select distinct empno,empnamec, (empno || ' ' || empnamec) as formattext from 
                (
                    select distinct c.*, row_number() over(partition by c.empno order by c.cocode asc) n 
                    from(
                        select distinct a.cocode,a.empno,a.empnamec,a.empnamee
                        from jps.dcd003$master a
                        inner join jps.dcd001$master b on a.cocode=b.cocode
                        where a.cocode not in ('C') and b.eip_active='Y' 
                                and a.quitdate is null 
                                and instr(a.EMPNO, '$') = 0 and instr(a.EMPNO, '!') = 0 and instr(a.EMPNO, '*') = 0 
                                and instr(a.EMPNO, '#') = 0 and instr(a.EMPNO, '?') = 0 and instr(a.EMPNO, '@') = 0
                    ) c
                ) d

                                                 ");
                dt = ee.ExecuteDataTable(sqlByFormCocode, null);
            }
        }
        return dt;
    }

    /// <summary>
    ///取得特定資產編號的資產資料的SQL,
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetAsNo(string cocode, string[] aryAsNo)
    {
        DataTable dt = new DataTable();
        {
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString))
            {
                string strAsNo = string.Join("','", aryAsNo);
                strAsNo = string.Format("'{0}'", strAsNo);
                var sqlParams = new
                {
                    cocode = cocode
                };
                var sql = string.Format(@"
                            select a.cocode, a.astype, a.asno, a.asdesc, a.getdate, 
		                            a.leeamt, a.keepuser, b.empnamec keepusername, a.storage  
                            from dfx011 a
                            left join dcd003 b on a.cocode = b.cocode and a.keepuser = b.empno 
                            where a.asstatus = '0' and a.astype in ('A', 'B', 'C') and a.cocode =:cocode
                                  and a.asno in (:asno) 
                            order by a.storage, a.glsort, a.asno

                                    ");
                sql = sql.Replace(":asno", strAsNo);
                dt = ee.ExecuteDataTable(sql, sqlParams);
            }
        }
        return dt;
    }
    #endregion


}