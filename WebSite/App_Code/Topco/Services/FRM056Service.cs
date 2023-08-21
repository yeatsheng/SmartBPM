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
        var nextUsers = "";
        var ccodeValue = formData.APP_EFORM_COMMON.Cocode;

        var ApplyDeptNOVal = formData.APP_EFORM_COMMON.ApplyDeptNO;
        //string dclass_str = formData.APP_EFORM_COMMON.Dclass;
        //int dclass_int = int.Parse(dclass_str);
        string dclass_str = formData.APP_EFORM_COMMON.Dclass;
        int dclass_int;
        if (string.IsNullOrEmpty(dclass_str))
        {
            dclass_int = 0;
        }
        else
        {
            dclass_int = int.Parse(dclass_str);
        }
        var bpChainId = "";
        var HRAssist1 = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "HR_Assist1"); //人事承辦
        var isHR = GetHRDEPT(formData.APP_EFORM_COMMON.ApplyEmpNo);
        var deptno = isHR ? GetDeptNo(formData.APP_EFORM_COMMON.Cocode, HRAssist1) : formData.APP_EFORM_COMMON.ApplyDeptNO;
        var empno = isHR ? HRAssist1 : formData.APP_EFORM_COMMON.ApplyEmpNo;


        if (formData.APP_EFORM_COMMON.Cocode == "H")
        {
            bpChainId = "supers-3";
        }
        else
        {
            bpChainId = "supers-1";
        }

        //var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
        //var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, deptno, empno);
        if (deptno == "00231" || deptno == "00232")
        {
            //nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, "supers-1", formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
            nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, "supers-1", deptno, empno);
            if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
            return nextUsers;
        }

        nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, deptno, empno);
        if (ccodeValue != "X" && ccodeValue != "T" && ccodeValue != "Z" && ccodeValue != "G")
        {
            if (dclass_int < 6)
            {
                var directLeader = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, "supers-6", formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
                var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman");

                //直屬主管非集董但簽核歷程有集董，則移除集董
                if (!directLeader.Contains(groupChairman) && nextUsers.Contains(groupChairman))
                {
                    nextUsers = string.Join(";", nextUsers.Split(';').Where(x => x != groupChairman));
                }

            }
        }
        return nextUsers;
    }




    /// <summary>
    /// 取得人事階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationB(Form056Data formData)
    {
        var ApplyDeptNOVal = formData.APP_EFORM_COMMON.ApplyDeptNO;

        if (ApplyDeptNOVal == "00231") {
            var bpChainId = "";
            bpChainId = "supers-1";
            var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
            if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
            return nextUsers;

        }
        return string.Empty;

    }
    public DataTable GetApplyProve()
    {
        //var sql = string.Format(@"
        //                select d002.deptabbv,d002.deptno,d003.empnamec,d003.empno,d003.ext_no,d003.birthday,d003.birthplace,d003.EMPID,d003.dutyscript,d003.hiredate,d003.quitdate
        //                from dcd003$master d003　
        //                  inner join dcd002$master d002 on d002.status ='1' and d002.cocode = d003.cocode and d002.deptno = d003.deptno　
        //                      where d003.cocode in ('A','M','H','K','J07','J09','J11','L','J10','P','J16','X','J19')  and estatus = '1' and quitdate is null 
        //               order by d003.cocode,d003.deptno,d003.empno
        //", empno);

        var sql = string.Format(@"
                        select d002.deptabbv,d002.deptno,d003.empnamec,d003.empno,d003.ext_no,d003.birthday,d003.birthplace,d003.EMPID,d003.dutyscript,d003.hiredate,d003.quitdate
                        from dcd003$master d003
inner join dcd002$master d002 on d002.status ='1' and d002.cocode = d003.cocode and d002.deptno = d003.deptno
                              where estatus = '1' and quitdate is null 
                       order by d003.cocode,d003.deptno,d003.empno
        ");
        //where d003.cocode in ('A','E','H','K','M','J07','L','J10')  and estatus = '1' and quitdate is null 
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            return ee.ExecuteDataTable(sql);
        }
    }

    public string GetEndServiceDate(string empno)//撈離職日
    {
        var sql = string.Format(@"
                        select d002.deptabbv,d002.deptno,d003.empnamec,d003.empno,d003.ext_no,d003.birthday,d003.birthplace,d003.EMPID,d003.dutyscript,d003.hiredate,d003.quitdate
                        from dcd003$master d003　
                          inner join dcd002$master d002 on d002.status ='1' and d002.cocode = d003.cocode and d002.deptno = d003.deptno　
                              where estatus = '1' and quitdate <> ''
                       order by d003.cocode,d003.deptno,d003.empno
        ", empno);


        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var result = ee.ExecuteScalar(sql);
            return result.ToString();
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
                    select d003.empid from dcd003$master d003 where d003.empno='{0}'
    ", empno);
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            try
            {
                var result = ee.ExecuteScalar(sql);
                if (result != null)
                {
                    return result.ToString();
                }
                else
                {
                    return string.Empty;
                }
            }
            catch (Exception ex)
            {
                Console.WriteLine("Error executing query: " + ex.Message);
                return string.Empty; // 或者回傳自訂值，視情況而定。
            }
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
            //var sql = @"select d002.deptabbv,d002.deptno,d003.empnamec,d003.empno,d003.ext_no,d003.birthday,d003.birthplace,d003.EMPID,d003.dutyscript,d003.hiredate,d003.quitdate
            //            from dcd003$master d003　
            //              inner join dcd002$master d002 on d002.status ='1' and d002.cocode = d003.cocode and d002.deptno = d003.deptno　
            //                  where d003.cocode in ('A','E','H','K','M','J07','L','J10')  and estatus = '1' and quitdate IS NULL
            //           order by d003.cocode,d003.deptno,d003.empno";

            var sql = @"select d002.deptabbv,d002.deptno,d003.empnamec,d003.empno,d003.ext_no,d003.birthday,d003.birthplace,d003.EMPID,d003.dutyscript,d003.hiredate,d003.quitdate
                        from dcd003$master d003　
                          inner join dcd002$master d002 on d002.status ='1' and d002.cocode = d003.cocode and d002.deptno = d003.deptno　
                              where estatus = '1' and quitdate IS NULL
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
    public string GetDeptNo(string cocode, string empno)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = string.Format(@"select deptno from dcd003$master where cocode=:cocode and empno=:empno");
            var sqlParams = new { cocode = cocode, empno = empno };
            var result = ee.ExecuteScalar(sql, sqlParams);
            return result != null ? result.ToString() : string.Empty;
        }
    }
}