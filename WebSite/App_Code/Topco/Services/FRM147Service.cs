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
        var bpChainId = "supers-6";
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


    public DataTable GetR3TYPE(string RequiredTypeVal)//改成取得A、B..
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                                select RequiredTypeId, RequiredName from FRM147_R3 where Status = 'Y' and RequiredType = '{0}' order by RequiredSeq
        ", RequiredTypeVal);

            return ee.ExecuteDataTable(sql);

        }
        
    }
    public string GetDraft_R3(string RequiredTypeIdval)
    {
        var sql = string.Format(@"
                    select RequiredName from FRM147_R3 where  RequiredTypeId='{0}'
", RequiredTypeIdval);

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var result = ee.ExecuteScalar(sql);
            return result != null ? result.ToString() : "";
        }
    }
    public DataTable GetR1TYPE(string aaval)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                                select CategoryId,Category from FRM147_R1 where Status = 'Y' and FormNeedId = '{0}' order by CategorySeq
        ", aaval);

            return ee.ExecuteDataTable(sql);

        }

    }
    public DataTable GetDraftR1(string aaval)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                                select Category from FRM147_R1 where Status = 'Y' and CategoryId = '{0}'
        ", aaval);

            return ee.ExecuteDataTable(sql);

        }

    }
    public DataTable Get147r1(string r1val)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = "select CategoryId,Category from FRM147_R1 where Status = 'Y' and FormNeedId = @FormNeedId order by CategorySeq";
            var sqlParams = new
            {
                FormNeedId = r1val,

            };
            return ee.ExecuteDataTable(sql, sqlParams);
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
                        select CategoryId,Category from FRM147_R1 where Status = 'Y' order by CategorySeq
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

    public string GetEstimatedDeadline(string cocode, DateTime applicationDate)
    {
        DateTime estimatedDeadline = applicationDate;
        int workdaysRemaining = 10;

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {
            while (workdaysRemaining > 0)
            {
                estimatedDeadline = estimatedDeadline.AddDays(1);
                var isHoliday = IsHoliday(cocode, estimatedDeadline);

                // 如果不是休假日，减少剩余的工作日数量
                if (isHoliday != "N")
                {
                    workdaysRemaining--;
                }
            }
        }
        return estimatedDeadline.ToString("yyyy/MM/dd");

    }

    private string IsHoliday(string cocode, DateTime date)
    {
        var workday = "";
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {
            string sql = "SELECT ISOFF FROM DHR005 WHERE COCODE=:cocode AND OFFDATE=:OFFDATE";
            var parameters = new { COCODE = cocode, OFFDATE = date.ToString("yyyyMMdd") };
            var result = ee.ExecuteScalar(sql, parameters);


            if (result == null)//如果SQL找不到就看是否為平日
            {
                if (date.DayOfWeek >= DayOfWeek.Monday && date.DayOfWeek <= DayOfWeek.Friday)
                {
                    //return false; // 周一到周五认为是工作日
                    workday = "Y";
                    return workday;
                }
                workday = "N";
                return workday;
            }

            if (result != null && result.ToString() == "Y")
            {
                workday = "N";
                return workday;
            }
            else
            {
                workday = "Y";
            }
        }
        return workday;
    }

    //改
    public string GetDraft_R1(string val)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            //var val2 = "A";
            var dfCosignUsers = "";
            //var sql = "SELECT Category FROM [TOPCO_BPM].[dbo].[FRM106] WHERE FormInstID = @FormInstIDValue";
            var sql = "SELECT Category FROM FRM147_R1 WHERE CategoryId = @val";
            var sqlParams = new { val };
            var result = ee.ExecuteScalar(sql, sqlParams);

            if (result != null)
            {
                return result.ToString();
            }
            else
            {
                return null; // 或者你可以返回其他預設值或處理方式
            }
        }
    }

}