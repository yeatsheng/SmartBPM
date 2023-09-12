using BPM.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Reflection.Emit;
using System.Web;
using System.Windows.Forms;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;

/// <summary>
/// FRM147Service 的摘要描述
/// </summary>
public class FRM147Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "147";

    public bool result { get; private set; }

    public FRM147Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }
   
    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationA(Form147Data formData)
    {
        var bpChainId = "supers-5";
        var appendUserId = "";
        var chairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman");

        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo, appendUserId);
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    /// <summary>
    /// 取得相關會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationE(Form147Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }
    public DataTable GetR2ProvideMaterial()
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                                select * from FRM147_R2 where Status = 'Y' 
        ");

            return ee.ExecuteDataTable(sql);

        }

    }



    public DataTable GetPreworksByCocode(string cocode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = "select distinct Job, JobName, JobSort, Undertaker, UndertakerName from FRM147_R1 where Cocode = @cocode and Status = 'Y' order by JobSort";
            var sqlParas = new
            {
                cocode = cocode
            };

            return ee.ExecuteDataTable(sql, sqlParas);
        }
    }

    public DataTable GetR3TYPE(string RequiredTypeVal)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                                select * from FRM147_R3 where Status = 'Y' and RequiredType = '{0}'
        ", RequiredTypeVal);

            return ee.ExecuteDataTable(sql);

        }
        
    }


    public DataTable GetDeptList(string cocode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = @" SELECT DEPTNO, DEPTNO || DEPTABBV AS DEPTABBV FROM DCD002$MASTER WHERE COCODE=:COCODE AND STATUS='1' ORDER BY DEPTNO";
            var sqlParams = new
            {
                cocode = cocode
            };
            return ee.ExecuteDataTable(sql, sqlParams);
        }
    }
    public DataTable GetEmpnoList(string cocode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = @"SELECT B.DEPTABBV as deptname, A.EMPNO, A.EMPNAMEC
FROM DCD003$MASTER A, DCD002$MASTER B 
WHERE A.COCODE = B.COCODE AND A.DEPTNO = B.DEPTNO AND A.COCODE=:COCODE
AND A.QUITDATE IS NULL
AND SUBSTR(EMPNO, 1,1) NOT IN  (' ', '!', '#', '*', '?', '@')
AND A.ESTATUS <> 3
ORDER BY A.EMPNO";
            var sqlParams = new
            {
                cocode = cocode
            };

            return ee.ExecuteDataTable(sql, sqlParams); ;
        }
    }
    
    
    public DataTable GetFRM147_R1() //類別r1
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                        select * from FRM147_R1 where Status = 'Y'
");

            return ee.ExecuteDataTable(sql);

        }

    }

    public DataTable GetTakerEmpno()
    {
        var sql = string.Format(@"
                        SELECT empno, empnamec 
                        from dcd003$master d003　
                          WHERE cocode IN ('J10') and quitdate is null 
 AND (deptno = '11600' OR deptno = '16200' OR deptno = '01100')
                              
        ");
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {


            //return !(DT == null || DT.Rows.Count.Equals(0));

            return ee.ExecuteDataTable(sql);
        }
    }

    // <summary>
    // 取得集董前一個簽核人
   // </summary>
    // <param name = "formData" ></ param >
    // < returns ></ returns >
    public string ReportToPreSigner(Form147Data formData)//ex005
    {
        var reporttopresigner = "";
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董
        List<string> stationASigners = GetAllUsersInStationA(formData).Split(';').ToList(); //階層主管簽核人員資料
        //var loginUserID = userID;


        for (var i = 0; i < stationASigners.Count; i++)
        {
            if (stationASigners[i].Equals(groupChairman) && !i.Equals(0))
                reporttopresigner = stationASigners[i - 1];
        }
        return reporttopresigner;
    }




    public string CompareLogin(Form147Data formData, string userID)
    {
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董
        List<string> stationASigners = GetAllUsersInStationA(formData).Split(';').ToList(); //階層主管簽核人員資料
        var loginUserID = userID;

        string lastStationASigner = GetLastValue(stationASigners);


        if (loginUserID == lastStationASigner)
        {
            return loginUserID;

        }
        else {
            return null;
        }
        //return null; // 或者根據您的需求返回合適的值
    }
    public string GetLastValue(List<string> list)
    {
        if (list.Count > 1)
        {
            return list[list.Count - 2]; // 获取倒数第二个值
        }
        else if (list.Count == 1)
        {
            return list[0]; // 如果只有一个元素，则返回这个元素
        }
        else
        {
            return null; // 或者根据您的需求返回合适的值
        }
    }


    //public string GetExtNoTE11(string cocode, DateTime applicationDate)
    //{
    //    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.UMDBConnString))
    //    {
    //        //var sql = string.Format(@"SELECT ISOFF FROM DHR005 where COCODE=:COCODE AND OFFDATE=:OFFDATE");
    //        var sql = "SELECT ISOFF FROM DHR005 WHERE cocode = @COCODE AND OFFDATE = @OFFDATE";

    //        var sqlParams = new { cocode = cocode, OFFDATE = applicationDate };
    //        return ee.ExecuteDataTable(sql, sqlParams).Rows[0]["ISOFF"].ToString();
    //    }
    //}

    //public DateTime GetEstimatedDeadline(string cocode, DateTime applicationDate)
    //{
    //    // 计算十个工作日的截止日期
    //    DateTime estimatedDeadline = applicationDate;
    //    int workdaysRemaining = 10; // 剩余的工作日数量

    //    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.UMDBConnString)) // 使用你的数据库连接方式
    //    {
    //        while (workdaysRemaining > 0)
    //        {
    //            // 将日期向后移动一天
    //            estimatedDeadline = estimatedDeadline.AddDays(1);

    //            // 检查日期是否是休假日
    //            bool isHoliday = IsHoliday(cocode, estimatedDeadline);

    //            // 如果不是休假日，减少剩余的工作日数量
    //            if (!isHoliday)
    //            {
    //                workdaysRemaining--;
    //            }
    //        }
    //    }

    //    return estimatedDeadline;
    //}

    //private bool IsHoliday(string cocode, DateTime date)
    //{
    //    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.UMDBConnString))
    //    {
    //        // 创建 SQL 查询字符串
    //        string sql = "SELECT ISOFF FROM DHR005 WHERE COCODE = @COCODE AND OFFDATE = @OFFDATE";

    //        // 创建参数对象
    //        var parameters = new { COCODE = cocode, OFFDATE = date.ToString("yyyy-MM-dd") };

    //        // 执行 SQL 查询并获取结果
    //        var result = ee.ExecuteScalar(sql, parameters);

    //        // 检查结果是否为休假日
    //        if (result != null && result.ToString() == "Y")
    //        {
    //            return true; // 如果ISOFF为Y，表示是休假日
    //        }
    //    }

    //    return false; // 如果没有找到记录或者ISOFF不为Y，默认为工作日
    //}




    //private bool IsHoliday(string cocode, DateTime date)
    //{

    //    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.UMDBConnString)) // 使用你的数据库连接方式
    //    {
    //        string sql = "SELECT ISOFF FROM DHR005 WHERE COCODE = @cocode AND OFFDATE = @offdate";
    //        var parameters = new { OFFDATE = date.ToString("yyyy-MM-dd"), COCODE = cocode };


    //        //            // 執行 SQL 查詢並獲取結果
    //        var result = ee.ExecuteScalar(sql, parameters);

    //        if (reader.Read())
    //        {
    //            string isOff = reader["ISOFF"].ToString();
    //            return isOff == "Y"; // 如果ISOFF为Y，表示是休假日
    //        }
    //    }



    //    //using (var cmd = ee.CreateCommand(sql))
    //    //{
    //    //    cmd.Parameters.AddWithValue("@cocode", cocode);
    //    //    cmd.Parameters.AddWithValue("@offdate", date);

    //    //    using (var reader = cmd.ExecuteReader())
    //    //    {
    //    //        if (reader.Read())
    //    //        {
    //    //            string isOff = reader["ISOFF"].ToString();
    //    //            return isOff == "Y"; // 如果ISOFF为Y，表示是休假日
    //    //        }
    //    //    }
    //    //}

    //    return false; // 如果没有找到记录，默认为工作日
    //}





    //public DateTime GetEstimatedDeadline(string cocode, DateTime applicationDate)
    //{

    //    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.UMDBConnString))
    //    {

    //    }
    //}

    //public DateTime GetEstimatedDeadline(string cocode, DateTime applicationDate)
    //{
    //    // 建立與資料庫的連線
    //    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.UMDBConnString))
    //    {
    //        // 檢查預估交稿日期是否為工作日
    //        bool isWorkDay = IsWorkDay(applicationDate, cocode);

    //        // 如果預估交稿日期不是工作日，向後調整到下一個工作日
    //        while (!isWorkDay)
    //        {
    //            applicationDate = applicationDate.AddDays(1);
    //            isWorkDay = IsWorkDay(applicationDate, cocode);
    //        }

    //        return applicationDate;
    //    }
    //}

    //private bool IsWorkDay(DateTime date, string cocode)
    //{
    //    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.UMDBConnString))
    //    {
    //        if (date.DayOfWeek == DayOfWeek.Saturday || date.DayOfWeek == DayOfWeek.Sunday)
    //        {
    //            return false; // 星期六和星期天都不是工作日
    //        }

    //        // 執行SQL查詢以確定日期是否為非工作日
    //        //string query = "SELECT ISOFF FROM DHR005 WHERE COCODE = @COCODE AND OFFDATE = @OFFDATE";
    //        //var parameters = new Dictionary<string, object>
    //        //{
    //        //    { "@COCODE", cocode },
    //        //    { "@OFFDATE", date.ToString("yyyyMMdd") }
    //        //};

    //        //// 使用提供的執行引擎執行SQL查詢，並取得結果
    //        //var result = ee.Execute(query, parameters);
    //        //if (result != null && result.ToString() == "N")
    //        //{ 

    //        //}

    //        string query = "SELECT ISOFF FROM DHR005 WHERE COCODE = @COCODE AND OFFDATE = @OFFDATE";
    //        var sqlParams = new { COCODE = cocode, OFFDATE = date.ToString("yyyyMMdd") };
    //        var dt = ee.ExecuteDataTable(query, sqlParams);
    //        if (dt.Rows.Count > 0)
    //        {
    //            result = true;
    //        }

    //        //    if (result != null && result.Rows.Count > 0)
    //        //{
    //        //    string isoOff = result.Rows[0]["ISOFF"].ToString();
    //        //    return isoOff == "N"; // 如果ISOFF為N，則該日期為工作日
    //        //}

    //        // 如果找不到對應的資料，預設為工作日
    //        return true;

    //    }

    //}



    //public DateTime GetEstimatedDeadline(string cocode, DateTime applicationDate)
    //{
    //    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.UMDBConnString))
    //    {
    //        // 將applicationDate調整為只包含日期部分，並添加一天
    //        //DateTime estimatedDeadline = applicationDate.Date.AddDays(1);
    //        DateTime estimatedDeadline = applicationDate;

    //        // 使用迴圈計算預估交稿日期是否為工作日，一直計算到找到第10個工作日為止
    //        int workdaysCount = 0;
    //        while (workdaysCount < 10)
    //        {
    //            // 如果是工作日，檢查資料庫中是否有該日期設定為非工作日
    //            string sql = "SELECT ISOFF FROM DHR005 WHERE COCODE = :cocode AND OFFDATE = :offdate";

    //            var parameters = new { OFFDATE = estimatedDeadline.ToString("yyyy-MM-dd"), COCODE = cocode };


    //            // 執行 SQL 查詢並獲取結果
    //            var result = ee.ExecuteScalar(sql, parameters);

    //            // 如果ISOFF為N，表示該日期是工作日
    //            if (result != null && result.ToString() == "N")
    //            {
    //                workdaysCount++;
    //            }

    //            // 加一天，繼續下一天的檢查
    //            estimatedDeadline = estimatedDeadline.AddDays(1);

    //            // 檢查預估交稿日期是否為星期六或星期日
    //            if (estimatedDeadline.DayOfWeek == DayOfWeek.Saturday || estimatedDeadline.DayOfWeek == DayOfWeek.Sunday)
    //            {
    //                // 如果是星期六或星期日，則加一天
    //                estimatedDeadline = estimatedDeadline.AddDays(1);
    //            }

    //        }
    //        return estimatedDeadline;
    //    }
    //}




}