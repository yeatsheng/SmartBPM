using System;
using System.Collections.Generic;
using System.Data;
using System.Globalization;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Services;

/// <summary>
/// FRM212Service 的摘要描述
/// </summary>
public class FRM212Service
{
    private readonly IDbService _dbSrv;
    private readonly ILogService _logSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "212";
    public FRM212Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _logSrv = new LogService();
        _procSrv = new ProcessService();
    }
    /// <summary>
    /// 取得核決層級的簽核資訊
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="empno"></param>
    /// <param name="deptno"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationC(string cocode,string empno,string deptno)
    {
        var bpChainId = "supers-3";
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, cocode, bpChainId, deptno, empno);
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    public DataTable GetEmp(string cocode)
    {
        var sql = string.Format(@"select a.cocode, a.empno, a.empnamec, b.deptno, b.deptabbv, a.dutyscript, 
        a.ct_sdate, a.ct_edate,
        a.leader, a.empno || ' ' || a.empnamec as co_empno_namec
        from dcd003 a
        left join dcd002 b on a.cocode=b.cocode and a.deptno=b.deptno
        where a.estatus<>'3' and (a.quitdate is null or a.quitdate='')
        and a.cocode=:cocode
        order by a.empno");
        var sqlParams = new { cocode = cocode};
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {

            return ee.ExecuteDataTable(sql, sqlParams);
        }
    }
    public string GetLeader(string cocode,string empno,string deptno)
    {
        var result = new List<string>();
        var employeeleader = _procSrv.GetLeaderFromEmployee(cocode,empno);
        var leader = _procSrv.GetLeader(cocode, deptno);
        result.Add(employeeleader); 
        result.Add(leader);
        var Leaders = string.Join(";", result.ToArray());
        return Leaders;
    }
    public bool FinishHandle(string cocode, string forminstid, string empno, string deptno, string dutyscript, string ct_sdate, string ct_edate, string loginuser, string signtype, string signyears)
    {
        var result = false;
        var dcd003data = GetDCD003Data(cocode, empno).FirstOrDefault();
        var empid = dcd003data.EMPID;
        var add1 = dcd003data.ADD1;
        var nowdate = DateTime.Now.ToString("yyyyMMdd");
        var nowtime116 = DateTime.Now.ToString("HH:mm:ss");
        var nowtime102 = DateTime.Now.ToString("HH-mm-ss");
        var newct_sdate = GetDate(ct_edate).AddDays(1).ToString("yyyyMMdd");
        var newct_edate = string.IsNullOrEmpty(signyears) || signyears.Equals("0") ? "" : GetDate(ct_edate).AddYears(Convert.ToInt32(signyears)).ToString("yyyyMMdd");
        var INSERTDHR116 = string.Format(@"insert into dhr116(cocode,empno,deptno,dutyscript,empid,add1,isnew,t_period,salary,signdate,ct_sdate,ct_edate,xdate,xtime,xuser,type,trial_salary) 
                           values (:cocode,:empno,:deptno,:dutyscript,:empid,:add1,'N','0','0',:signdate,:ct_sdate,:ct_edate,:xdate,:xtime,:xuser,:signtype,'0')");
        var sqlParams116 = new { cocode = cocode, empno = empno, deptno = deptno, dutyscript = dutyscript, empid = empid, add1 = add1, signdate = nowdate, ct_sdate = newct_sdate, ct_edate = newct_edate, xdate = nowdate, xtime = nowtime116, xuser = loginuser, signtype = signtype };
        var UPDATEDCD003 = string.Format(@"update dcd003 set ct_sdate=:ct_sdate,ct_edate=:ct_edate 
                           where cocode=:cocode and empno=:empno");
        var sqlParams003 = new { cocode = cocode, empno = empno, ct_sdate = newct_sdate, ct_edate = newct_edate };
        var data = GetDCD003Data(cocode, empno, "DHR102").FirstOrDefault();
        var INSERTDHR102 = string.Format(@"insert into dhr102(cocode,empno,serno,trancode,valdate,deptno,workcls,dutyclass,dutylevel,dutyno,dutyscript,leader,agent1,agent2,agent3,signcode,fullabs,io,location,memo1,xdate,xtime,xuser,g_deptno,reason,dscripte,i_dutyno,i_dscriptc,i_dscripte,ct_sdate,ct_edate,sop_role,adm_rank,job_type,leader_pay,certificate,leaveefm1,leaveefm2,leaveefm3,leavememo,cptransfer,assignment,assi_sdate,assi_edate,updatedcd003,diary,diarymemo,estatus,chkip)
                           values (:cocode,:empno,:serno,:trancode,:valdate,:deptno,:workcls,:dutyclass,:dutylevel,:dutyno,:dutyscript,:leader,:agent1,:agent2,:agent3,:signcode,:fullabs,:io,:location,:memo1,:xdate,:xtime,:xuser,:g_deptno,:reason,:dscripte,:i_dutyno,:i_dscriptc,:i_dscripte,:ct_sdate,:ct_edate,:sop_role,:adm_rank,:job_type,:leader_pay,:certificate,:leaveefm1,:leaveefm2,:leaveefm3,:leavememo,:cptransfer,:assignment,:assi_sdate,:assi_edate,:updatedcd003,:diary,:diarymemo,:estatus,:chkip)");
        dynamic sqlParams102 = new System.Dynamic.ExpandoObject();
        if (data != null)
            sqlParams102 = new { cocode = data.COCODE, empno = data.EMPNO, serno = GetSerno(data.COCODE,data.EMPNO), trancode = "18", valdate = newct_sdate, deptno = data.DEPTNO, workcls = data.WORKCLS, dutyclass = data.DCLASS, dutylevel = data.DLEVEL, dutyno = data.DUTYNO, dutyscript = data.DUTYSCRIPT, leader = data.LEADER, agent1 = data.AGENT1, agent2 = data.AGENT2, agent3 = data.AGENT3, signcode = data.SIGNCODE, fullabs = data.FULLABS, io = data.IO, location = data.LOCATION, memo1 = "由勞動合同寫回", xdate = nowdate, xtime = nowtime102, xuser = loginuser, g_deptno = data.G_DEPTNO, reason = "", dscripte = data.DSCRIPTE, i_dutyno = data.I_DUTYNO, i_dscriptc = data.I_DSCRIPTC, i_dscripte = data.I_DSCRIPTE, ct_sdate = newct_sdate, ct_edate = newct_edate, sop_role = data.SOP_ROLE, adm_rank = data.ADM_RANK, job_type = data.JOB_TYPE, leader_pay = data.LEADER_PAY, certificate = data.CERTIFICATE, leaveefm1 = data.LEAVEEFM1, leaveefm2 = data.LEAVEEFM2, leaveefm3 = data.LEAVEEFM3, leavememo = data.LEAVEMEMO, cptransfer = data.CPTRANSFER, assignment = data.ASSIGNMENT, assi_sdate = data.ASSI_SDATE, assi_edate = data.ASSI_EDATE, updatedcd003 = DateTime.Now.ToString("yyyy/MM/dd HH:mm:ss"), diary = data.DIARY, diarymemo = data.DIARYMEMO, estatus = data.ESTATUS, chkip = data.CHKIP };
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {
            try
            {
                ee.BeginTransaction();
                ee.Execute(INSERTDHR116, sqlParams116);
                ee.Execute(UPDATEDCD003, sqlParams003);
                ee.Execute(INSERTDHR102, sqlParams102);
                ee.Commit();
                result = true;
            }
            catch (Exception ex)
            {
                ee.Rollback();
                _logSrv.Log(LogLevel.Warning, ex, string.Format("劳动合同续签确认单资料写入失败,{0},{1}", forminstid, ex.ToString()));
                result = false;
            }
        }
        return result;
    }
    public DateTime GetDate(string date)
    {
        var result = DateTime.Now;
        DateTime.TryParseExact(date, "yyyyMMdd", CultureInfo.CurrentCulture, DateTimeStyles.None, out result);
        return result;
    }
    public string GetSerno(string cocode,string empno)
    {
        var sql = string.Format(@"select MAX(SERNO)+1 SERNO from dhr102 where cocode=:cocode and empno=:empno");
        var sqlParams = new { cocode = cocode, empno = empno };
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {
            var result = ee.ExecuteScalar(sql, sqlParams);
            if (result == null)
                result = 0;
            result = result.ToString().PadLeft(2, '0');
            return result.ToString();
        }
    }
    public IEnumerable<DCD003Data> GetDCD003Data(string cocode, string empno, string dhr102 = "")
    {
        var result = new List<DCD003Data>().AsEnumerable();
        var dhr102str = !string.IsNullOrEmpty(dhr102) ? string.Format(@" and estatus<>'3' and quitdate is null") : "";
        var sql = string.Format(@"select * from dcd003 where cocode=:cocode and empno=:empno" + dhr102str);
        var sqlParams = new { cocode = cocode, empno = empno };
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode))
        {
            result = ee.Query<DCD003Data>(sql, sqlParams);
        }
        return result;
    }
}
public class DCD003Data
{
    public string EMPID { get; set; }
    public string ADD1 { get; set; }
    public string COCODE { get; set; }
    public string EMPNO { get; set; }
    public string DEPTNO { get; set; }
    public string WORKCLS { get; set; }
    public string DCLASS { get; set; }
    public string DLEVEL { get; set; }
    public string DUTYNO { get; set; }
    public string DUTYSCRIPT { get; set; }
    public string LEADER { get; set; }
    public string AGENT1 { get; set; }
    public string AGENT2 { get; set; }
    public string AGENT3 { get; set; }
    public string SIGNCODE { get; set; }
    public string FULLABS { get; set; }
    public string IO { get; set; }
    public string LOCATION { get; set; }
    public string G_DEPTNO { get; set; }
    public string DSCRIPTE { get; set; }
    public string I_DUTYNO { get; set; }
    public string I_DSCRIPTC { get; set; }
    public string I_DSCRIPTE { get; set; }
    public string SOP_ROLE { get; set; }
    public string ADM_RANK { get; set; }
    public string JOB_TYPE { get; set; }
    public string LEADER_PAY { get; set; }
    public string CERTIFICATE { get; set; }
    public string LEAVEEFM1 { get; set; }
    public string LEAVEEFM2 { get; set; }
    public string LEAVEEFM3 { get; set; }
    public string LEAVEMEMO { get; set; }
    public string CPTRANSFER { get; set; }
    public string ASSIGNMENT { get; set; }
    public string ASSI_SDATE { get; set; }
    public string ASSI_EDATE { get; set; }
    public string DIARY { get; set; }
    public string DIARYMEMO { get; set; }
    public string ESTATUS { get; set; }
    public string CHKIP { get; set; }
}