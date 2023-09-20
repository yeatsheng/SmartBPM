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
    public string GetAllUsersInStationB(Form038Data formData)
    {
        var bpChainId = "supers-1";
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    /// <summary>
    /// 取得MBO預設項目
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="year"></param>
    /// <param name="helf"></param>
    /// <param name="role_no"></param>
    /// <returns></returns>
    public IEnumerable<MBOItem> GetDefaultMBOItems(string cocode, string year, string helf, string role_no)
    {
        using (var ee = GetExecutionEngineByCococde(cocode))
        {
            var sql = "select b.OBJ_DES, b.FACE, a.KPI_NO, b.KPI_DES, a.S_WEIGHT, a.STANDA_A, a.STANDA_B, a.STANDA_C, '1' as OBJ_TYPE, 'Y' as CAL_TYPE from dmb004 a inner join dbg601 b on a.kpi_no = b.kpi_no and a.year = :year and a.helf = :helf and a.cocode = :cocode and b.cocode = :cocode and a.role_no = :role_no";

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
    /// <summary>
    /// 取得已送出過的MBO項目
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="year"></param>
    /// <param name="helf"></param>
    /// <param name="role_no"></param>
    /// <returns></returns>
    public IEnumerable<MBOItem> GetSentMBOItemsFromDbg(string cocode, string obj_no)
    {
        using (var ee = GetExecutionEngineByCococde(cocode))
        {
            var sql = "select obj_des, face, kpi_no, kpi_des, s_weight, standa_a, standa_b, standa_c, obj_type, cal_type, plan_memo from dbg612 where obj_no = :obj_no";

            var sqlParas = new
            {
                obj_no = obj_no
            };

            return ee.Query<MBOItem>(sql, sqlParas);
        }
    }
    /// <summary>
    /// 取得KPI項目(下拉選單)
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public IEnumerable<KPI_Option> GetKPIOptions(string cocode)
    {
        using (var ee = GetExecutionEngineByCococde(cocode))
        {
            var sql = "select cocode, kpi_no, kpi_des from dbg601 where face = 'A' and cocode = :cocode";
            var sqlParams = new
            {
                cocode = cocode
            };

            return ee.Query<KPI_Option>(sql, sqlParams);
        }
    }
    public DataTable GetSentMBOItems(string taskId, string face)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = "select row_number() over (order by Doc_seq asc) as Doc_seq, Face, Obj_des, KPI_no, KPI_des, obj_type, cal_type, s_weight, standa_a, standa_b, standa_c, plan_memo from FRM038_D1 where TaskID = @taskId and Face = @face";
            var sqlParams = new
            {
                taskId = taskId,
                face = face
            };
            return ee.ExecuteDataTable(sql, sqlParams);
        }
    }
}