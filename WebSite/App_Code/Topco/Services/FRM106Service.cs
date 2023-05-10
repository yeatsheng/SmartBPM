using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;

/// <summary>
/// FRM012Service 的摘要描述
/// </summary>
public class FRM106Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "106";

    public FRM106Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }

    //綁定法務承辦人員資料
    public DataTable GetLegal()
    {
        var sql = @"
            select d002.deptabbv,d002.deptno,d003.empnamec,d003.empno　
              from dcd003$master d003　
              inner join dcd002$master d002 on d002.status ='1'　
              and d002.cocode = d003.cocode and d002.deptno = d003.deptno 　where d003.cocode in ('A','E','H','K','M','J07','L','J10') 
       and estatus in ('1','2') 
       and quitdate is null　
       and d003.adm_rank > 3 
       order by d003.cocode,d003.deptno,d003.empno

        ";
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        //using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            return ee.ExecuteDataTable(sql);
        }
    }

//綁定值負責業務
    public DataTable GetSalesmanEmpNo(string empno)
    {
        var sql = string.Format(@"
                        select d002.deptabbv,d002.deptno,d003.empnamec,d003.empno  
from dcd003$master d003　
            inner join dcd002$master d002 on d002.status ='1'　
            and d002.cocode = d003.cocode and d002.deptno = d003.deptno　
          where d003.cocode in ('A','E','H','K','M','J07','L','J10') 
				 and estatus = '1'　
                 and dclass in ('05','06','07','08') 
				 and quitdate is null 
				 and empno <> '{0}'
               order by d003.cocode,d003.deptno,d003.empno
", empno);


        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            return ee.ExecuteDataTable(sql);
        }
    }


    /// <summary>
    /// 取得所有會簽人員資料
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="LoginUser"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns>
    public string GetAllUsersInStationH(Form012Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN);

        if (string.IsNullOrEmpty(nextUser)) return string.Empty;

        return nextUser;
    }

    /// <summary>
    /// 取得姓名(工號)資料
    /// </summary>
    /// <param name="cocode">公司別</param>
    /// <param name="empno">工號</param>
    /// <returns></returns>
    public DataTable BindEmployee(string cocode, string empno = "")
    {
        var str = !string.IsNullOrEmpty(empno) ? " AND E.EMPNO=:EMPNO " : " ";
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = string.Format(@"SELECT E.COCODE,E.EMPNO,E.EMPNAMEC,E.EMPNAMEC||'('||E.EMPNO||')' EMPLOYEE, E.DEPTNO, D.DEPTABBV, E.LEADER, E.DUTYSCRIPT, E.DCLASS, 
                                    E.JOB_TYPE FROM DCD003$MASTER E, DCD002$MASTER D 
                                    WHERE E.COCODE=D.COCODE AND E.DEPTNO=D.DEPTNO 
                                    AND E.DEPTNO NOT LIKE '*%' AND E.QUITDATE IS NULL AND E.ESTATUS <> '3' AND 
                                    E.EMPNO NOT IN ('00002','00003') 
                                    AND E.EMPNO NOT LIKE '?%' AND E.EMPNO NOT LIKE '*%' AND E.EMPNO NOT LIKE '#%' 
                                    AND E.EMPNO NOT LIKE '!%' AND E.EMPNO NOT LIKE '*%' 
                                    AND E.COCODE=:COCODE" + str + "ORDER BY E.DEPTNO, E.EMPNO");
            var sqlParams = new { COCODE = cocode, EMPNO = empno };
            return ee.ExecuteDataTable(sql, sqlParams);
        }
    }

    /// <summary>
    /// 取得所有會簽人員資料
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="LoginUser"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns>
    public string GetAllUsersInStationD(Form106Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN);

        if (string.IsNullOrEmpty(nextUser)) return string.Empty;

        return nextUser;
    }
    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    //public string GetAllUsersInStationB(Form106Data formData)
    //{
    //    if (formData.FRM106.ApplicationType != "1") return string.Empty;
    //    var bpChainId = "supers-6";//(部門主管)
    //    var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);

    //    return nextUsers;

    //}

}