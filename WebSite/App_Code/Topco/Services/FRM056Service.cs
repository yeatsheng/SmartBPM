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
/// FRM056Service 的摘要描述
/// </summary>
public class FRM056Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "056";
    public FRM056Service(IDbService dbSrv)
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
    public string GetAllUsersInStationA(Form056Data formData)
    {
        //var ccodeValue = formData.APP_EFORM_COMMON.Cocode;
        //var bpChainId = "";
        ////var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董

        //if (formData.APP_EFORM_COMMON.Cocode == "H")
        //{
        //    bpChainId = "supers-3";
        //}
        //else if (formData.APP_EFORM_COMMON.Cocode != "X" || formData.APP_EFORM_COMMON.Cocode != "T" || formData.APP_EFORM_COMMON.Cocode != "Z" || formData.APP_EFORM_COMMON.Cocode != "G")
        //{


        //    //申請人職等<6 ，且 下一位簽核者為集董：跳過集董
        //}
        //else {
        //    bpChainId = "supers-1";
        //}

        //var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
        //if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        //return nextUsers;

        var ccodeValue = formData.APP_EFORM_COMMON.Cocode;
        var bpChainId = "";

        if (formData.APP_EFORM_COMMON.Cocode == "H")
        {
            bpChainId = "supers-1";
        }
        else if (formData.APP_EFORM_COMMON.Cocode != "X" || formData.APP_EFORM_COMMON.Cocode != "T" || formData.APP_EFORM_COMMON.Cocode != "Z" || formData.APP_EFORM_COMMON.Cocode != "G")
        {
            bpChainId = "supers-3";
            //申請人職等<6 ，且 下一位簽核者為集董：跳過集董
        }
        else
        {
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
    public string GetAllUsersInStationB(Form056Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }
    public DataTable GetApplyProve(string empno)
    {
        var sql = string.Format(@"
                        select d002.deptabbv,d002.deptno,d003.empnamec,d003.empno,d003.ext_no,d003.birthday,d003.birthplace,d003.EMPID,d003.dutyscript,d003.hiredate,d003.quitdate
                        from dcd003$master d003　
                          inner join dcd002$master d002 on d002.status ='1' and d002.cocode = d003.cocode and d002.deptno = d003.deptno　
                              where d003.cocode in ('A','E','H','K','M','J07','L','J10')  and estatus = '1' and quitdate is null 
                       order by d003.cocode,d003.deptno,d003.empno
        ", empno);

        //where d003.cocode in ('A','E','H','K','M','J07','L','J10')  and estatus = '1' and quitdate is null 
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            return ee.ExecuteDataTable(sql);
        }
    }
    //public DataTable GetEndServiceDate1(string empno)//撈離職日
    //{
    //    var sql = string.Format(@"
    //                    select d002.deptabbv,d002.deptno,d003.empnamec,d003.empno,d003.ext_no,d003.birthday,d003.birthplace,d003.EMPID,d003.dutyscript,d003.hiredate,d003.quitdate
    //                    from dcd003$master d003　
    //                      inner join dcd002$master d002 on d002.status ='1' and d002.cocode = d003.cocode and d002.deptno = d003.deptno　
    //                          where d003.cocode in ('A','E','H','K','M','J07','L','J10')  and estatus = '1' and quitdate <> ''
    //                   order by d003.cocode,d003.deptno,d003.empno
    //    ", empno);


    //    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
    //    {
    //        return ee.ExecuteDataTable(sql);
    //    }

    //}
    public string GetEndServiceDate(string empno)//撈離職日
    {
        var sql = string.Format(@"
                        select d002.deptabbv,d002.deptno,d003.empnamec,d003.empno,d003.ext_no,d003.birthday,d003.birthplace,d003.EMPID,d003.dutyscript,d003.hiredate,d003.quitdate
                        from dcd003$master d003　
                          inner join dcd002$master d002 on d002.status ='1' and d002.cocode = d003.cocode and d002.deptno = d003.deptno　
                              where d003.cocode in ('A','E','H','K','M','J07','L','J10')  and estatus = '1' and quitdate <> ''
                       order by d003.cocode,d003.deptno,d003.empno
        ", empno);


        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var result = ee.ExecuteScalar(sql);
            return result.ToString();
        }

    }
    public DataTable GetHRDEPT11(string empno)
    {
        var sql = string.Format(@"
                        SELECT empno, empnamec 
                        from dcd003$master d003　
                          WHERE cocode IN ('A') 
                              AND deptno LIKE '0023_'
                       AND empno = '{0}' 
        ", empno);


        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {


            //return !(DT == null || DT.Rows.Count.Equals(0));

            return ee.ExecuteDataTable(sql);
        }
    }
    public bool GetHRDEPT(string empno)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = string.Format(@"
                        SELECT empno, empnamec 
                        from dcd003$master d003　
                          WHERE cocode IN ('A') 
                              AND deptno LIKE '0023_'
                       AND empno = '{0}' 
        ", empno);

            //var sqlParams = new
            //{
            //    cocode = cocode,
            //    deptno = deptno,
            //    empno = empno
            //};
            return ee.ExecuteDataTable(sql).Rows.Count > 0;
        }
    }
    //起始籍貫
    public string GetBirthPlace(string empno)
    {
        var sql = string.Format(@"
                        select d003.birthplace from dcd003$master d003 where d003.empno='{0}'
        ", empno);

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var result = ee.ExecuteScalar(sql);
            return result.ToString();
        }

    }
    public string GetEMPID(string empno)
    {
        var sql = string.Format(@"
                        select d003.EMPID from dcd003$master d003 where d003.empno='{0}'
        ", empno);

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var result = ee.ExecuteScalar(sql);
            return result.ToString();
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
    public DataTable GetStartServiceEmpnoList(string cocode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = @"select d002.deptabbv,d002.deptno,d003.empnamec,d003.empno,d003.ext_no,d003.birthday,d003.birthplace,d003.EMPID,d003.dutyscript,d003.hiredate,d003.quitdate
                        from dcd003$master d003　
                          inner join dcd002$master d002 on d002.status ='1' and d002.cocode = d003.cocode and d002.deptno = d003.deptno　
                              where d003.cocode in ('A','E','H','K','M','J07','L','J10')  and estatus = '1' and quitdate IS NULL
                       order by d003.cocode,d003.deptno,d003.empno";

            var sqlParams = new
            {
                cocode = cocode
            };

            return ee.ExecuteDataTable(sql, sqlParams); ;
        }
    }
    public DataTable GetEmpnoList(string cocode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {

            var sql = @"select d002.deptabbv,d002.deptno,d003.empnamec,d003.empno,d003.ext_no,d003.birthday,d003.birthplace,d003.EMPID,d003.dutyscript,d003.hiredate,d003.quitdate
                        from dcd003$master d003　
                          inner join dcd002$master d002 on d002.status ='1' and d002.cocode = d003.cocode and d002.deptno = d003.deptno　
                              where d003.cocode in ('A','E','H','K','M','J07','L','J10')  and estatus = '1' and quitdate IS NOT NULL
                       order by d003.cocode,d003.deptno,d003.empno";

            var sqlParams = new
            {
                cocode = cocode
            };

            return ee.ExecuteDataTable(sql, sqlParams); ;
        }
    }


}