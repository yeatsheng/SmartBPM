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
/// FRM205Service 的摘要描述
/// </summary>
public class FRM205Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "205";
    public FRM205Service(IDbService dbSrv)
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
    public string GetAllUsersInStationA(Form205Data formData)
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
    public string GetAllUsersInStationB(Form205Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }
    public DataTable GetPreworksByCocode(string cocode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = "select distinct Job, JobName, JobSort, Undertaker, UndertakerName from FRM205_R1 where Cocode = @cocode and Status = 'Y' order by JobSort";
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
            var sql = "select distinct Job, JobName, JobSort, Undertaker, UndertakerName, Item, ItemName, ItemSort, DefaultChecked from FRM205_R1 where Cocode = @cocode and Job = @job and Status = 'Y' order by ItemSort";
            var sqlParas = new
            {
                cocode = cocode,
                job = job
            };

            return ee.ExecuteDataTable(sql, sqlParas);
        }
    }
    public List<string> GetFRM205_R3(string cocode, string deptno, string empno)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = "select * from FRM205_R3 where cocode = @cocode and DeptNo = @deptno and EmpNo is null union select * from FRM205_R3 where cocode = @cocode and DeptNo is null and EmpNo = @empno";
            var sqlParams = new
            {
                cocode = cocode,
                deptno = deptno,
                empno = empno
            };
            var listStr = new List<string>();
            DataTable dt = ee.ExecuteDataTable(sql, sqlParams);
            if (dt.Rows.Count > 0)
            {
                foreach (DataRow dr in dt.Rows)
                {
                    listStr.Add(dr["NewCocode"].ToString());
                }
            }
            return listStr;
        }
    }
    public DataTable GetCorporation(List<string> cocodes)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString))
        {
            var sql = "";
            if (cocodes.IndexOf("*") > -1)
            {
                sql = "select cocode, coabbv from dcd001$master where eip_active = 'Y' order by cocode";
            }
            else
            {
                sql = string.Format("select cocode, coabbv from dcd001$master where eip_active = 'Y' and cocode in ('{0}') order by cocode", string.Join("', '", cocodes));
            }
            return ee.ExecuteDataTable(sql, null);
        }
    }
    public DataTable GetComputers(string cocode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = "select distinct Category, Value, Text, Sort from FRM205_R4 where cocode in (@cocode, '*') order by Sort";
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
            var sql = @"select distinct EmpNo, EmpName from FRM205_R2 where Cocode in (@cocode)";
            var sqlParams = new
            {
                cocode = cocode
            };
            IEnumerable<CosignUser> cosignUsers = ee.Query<CosignUser>(sql, sqlParams);
            //若特定公司沒有就去抓基本設定
            if (cosignUsers.Count() == 0)
            {
                sql = @"select distinct EmpNo, EmpName from FRM205_R2 where Cocode in ('*')";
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
    public bool CheckUserHasPermission(string cocode, string deptno, string empno)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = @"select * from FRM205_R3 where cocode = @cocode and deptno = @deptno union select * from FRM205_R3 where cocode = @cocode and empno = @empno";
            var sqlParams = new
            {
                cocode = cocode,
                deptno = deptno, 
                empno = empno
            };
            return ee.ExecuteDataTable(sql, sqlParams).Rows.Count > 0;
        }
    }
    public bool UpdateTableAfterReject(string taskId)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var result = 0;
            var sql = @"update FRM205 set EIP_IsAdded = 'N' where TaskID = @TaskID";
            var sqlParams = new
            {
                TaskId = taskId
            };
            result += ee.Execute(sql, sqlParams);

            sql = @"update FRM205_D1 set Result = '2', XUser = @XUser, XDatetime = GETDATE() where TaskID = @TaskID and Job = 'EIPType'";
            var sqlParams_d = new
            {
                TaskId = taskId,
                XUser = YZAuthHelper.LoginUserAccount
            };
            result += ee.Execute(sql, sqlParams_d);

            return result > 0;
        }
    }
}