using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;

/// <summary>
/// FRM112Service 的摘要描述
/// </summary>
public class FRM112Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "112";

    public FRM112Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }


    /// <summary>
    /// 取得寄信人員資料
    /// </summary>
    /// <returns>寄信人員資料</returns>
    public DataTable GetFrom()
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {

            //var sql = string.Format(@"SELECT A.DEPTNO||''||B.DEPTABBV||''||A.EMPNO||''||A.EMPNAMEC EMPDATA,A.EMPNAMEC||''||A.EMPNO||''||B.COCODE EMPVALUES
            //                        FROM DCD003$MASTER A, DCD002$MASTER B 
            //                        WHERE A.COCODE=B.COCODE AND A.DEPTNO=B.DEPTNO 
            //                        AND A.COCODE IN ('A','M','H','K','J07','J09','J11','L','J10','P','J16','X','J19')
            //                        AND A.QUITDATE IS NULL AND A.ESTATUS IN ('1','2') 
            //                        ORDER BY A.COCODE, A.DEPTNO, A.EMPNO
            //                         ");

            var sql = string.Format(@"SELECT A.DEPTNO,B.DEPTABBV,A.EMPNO,A.EMPNAMEC EMPDATA,A.EMPNAMEC,A.EMPNO,B.COCODE EMPVALUES
                                    FROM DCD003$MASTER A, DCD002$MASTER B 
                                    WHERE A.COCODE=B.COCODE AND A.DEPTNO=B.DEPTNO 
                                    AND A.COCODE IN ('A','M','H','K','J07','J09','J11','L','J10','P','J16','X','J19')
                                    AND A.QUITDATE IS NULL AND A.ESTATUS IN ('1','2') 
                                    ORDER BY A.COCODE, A.DEPTNO, A.EMPNO
                                     ");

            return ee.ExecuteDataTable(sql);
        }

    }



    /// 取得寄件人
    //    public DataTable GetFrom()
    //    {
    //        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
    //        {
    //            var sql = @"
    //                        select d002.deptabbv,d002.deptno,d003.empnamec,d003.empno  
    //from dcd003$master d003　
    //            inner join dcd002$master d002 on d002.status ='1'　
    //            and d002.cocode = d003.cocode and d002.deptno = d003.deptno　
    //          where d003.cocode in ('A','E','H','K','M','J07','L','J10') 
    //				 and estatus = '1'　
    //                 and dclass in ('05','06','07','08') 
    //				 and quitdate is null 
    //				 and empno = '{0}'
    //               order by d003.cocode,d003.deptno,d003.empno

    //";

    //            return ee.ExecuteDataTable(sql);
    //        }
    //    }


    //    //綁定寄信人員資料
    //    public DataTable GetFrom()
    //    {
    //        var sql = @"select A.deptno||' '||B.deptabbv||' '||A.empno||' '||A.empnamec empdata,A.empnamec||'|'|| A.empno||'|'||B.cocode empvalues from dcd003$master A,dcd002$master B where A.cocode=B.cocode and A.deptno=B.deptno and A.cocode in ('A','M','H','K','J07','J09','J11','L','J10','P','J16','X','J19') and A.quitdate is null and A.estatus in ('1','2') order by A.cocode,A.deptno,A.empno 
    //";
    //        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
    //        //using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
    //        {
    //            return ee.ExecuteDataTable(sql);
    //        }
    //    }

    //綁定收信人資料


    /// <summary>
    /// 取得收信人員資料
    /// </summary>
    /// <returns>收信人員資料</returns>
    public DataTable GetTo()
    {
        var sql = string.Format(@"
                        select A.deptno,B.deptabbv,A.empno,A.empnamec empdata,A.empnamec,A.empno,B.cocode empvalues
from dcd003$master A,dcd002$master B
            where A.cocode=B.cocode 
and A.deptno=B.deptno 
and A.cocode in ('A','M','H','K','J07','J09','J11','L','J10','P','J16','X','J19') 
              and A.quitdate is null and A.estatus in ('1','2')
            order by A.cocode,A.deptno,A.empno
");


        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            return ee.ExecuteDataTable(sql);
        }
    }

    //綁定寄信人所在地、收信人所在地(sql相同)
    public DataTable GetLocation() //由選取的寄信人撈取所在地?
    {
        //        var sql = string.Format(@"
        //                        select DISTINCT LOC_DESC,LOCATION from dhr008$master
        //");

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"
                        select LOC_DESC, LOCATION from FRM112_R1 where enable = 'Y' order by sort
");

            return ee.ExecuteDataTable(sql);

        }

        
        //using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        //{
        //    return ee.ExecuteDataTable(sql);
        //}
    }

    /// <summary>
    /// 取得所有會簽人員資料
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="LoginUser"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns>
    public string GetAllUsersInStationH(Form112Data formData)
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
    /// 取得單位部門資料
    /// </summary>
    /// <param name="cocode">公司別</param>
    /// <returns></returns>
    public DataTable GetDeptnoDataTable(string cocode = "", string deptno = "")
    {
        var str = string.Empty;
        str += !string.IsNullOrEmpty(cocode) ? " AND D.COCODE=:COCODE " : " ";
        str += !string.IsNullOrEmpty(deptno) ? " AND D.DEPTNO=:DEPTNO " : " ";
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = string.Format(@"SELECT DISTINCT D.COCODE, D.DEPTNO, D.DEPTABBV, REPLACE(D.LEADER,'?','0') LEADER,E.EMPNAMEC FROM DCD002$MASTER D, DCD003$MASTER E WHERE
                                    D.COCODE=E.COCODE AND D.LEADER=E.EMPNO AND D.STATUS='1'" + str + "ORDER BY D.DEPTNO");
            var sqlParams = new { COCODE = cocode, DEPTNO = deptno };
            return ee.ExecuteDataTable(sql, sqlParams);
        }
    }

}