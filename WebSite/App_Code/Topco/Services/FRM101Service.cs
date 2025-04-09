using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using System.Net.Http;

/// <summary>
/// FRM101Service 的摘要描述
/// </summary>
public class FRM101Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "101";

    public FRM101Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }

    public void SetHttpClientLogin(HttpClient client, string userID, string userPWD)
    {
        try
        {
            // 根據環境切換 URL
            string LoginURL;
            var host = HttpContext.Current.Request.Url.Host.ToLower();
            if (host.Contains("localhost") || host.Contains("dev"))
                LoginURL = "https://logindev.topco-global.com/nidp/idff/sso";
            else if (host.Contains("uat"))
                LoginURL = "https://loginuat.topco-global.com/nidp/idff/sso";
            else
                LoginURL = "https://login.topco-global.com/nidp/idff/sso";

            var formData = new Dictionary<string, string>()
        {
            { "option", "credential" },
            { "Ecom_User_ID", userID },
            { "Ecom_Password", userPWD }
        };

            var content = new FormUrlEncodedContent(formData);
            var response = client.PostAsync(LoginURL, content).Result;

            if (!response.IsSuccessStatusCode)
            {
                throw new Exception("SSO登入失敗：" + response.StatusCode);
            }
        }
        catch (Exception ex)
        {
            throw new Exception("登入發生錯誤：" + ex.Message);
        }
    }




    //public void SetHttpClientLogin(HttpClient client, string userID, string userPWD)
    //{
    //    try
    //    {
    //        userID = "ap_admin";
    //        userPWD = "ap_admin"; // 正式區要改成 smc2006$

    //        string LoginURL = "https://logindev.topco-global.com/nidp/idff/sso";
    //        // 依照環境切換為下列之一：
    //        // DEV:  https://logindev.topco-global.com/nidp/idff/sso
    //        // UAT:  https://loginuat.topco-global.com/nidp/idff/sso
    //        // PROD: https://login.topco-global.com/nidp/idff/sso

    //        var formDataDic = new Dictionary<string, string>()
    //    {
    //        { "option" , "credential" },
    //        { "Ecom_User_ID" , userID },
    //        { "Ecom_Password" , userPWD }
    //    };

    //        var formData = new FormUrlEncodedContent(formDataDic);

    //        // 執行登入
    //        var logingResp = client.PostAsync(LoginURL, formData).Result;
    //    }
    //    catch (Exception ex)
    //    {
    //        throw ex;
    //    }
    //}




    public class MyReportService
    {
        public static List<MyReportDto> SelectMyReportLackList(string cocode, string ym)
        {
            using (HttpClient client = new HttpClient(new HttpClientHandler() { UseCookies = true }))
            {
                // 登入 SSO
                SSOHelper.SetHttpClientLogin(client, "ap_admin", "ap_admin");

                string apiUrl = "https://portaldev.topco-global.com/CommonApi/MyReport/SelectMyReportLackList";

                var body = new
                {
                    pCocode = cocode,
                    ym = ym
                };

                var content = new StringContent(JsonConvert.SerializeObject(body), Encoding.UTF8, "application/json");
                var response = client.PostAsync(apiUrl, content).Result;

                var jsonStr = response.Content.ReadAsStringAsync().Result;
                var jsonObj = JsonConvert.DeserializeObject<dynamic>(jsonStr);

                var list = jsonObj.ResponseData.ToObject<List<MyReportDto>>();
                return list;
            }
        }
    }

    public class MyReportDto
    {
        public string deptno { get; set; }
        public string empno { get; set; }
        public string empnamec { get; set; }
        public string deptabbv { get; set; }
        public string less_cnts { get; set; }
        public string lacklist { get; set; }
        public string report_type { get; set; }
        public string ym { get; set; }
        public string cocode { get; set; }
    }


    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationA(Form101Data formData)
    {
        var bpChainId = "supers-6";
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    /// <summary>
    /// 取得相關會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationB(Form101Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }

    /// <summary>
    /// 取得人員資料
    /// </summary>
    /// <returns>人員資料</returns>
    public DataTable GetEmp(string cocode)
    {
        var sql = string.Format(@"
    SELECT empno, empnamec 
    FROM dcd003$master
    WHERE cocode = '{0}'
        AND estatus <> '3' 
        AND (quitdate IS NULL OR quitdate >= TO_CHAR(LAST_DAY(ADD_MONTHS(SYSDATE, -2)) + 1, 'yyyyMMdd'))
    ORDER BY empno
", cocode);

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            return ee.ExecuteDataTable(sql);
        }
    }
    /// <summary>
    /// 取得部門資料
    /// </summary>
    /// <returns>部門資料</returns>
    public DataTable GetDept(string cocode)
    {
        var sql = string.Format(@"
    select deptno,deptabbv from dcd002$master
    WHERE cocode = '{0}' AND status='1'
    ORDER BY deptno
", cocode);


        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            return ee.ExecuteDataTable(sql);
        }
    }

    //綁定系統種類
    public DataTable GetMailType(IExecutionEngine ee)
    {
        var sql = string.Format(@"
                        SELECT TYPEID, TYPETEXT FROM FRM101_R1
WHERE (GETDATE() BETWEEN STARTDATE AND ENDDATE) OR (ENDDATE IS NULL AND GETDATE() > STARTDATE)
ORDER BY SORTNO
");

        return ee.ExecuteDataTable(sql);

    }



    //檢查申請人員是否有使用下載和匯入功能權限
    public bool GetCreatEmp(string cocode, string empno, string DEPTNO)
    {

        var result = false;
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                                   SELECT XStatus FROM FRM101_R3 
                               WHERE (COCODE = '{0}' AND EMPNO = '{1}') OR (COCODE = '{0}' AND DEPTNO = '{2}' AND NULLIF(EMPNO, '') IS NULL)
        ", cocode, empno, DEPTNO);

            var dt = ee.ExecuteDataTable(sql);
            if (dt.Rows.Count > 0)
            {
                result = true;
            }
        }
        return result;
    }

    /// <summary>
    /// 取得排除部門的選項資料
    /// </summary>
    /// <returns></returns>
    public DataTable GetExcludeDeptData(string cocode)
    {
        var sql = string.Format(@"
    SELECT m1.deptno, m1.deptabbv, m2.empno, m2.empnamec
    FROM dcd002 m1
    JOIN dcd003 m2 ON m1.deptno = m2.deptno
    WHERE m1.cocode = '{0}' 
      AND m1.status = '1'
      AND m2.cocode = '{0}' 
      AND (m2.estatus <> '3' 
           OR (m2.estatus = '3' AND m2.hiredate >= TO_CHAR(LAST_DAY(ADD_MONTHS(SYSDATE, -1)), 'yyyyMMdd'))
          )
      AND (m2.quitdate IS NULL OR m2.quitdate >= TO_CHAR(LAST_DAY(ADD_MONTHS(SYSDATE, -2)) + 1, 'yyyyMMdd'))

    ORDER BY m1.deptno, m2.empno
    ", cocode);

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString,cocode))
        {
            return ee.ExecuteDataTable(sql);
        }
    }

    /// <summary>
    /// 取得排除部門的選項資料
    /// </summary>
    /// <returns></returns>
    public DataTable GetExcludeDeptDataTEST()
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

    public string GetRemitEmpName(string empno, string cocode)//撈姓名
    {

        var sql = string.Format(@"
        SELECT m2.empnamec
        FROM dcd002 m1
        JOIN dcd003 m2 ON m1.deptno = m2.deptno
        WHERE m1.status = '1' 
          AND m1.cocode = '{0}'
          AND m2.cocode = '{0}'
          AND m2.empno = '{1}'
          AND (m2.estatus <> '3' 
               OR (m2.estatus = '3' AND m2.hiredate >= TO_CHAR(LAST_DAY(ADD_MONTHS(SYSDATE, -1)), 'yyyyMMdd'))
              )
          AND (m2.quitdate IS NULL OR m2.quitdate >= TO_CHAR(LAST_DAY(ADD_MONTHS(SYSDATE, -2)) + 1, 'yyyyMMdd'))
    ", cocode, empno);

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {
            //var result = ee.ExecuteScalar(sql);
            //return result.ToString();
            try
            {
                var result = ee.ExecuteScalar(sql);
                if (result != null)
                {
                    return result.ToString();
                }
                else
                {
                    // 输出调试信息或记录日志，以便检查为什么结果为 null
                    Console.WriteLine("Result is null");
                    return null; // 或者返回适当的默认值
                }
            }
            catch (Exception ex)
            {

                return null; // 或者返回适当的默认值
            }

        }

    }
    public string GetRemitDept(string deptno, string cocode)
    {
        var sql = string.Format(@"
        SELECT m1.deptabbv
        FROM dcd002 m1
        JOIN dcd003 m2 ON m1.deptno = m2.deptno
        WHERE m1.status = '1' 
          AND m1.deptno = '{0}' 
          AND m1.cocode = '{1}'
          AND m2.cocode = '{1}' 
          AND (m2.estatus <> '3' 
               OR (m2.estatus = '3' AND m2.hiredate >= TO_CHAR(LAST_DAY(ADD_MONTHS(SYSDATE, -1)), 'yyyyMMdd'))
              )
          AND (m2.quitdate IS NULL OR m2.quitdate >= TO_CHAR(LAST_DAY(ADD_MONTHS(SYSDATE, -2)) + 1, 'yyyyMMdd'))
    ", deptno, cocode);

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {
            var result = ee.ExecuteScalar(sql);

            // 檢查查詢結果是否為 null
            if (result != null)
            {
                return result.ToString();
            }
            else
            {
                // 查詢沒有返回結果，這裡返回空字符串
                return "";
            }
        }
    }

}