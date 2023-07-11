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
    private const string FORM_ID = "001";
    public FRM001Service(IDbService dbSrv)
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
        //        var sql = string.Format(@"
        //SELECT 
        //    h.CoCode,
        //    h.eFormInstID AS 'FormInstID',
        //    CONVERT(varchar(20), h.SDateTime, 120) + ' ' + h.eFormInstFolio AS 'Folio',
        //    h.SDateTime,
        //    h.ItemClient + '?FormStatus=FILED&FormInstSN=' + h.eFormInstID + '&cocode=' + h.CoCode AS 'ItemClient',
        //    f.Area,
        //    f.SbookingDate,
        //    f.EbookingDate
        //FROM 
        //    TOPCO_EFORM.dbo.APP_EFORM_HISTORY h
        //JOIN 
        //    [TOPCO_EFORM].[dbo].[FRM028] f ON h.eFormInstID = f.FormInstID
        //WHERE 
        //    h.eFormAction = 'START'
        //    AND h.eFormStatus = 'FILED'
        //    AND h.CoCode = '{0}'
        //    AND h.SUser = '{1}'
        //    AND h.eFormInstID LIKE '028%.%.%'
        //        ", cocode, empno);

        var sql = string.Format(@"
            with BPM_BASE as (
	            SELECT e.TaskID,e.Cocode, e.FormInstID,CONVERT(varchar(20), SDateTime, 120) + ' ' + e.ApplyEmpName+':: '+ + e.Folio as Folio,SDateTime
	            FROM [TOPCO_BPM].[dbo].[APP_EFORM_COMMON] e
	            inner join BPMInstTasks t on t.TaskID = e.TaskID
	            WHERE e.Cocode = @Cocode and e.SUser = @SUser and t.State=N'Approved' AND FormInstID LIKE '%028%'
            ),
            BPM_STEP as (
	            select s.TaskID,max(s.StepID) as StepID
	            from BPM_BASE
	            inner join BPMInstProcSteps s on BPM_BASE.TaskID = s.TaskID
	            group by s.TaskID
            ),
            BPM as (
	            select BPM_BASE.Cocode as 'CoCode',BPM_BASE.FormInstID,BPM_BASE.Folio,BPM_BASE.SDateTime,'/BPM/yzsoft/forms/Read.aspx?tid=' + Convert(varchar,BPM_BASE.TaskID)  as 'ItemClient'
	            from BPM_BASE
	            inner join BPM_STEP on BPM_BASE.TaskID = BPM_STEP.TaskID
            ),
            K2 as (
                SELECT CoCode, eFormInstID as 'FormInstID', CONVERT(varchar(20), SDateTime, 120) + ' ' + eFormInstFolio  AS 'Folio',SDateTime,ItemClient + '?FormStatus=FILED&FormInstSN=' + eFormInstID + '&cocode=' + CoCode as 'ItemClient'
                FROM TOPCO_EFORM.dbo.APP_EFORM_HISTORY
                WHERE eFormAction = 'START' AND eFormStatus = 'FILED' AND CoCode = @Cocode AND SUser = @SUser
            AND eFormInstID LIKE '028%.%.%'
            )


            select * from BPM
            union
            select * from K2
        ", cocode, empno);


        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMDBConnString))
        {
            var sqlParams = new
            {
                SUser = empno,
                Cocode = cocode
            };

            return ee.ExecuteDataTable(sql, sqlParams); ;
            //return ee.ExecuteDataTable(sql);
        }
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

}