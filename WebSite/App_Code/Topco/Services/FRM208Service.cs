using iTextSharp.text;
using Newtonsoft.Json;
using NLog.LayoutRenderers;
using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using Topco.DAL;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;
using System.Collections.Generic;
/// <summary>
/// FRM208Service 的摘要描述
/// </summary>
public class FRM208Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    private const string FORM_ID = "208";
    private const string FORM_Name = "FRM208";
    public FRM208Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
        _logSrv = new LogService();
    }
    /// <summary>
    /// 取得相關會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationF(Form208Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN, formData.APP_EFORM_COMMON.IsCosignByAdd);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }

    /// <summary>
    /// 取得A-單位主管資料
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationA(Form208Data formData)
    {

        var bpChainId = "supers-6";//supers-6 簽到部經理等級
        List<string> Users = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo).Split(';').ToList();

        var nextUsers = string.Join(";", Users.ToArray());

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;

    }

    /// <summary>
    /// 取得B-品保主管資料
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationB(Form208Data formData)
    {
        //1.取得安永生技(J07)品質保證部(01640)的部門主管，以共用方法ProcessService的GetLeader(string 公司別, string 部門代碼)取得
        List<string> Users = _procSrv.GetLeader("J07", "01640").Split(';').ToList();

        var nextUsers = string.Join(";", Users.ToArray());

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }

    /// <summary>
    /// 取得分案權責階層主管資料
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationH(Form208Data formData)
    {
        //1.依據主表的表單公司別({ CoCode })及權責單位主管工號({ UnitDirector })，取得該主管所屬部門代碼
        //2.依照第一點的表單公司別、權責單位主管所屬部門代碼及權責單位主管工號，簽核至總經理層級
        //3.依據上述規則，取得分案權責階層主管節點的所有簽核人員將值存入主表的{ DestinationUserH }
        BPMService bpmService = new BPMService();
        string DeptNo = bpmService.GetDeptno(formData.APP_EFORM_COMMON.Cocode, formData.FRM208.UnitDirector);
        var bpChainId = "supers-3";//supers-3 簽到總經理等級
        List<string> Users = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, DeptNo, formData.FRM208.UnitDirector).Split(';').ToList();

        var nextUsers = string.Join(";", Users.ToArray());

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;

    }

    /// <summary>
    /// 取得J-單位主管資料
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationJ(Form208Data formData)
    {

        var bpChainId = "supers-6";//supers-6 簽到部經理等級
        List<string> Users = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo).Split(';').ToList();

        var nextUsers = string.Join(";", Users.ToArray());

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;

    }


    #region UI Data

    /// <summary>
    ///取得J07品質保證暨管理部(01640)的所有同仁SQL語法
    /// </summary>
    /// <param name="supervisor"></param>
    /// <returns></returns>
    public DataTable GetQAData(string supervisor)
    {
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sqlParams = new { supervisor = supervisor };
            var sql = string.Format(@"
                                    select distinct g.cocode, g.empno, e.empnamec
                                    from groupfoodchn g
                                    left join dcd003$master e on g.cocode=e.cocode and g.empno=e.empno
                                    where e.quitdate is null and e.estatus <> '3' and g.supervisor=:supervisor
                                    order by g.cocode, g.empno

                                    ");
            dtResult = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dtResult;
    }

    /// <summary>
    ///取得全集團同仁(不包含集董及工號Z開頭)SQL語法
    /// </summary>
    /// <param name="supervisor"></param>
    /// <returns></returns>
    public DataTable GetGlobalUsersData( string CoCode)
    {
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sqlParams = new {CoCode=CoCode };
            var sql = string.Format(@"
                                select distinct e.empno, e.empnamec, e.empnamee
                                from jps.dcd003$master e
                                inner join jps.dcd001$master c on e.cocode=c.cocode
                                where c.cocode not in ('C')and c.eip_active='Y'and c.cocode =:CoCode
                                and e.quitdate is null and e.empno <> '00002'and e.empno not like'Z%'
                                and instr(e.empno,'$') = 0 and instr(e.empno,'!') = 0 and instr(e.empno,'*') = 0
                                and instr(e.empno,'#') = 0 and instr(e.empno,'?') = 0 and instr(e.empno,'@') = 0
                                order by e.empno
                                    ");
            dtResult = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dtResult;
    }

    #endregion

}