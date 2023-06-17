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
/// FRM065Service 的摘要描述
/// </summary>
public class FRM065Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "065";
    public FRM065Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }
    /// <summary>
    /// 取得發件人階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationB(Form065Data formData)
    {
        var bpChainId = "supers-6";
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    /// <summary>
    /// 取得受理人階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationC(Form065Data formData)
    {
        var bpChainId = "supers-6";
        if (formData.FRM065.AcceptCocode == "H")
        {
            //總經理層級
            bpChainId = "supers-3";
        }
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.FRM065.AcceptCocode, bpChainId, formData.FRM065.AcceptDeptNo, formData.FRM065.AcceptEmpNo);
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    public DataTable GetAcceptorEmployees(string cocode)
    {
        List<FRM065_R1> cocodes = GetAcceptListSetting(cocode).ToList();
        if (cocodes.Where(w => w.Cocode == cocode).Count() == 0)
        {
            cocodes.Add(new FRM065_R1 { Cocode = cocode, CocodeCanSelected = cocode });
        }
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = @"select a.deptno || ' ' || b.deptabbv || ' ' || a.empno || ' ' || a.empnamec  as combine_text,
                        a.cocode || '_' ||  a.deptno || '_' ||  b.deptabbv || '_' ||  a.empno || '_' ||  a.empnamec as combine_value, 
                        c.cocode, c.coabbv, 
                        a.deptno, b.deptabbv,
                        a.empno, a.empnamec  
                        from dcd003$master a, dcd002$master b, dcd001$master c
                        where a.cocode = b.cocode and a.cocode = c.cocode
                        and a.deptno = b.deptno
                        and b.sbu = '1'
                        and a.quitdate is null
                        and a.estatus <> '3'
                        and a.cocode in ('" + string.Join("','", cocodes.Select(s => s.CocodeCanSelected)) + "')";
            sql += @"order by cocode, deptno, empno ";

            return ee.ExecuteDataTable(sql);
        }
    }
    public IEnumerable<FRM065_R1> GetAcceptListSetting(string cocode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = @"select * from FRM065_R1 where cocode = @cocode ";
            var sqlParams = new
            {
                cocode = cocode
            };
            return ee.Query<FRM065_R1>(sql, sqlParams);
        }
    }
}