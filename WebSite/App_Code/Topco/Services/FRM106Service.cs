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
        {
            return ee.ExecuteDataTable(sql);
        }
    }

//綁定值負責業務
    public DataTable GetSalesmanEmpNo(string empno)
    {
        var sql = string.Format(@"
                        select d002.deptabbv,d002.deptno,d003.empnamec,d003.empno,d003.ext_no 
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
    //綁定立案人(撈取申請人所有下屬)
    public DataTable GetFiler(string empno, string cocode)
    {
        //eq.Query = "select distinct empno || empnamec as name,empno from dcd003$master where leader='" + userid + "' and cocode='" + this.eFormRuntime.CoCode + "' and (quitdate is null or to_char(sysdate - interval '90' day,'yyyymmdd') <= quitdate) order by empno";
        var sql = string.Format(@"
                                select d003.empnamec,d003.empno,d003.cocode
                                from dcd003$master d003
                                where leader='{0}' and cocode='{1}'
                                and (quitdate is null or to_char(sysdate - interval '90' day,'yyyymmdd') <= quitdate)

order by d003.empno
        ", empno, cocode);

        //union select d003.empnamec, d003.empno from dcd003$master d003 where d003.empno = '{0}' and cocode = '{1}'

        //var sql = string.Format(@"
        //                        select d002.deptabbv,d002.deptno,d003.empnamec,d003.empno  
        //from dcd003$master d003　
        //            inner join dcd002$master d002 on d002.status ='1'　
        //            and d002.cocode = d003.cocode and d002.deptno = d003.deptno　
        //          where d003.cocode in ('A','E','H','K','M','J07','L','J10') 
        //				 and estatus = '1'　
        //                 and dclass in ('05','06','07','08') 
        //				 and quitdate is null 
        //				 and empno <> '{0}'
        //               order by d003.cocode,d003.deptno,d003.empno
        //", empno);


        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sqlParams = new
            {
                empno = empno
            };

            return ee.ExecuteDataTable(sql, sqlParams); ;
            //return ee.ExecuteDataTable(sql);
        }
    }

    /// <summary>
    /// 取得所有會簽人員資料
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="LoginUser"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns>
    public string GetAllUsersInStationA(Form106Data formData)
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
    public string GetAllUsersInStationL(Form106Data formData)
    {
        //if (formData.FRM106.ApplicationType != "1") return string.Empty;
        var bpChainId = "supers-6";//(部門主管)
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);

        return nextUsers;

    }


    /// <summary>
    /// 取得合約案號
    /// </summary>
    /// <returns>合約案號資料</returns>
    public DataTable GetFrom(string empno, string cocode)
    {

        //using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        //{
        //    var sql = string.Format(@"SELECT Code,Title FROM [TOPCO_CONTRACT].[dbo].[CONTRACT_CONTRACT] WHERE XUser=@EmpNo");
        //    var sqlParams = new { EmpNo = empno };
        //    return ee.ExecuteDataTable(sql, sqlParams);
        //}GetEmpData

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))//撈清單
        {
            //var sql = string.Format(@"SELECT* FROM [TOPCO_CONTRACT].[dbo].[CONTRACT_CONTRACT] WHERE XUser=@EmpNo");

            var sql = string.Format(@"SELECT c.Code, c.Title AS Title, f.ContractName, f.SalesmanEmpNo, f.SalesmanEmpName, f.SalesmanExtNo, f.DestinationUserA
FROM [TOPCO_CONTRACT].[dbo].[CONTRACT_CONTRACT] c
INNER JOIN [TOPCO_BPM].[dbo].[FRM106] f ON (c.Code COLLATE Chinese_Taiwan_Stroke_CI_AS) = f.ContractCode
WHERE XUser=@EmpNo
  AND c.CoCode =@cocode 
  AND f.CoCode =@cocode
  AND c.SignetStatus <> '0' 
  AND c.SignetStatus <> '4'
  
GROUP BY c.Code, c.Title, f.ContractName, f.SalesmanEmpNo, f.SalesmanEmpName, f.SalesmanExtNo, f.DestinationUserA


");


            //已經OK 語法有誤
            //var sql = string.Format(@"SELECT Code,Title FROM [TOPCO_CONTRACT].[dbo].[CONTRACT_CONTRACT] 
            // WHERE CoCode=@cocode AND(Code COLLATE Chinese_Taiwan_Stroke_CI_AS) IN
            //(SELECT ContractCode FROM TOPCO_BPM.dbo.FRM106
            //    WHERE CoCode=@cocode AND XUser=@EmpNo)
            //    AND SignetStatus<> '0' and SignetStatus <> '4' 
            //    ORDER BY CurrentVersion DESC
            //");


            //ai合併
            //SELECT c.Code, c.Title AS MaxApplyDate, f.ContractName, f.SalesmanEmpNo, f.SalesmanEmpName, f.SalesmanExtNo, f.DestinationUserA
            //FROM[TOPCO_CONTRACT].[dbo].[CONTRACT_CONTRACT] c
            //INNER JOIN[TOPCO_BPM].[dbo].[FRM106] f ON(c.Code COLLATE Chinese_Taiwan_Stroke_CI_AS) = f.ContractCode
            //WHERE c.CoCode = @CoCode
            //  AND f.CoCode = @CoCode
            //  AND f.SUser = @SUser
            //  AND c.SignetStatus <> '0'
            //  AND c.SignetStatus <> '4'
            //  AND f.ContractCode = @ContractCode
            //  AND f.CoCode = @CoCode
            //GROUP BY c.Code, c.Title, f.ContractName, f.SalesmanEmpNo, f.SalesmanEmpName, f.SalesmanExtNo, f.DestinationUserA
            //ORDER BY c.CurrentVersion DESC


            var sqlParams = new { EmpNo = empno, CoCode  = cocode};
            return ee.ExecuteDataTable(sql, sqlParams);
        }
        
    }

    //撈取對應合約資料
    //public DataTable GetContractCodeData() {

    //    var sql = @"
    //        SELECT MAX(@ApplyDate), ContractName, SalesmanEmpNo, SalesmanEmpName, SalesmanExtNo, ContractCode, DestinationUserA
    //        FROM FRM106 
    //        WHERE ContractCode = @ContractCode AND CoCode = @CoCode
    //        GROUP BY ContractCode, ContractName, SalesmanEmpName, DestinationUserA
    //    ";

        



    //    return GetFinalData(ee, sql, cocode);
    //}

    //計算合約使用次數
    public DataTable GetCnt()
    {
        var sql = @"
            select COUNT(*) AS CNT FROM FRM106
            where CoCode=@CoCode AND ContractCode=@ContractCode

        ";
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMDBConnString))
        {
            return ee.ExecuteDataTable(sql);
        }
    }

    /// <summary>
    /// 取得分機號碼
    /// </summary>
    /// <param name="empno">工號</param>
    /// <returns></returns>
    public string GetExtNo(string cocode,string empno)//049
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            //var sql = string.Format(@"Select empnamec from dcd003$master where cocode=:cocode and empno=:empno");
            var sql = string.Format(@"select d003.empnamec,d003.empno,d003.ext_no from dcd003$master d003 where empno=:empno");
            
            var sqlParams = new { cocode = cocode, empno = empno };
            return ee.ExecuteDataTable(sql, sqlParams).Rows[0]["empnamec"].ToString();
        }
    }

    //205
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
    //205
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

    //由登入人員取得幕僚單位=>改成撈取的案號
    public IEnumerable<CoSignDialogSelectModel> GetCoSign(string cocode)
    {
        var sql = string.Format(@"select A.deptno||' '||B.deptabbv||' '||A.empno||' '||A.empnamec DisplayText, A.empno, A.empnamec as EmpName from dcd003$master A,dcd002$master B where B.cocode='A' and B.status='1' and B.cocode=A.cocode and B.leader=A.empno and A.quitdate is null and B.deptno in ('00230','00210','00192','00220','00180')");
        if (cocode.Equals("T"))
            sql = string.Format(@"select A.deptno||' '||B.deptabbv||' '||A.empno||' '||A.empnamec DisplayText, A.empno, A.empnamec as EmpName from dcd003$master A,dcd002$master B where B.cocode='T' and B.status='1' and B.cocode=A.cocode and B.leader=A.empno and A.quitdate is null and B.deptno in ('S3000','S2000','S3020','S2010')");
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            return ee.Query<CoSignDialogSelectModel>(sql);
        }
    }

    

}