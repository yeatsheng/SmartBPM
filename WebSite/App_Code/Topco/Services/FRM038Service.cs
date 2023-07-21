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
/// FRM038Service 的摘要描述
/// </summary>
public class FRM038Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "038";
    public FRM038Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }
    public IExecutionEngine GetExecutionEngineByCococde(string cocode)
    {
        //因T跟Z以外的考核資料都放在A公司TPDB
        if (cocode != "T" && cocode != "Z")
        {
            cocode = "A";
        }
        return _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode);
    }
    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationA(Form038Data formData)
    {
        var bpChainId = "supers-6";
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    public IEnumerable<MBOItem> GetDefaultMBOItems(string cocode, string year, string helf, string role_no)
    {
        using (var ee = GetExecutionEngineByCococde(cocode))
        {
            var sql = "select b.OBJ_DES, b.FACE, a.KPI_NO, b.KPI_DES, a.S_WEIGHT, a.STANDA_A, a.STANDA_B, a.STANDA_C from dmb004 a inner join dbg601 b on a.kpi_no = b.kpi_no and a.year = :year and a.helf = :helf and a.cocode = :cocode and a.role_no = :role_no";

            var sqlParas = new
            {
                cocode = cocode,
                year = year,
                helf = helf,
                role_no = role_no
            };

            return ee.Query<MBOItem>(sql, sqlParas);
        }
    }
    public IEnumerable<KPI_Option> GetKPIOptions(string cocode)
    {
        using (var ee = GetExecutionEngineByCococde(cocode))
        {
            var sql = "select cocode, kpi_no, kpi_des from dbg601 where face = 'A'";

            return ee.Query<KPI_Option>(sql);
        }
    }
}