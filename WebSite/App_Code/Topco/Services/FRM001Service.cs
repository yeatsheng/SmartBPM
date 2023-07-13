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
/// FRM001Service 的摘要描述
/// </summary>
public class FRM001Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly SharedService _sharedSrv;
    private const string FORM_ID = "001";
    public FRM001Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
        _sharedSrv = new SharedService();
    }
    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationA(Form001Data formData)
    {
        var ccodeValue = formData.APP_EFORM_COMMON.Cocode;
        var bpChainId = "";

        if (formData.APP_EFORM_COMMON.Cocode == "T" || formData.APP_EFORM_COMMON.Cocode == "Z")
        {
            if (formData.FRM001.AreaId.Equals("1"))
            {
                bpChainId = "supers-3";
            }
            if (formData.FRM001.AreaId.Equals("2"))
            {
                bpChainId = "supers-1";
            }
        }
        else if (formData.APP_EFORM_COMMON.Cocode == "M")
        {
                bpChainId = "supers-3";
        }
        else {
                 bpChainId = "supers-1";

        }



        //var bpChainId = "supers-6";
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    /// <summary>
    /// 取得相關會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationB(Form001Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }

    public DataTable GetAttachForm028001(string empno, string cocode)
    {
        return _sharedSrv.GetFormHistoryList(cocode, empno, new List<string> { "028" });
    }



    public DataTable GetPreworksByCocode(string cocode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = "select distinct Job, JobName, JobSort, Undertaker, UndertakerName from FRM001_R1 where Cocode = @cocode and Status = 'Y' order by JobSort";
            var sqlParas = new
            {
                cocode = cocode
            };

            return ee.ExecuteDataTable(sql, sqlParas);
        }
    }
    public DataTable GetPreworkItemByJob(string cocode, string job)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = "select distinct Job, JobName, JobSort, Undertaker, UndertakerName, Item, ItemName, ItemSort, DefaultChecked from FRM001_R1 where Cocode = @cocode and Job = @job and Status = 'Y' order by ItemSort";
            var sqlParas = new
            {
                cocode = cocode,
                job = job
            };

            return ee.ExecuteDataTable(sql, sqlParas);
        }
    }

    public DataTable GetComputers(string cocode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = "select distinct Category, Value, Text, Sort from FRM001_R4 where cocode in (@cocode, '*') order by Sort";
            var sqlParams = new
            {
                cocode = cocode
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
    public string GetDefaultCosignUsers(string cocode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var dfCosignUsers = "";
            var sql = @"select distinct EmpNo, EmpName from FRM001_R2 where Cocode in (@cocode)";
            var sqlParams = new
            {
                cocode = cocode
            };
            IEnumerable<CosignUser> cosignUsers = ee.Query<CosignUser>(sql, sqlParams);
            //若特定公司沒有就去抓基本設定
            if (cosignUsers.Count() == 0)
            {
                sql = @"select distinct EmpNo, EmpName from FRM001_R2 where Cocode in ('*')";
                cosignUsers = ee.Query<CosignUser>(sql);
            }

            List<string> lstUsers = new List<string>();
            foreach (var cosignUser in cosignUsers)
            {
                lstUsers.Add(cosignUser.EmpNo);
            }
            dfCosignUsers = string.Join(",", lstUsers);
            return dfCosignUsers;
        }
    }


    public DataTable GetFiler(string cocode, string FORMINSTID)
    {
        var sql = string.Format(@"
                                SELECT SbookingDate,EbookingDate,Area FROM[TOPCO_EFORM].[dbo].[FRM028] WHERE CoCode = '{0}' AND FormInstID = '{1}'
        ", cocode, FORMINSTID);
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
        {
            var sqlParams = new {cocode = cocode, FormInstID = FORMINSTID};
            return ee.ExecuteDataTable(sql, sqlParams); ;
            //return ee.ExecuteDataTable(sql);
        }
    }
    //sql為空執行sql2
    public string GetALLDate(string cocode, string FORMINSTID)
    {
        var sql = string.Format(@"SELECT SbookingDate FROM [TOPCO_EFORM].[dbo].[FRM028] WHERE CoCode = '{0}' AND FormInstID = '{1}'",
                                 cocode, FORMINSTID);

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
        {
            var sqlParams = new { cocode = cocode, FormInstID = FORMINSTID };
            var result = ee.ExecuteScalar(sql, sqlParams);

            if (result == null) // 判断结果是否为空 || result == DBNull.Value
            {
                var sql2 = string.Format(@"SELECT SbookingDate FROM [TOPCO_BPM].[dbo].[FRM028] WHERE CoCode = '{0}' AND FormInstID = '{1}'",
                                 cocode, FORMINSTID);
                var result2 = ee.ExecuteScalar(sql2, sqlParams);
                return result2.ToString();
            }

            return result.ToString();
        }
    }


    public string GetSDate(string cocode, string FORMINSTID)
    {
        var sql = string.Format(@" SELECT SbookingDate FROM[TOPCO_EFORM].[dbo].[FRM028] WHERE CoCode = '{0}' AND FormInstID = '{1}'
        ", cocode, FORMINSTID);
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
        {
            var sqlParams = new { cocode = cocode, FormInstID = FORMINSTID };
            var result = ee.ExecuteScalar(sql, sqlParams);
            return result.ToString();
        }

    }
    public string GetEDate(string cocode, string FORMINSTID)
    {
        var sql = string.Format(@" SELECT EbookingDate FROM[TOPCO_EFORM].[dbo].[FRM028] WHERE CoCode = '{0}' AND FormInstID = '{1}'
        ", cocode, FORMINSTID);
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
        {
            var sqlParams = new { cocode = cocode, FormInstID = FORMINSTID };
            var result = ee.ExecuteScalar(sql, sqlParams);
            return result.ToString();
        }

    }
    public string GetEArea(string cocode, string FORMINSTID)
    {
        var sql = string.Format(@" SELECT Area FROM[TOPCO_EFORM].[dbo].[FRM028] WHERE CoCode = '{0}' AND FormInstID = '{1}'
        ", cocode, FORMINSTID);

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
        {
            var sqlParams = new { cocode = cocode, FormInstID = FORMINSTID };
            var result = ee.ExecuteScalar(sql, sqlParams);
            return result.ToString();
        }
    }


    
}