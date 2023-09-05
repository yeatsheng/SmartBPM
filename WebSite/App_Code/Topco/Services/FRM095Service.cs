using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Services;

/// <summary>
/// FRM095Service 的摘要描述
/// </summary>
public class FRM095Service
{
    private readonly IDbService _dbSrv;
    private readonly ILogService _logSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "095";
    public FRM095Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _logSrv = new LogService();
        _procSrv = new ProcessService();
    }
    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationA(Form095Data formData)
    {
        var bpChainId = "supers-6";
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
        if (formData.APP_EFORM_COMMON.Cocode.Contains("M")&& formData.FRM095.ApplyType=="1")
        {
            bpChainId = "supers-3";
            nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
        }
        
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }

    public string SetDataStationFinish(Form095Data formData)
    {
        var result = "";
        DateTime now= DateTime.Now;
        DateTime WriteDate = Convert.ToDateTime(formData.FRM095.WriteDate);
        DateTime DeferDateS = Convert.ToDateTime(formData.FRM095.DeferDateS);
        DateTime DeferDateE = Convert.ToDateTime(formData.FRM095.DeferDateE);
        string [] WriteDateIntervalTemp=formData.FRM095.WriteDateInterval.Split('~');
        DateTime DateIntervalS = Convert.ToDateTime(WriteDateIntervalTemp[0]);
        DateTime DateIntervalE = Convert.ToDateTime(WriteDateIntervalTemp[1]);
        if (formData.FRM095.ApplyType == "1" && formData.FRM095.ReportClass == "1")//提前週報
        {
          
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
            {
                try
                {
                    ee.BeginTransaction();

                    var data = Convert.ToInt32(ee.ExecuteScalar(string.Format(@"select count(*) from TOPCO_LOG.dbo.JPS_W_SpecialDate where Memo = '{0}'",
                                            formData.APP_EFORM_COMMON.FormInstID)));
                    if (data==0)
                    {
                        ee.Execute(string.Format(@"insert into TOPCO_LOG.dbo.JPS_W_SpecialDate (WriteStartDate, WriteStopDate, Empno, WRweekno, WRsdate, WRedate, Ｍemo, Status) 
                                    values ('{0}','{1}','{2}','{3}','{4}','{5}','{6}','Y')",
                                                   WriteDate,
                                                   DateIntervalE,
                                                   formData.APP_EFORM_COMMON.ApplyEmpNo, formData.FRM095.WriteDateWeek,
                                                   DateIntervalS.ToString("yyyyMMdd"), DateIntervalE.ToString("yyyyMMdd"),
                                                   formData.APP_EFORM_COMMON.FormInstID));
                    }                   
                    ee.Commit();
                    //return "true";
                    return null;
                }
                catch (Exception ex)
                {
                    ee.Rollback();
                    _logSrv.Log(LogLevel.Warning, ex, string.Format("歸檔資料異動處置失敗,{0},{1}", formData.APP_EFORM_COMMON.FormInstID,ex.ToString()));
                    return string.Empty;
                }
            }
            
           
        }
   /*     else
        {
            try
            {
                using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.UMDBConnString))
                {
                    ee.BeginTransaction();
                    if (formData.FRM095.ApplyType == "1" && formData.FRM095.ReportClass == "2")//提前日報
                    {
                        ee.Execute(string.Format(@"insert into dhr594 (serino,cocode,doc_date,empno,datefrom,memo,xuser,xdate,xtime, xtype) 
                                        values ('{0}','{1}','{2}','{3}','{4}','{5}','{6}','{7}','{8}','{9}')",
                                            formData.APP_EFORM_COMMON.FormInstID, formData.APP_EFORM_COMMON.Cocode,
                                             formData.APP_EFORM_COMMON.ApplyDate.ToString("yyyyMMdd"),
                                             formData.APP_EFORM_COMMON.ApplyEmpNo, WriteDate.ToString("yyyyMMdd"),
                                             formData.FRM095.ApplyScript, formData.APP_EFORM_COMMON.ApplyEmpNo,
                                             now.ToString("yyyyMMdd"), now.ToString("HH:mm:ss"), formData.FRM095.ReportClass));
                    }
                    else if(formData.FRM095.ApplyType == "2")//遞延)
                    {
                        ee.Execute(string.Format(@"insert into dhr593 (serino,cocode,doc_date,empno,datefrom,dateto,memo,xuser,xdate,xtime) 
                                        values ('{0}','{1}','{2}','{3}','{4}','{5}','{6}','{7}','{8}','{9}')",
                                           formData.APP_EFORM_COMMON.FormInstID, formData.APP_EFORM_COMMON.Cocode,
                                            formData.APP_EFORM_COMMON.ApplyDate.ToString("yyyyMMdd"),
                                            formData.APP_EFORM_COMMON.ApplyEmpNo, DeferDateS.ToString("yyyyMMdd"),
                                            DeferDateE.ToString("yyyyMMdd"),
                                            formData.FRM095.ApplyScript, formData.APP_EFORM_COMMON.ApplyEmpNo,
                                            now.ToString("yyyyMMdd"), now.ToString("HH:mm:ss")));
                    }
                          
                    ee.Commit();
                }
            }
            catch (Exception ex)
            {
                _logSrv.Log(LogLevel.Warning, ex, string.Format("歸檔資料異動處置失敗,{0}", formData.APP_EFORM_COMMON.FormInstID));
            }
        }*/
   /*     if (formData.FRM095.ApplyType == "1" && formData.FRM095.ReportClass == "2")//提前日報
        {
            var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.UMDBConnString);

            using (ee)
            {
                var sql = string.Format(@"insert into dhr594 (serino,cocode,doc_date,empno,datefrom,memo,xuser,xdate,xtime, xtype) 
                                        values ('{0}','{1}','{2}','{3}','{4}','{5}','{6}','{7}','{8}','{9}')",
                                            formData.APP_EFORM_COMMON.FormInstID, formData.APP_EFORM_COMMON.Cocode,
                                             formData.APP_EFORM_COMMON.ApplyDate.ToString("yyyyMMdd"),
                                             formData.APP_EFORM_COMMON.ApplyEmpNo, WriteDate.ToString("yyyyMMdd"),
                                             formData.FRM095.ApplyScript, formData.APP_EFORM_COMMON.ApplyEmpNo,
                                             now.ToString("yyyyMMdd"), now.ToString("HH:mm:ss"), formData.FRM095.ReportClass);

                ee.ExecuteDataTable(sql);
            }
        }
       
        if (formData.FRM095.ApplyType == "2")//遞延
        {
            var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.UMDBConnString);

            using (ee)
            {
                var sql = string.Format(@"insert into dhr593 (serino,cocode,doc_date,empno,datefrom,dateto,memo,xuser,xdate,xtime) 
                                        values ('{0}','{1}','{2}','{3}','{4}','{5}','{6}','{7}','{8}','{9}')",
                                            formData.APP_EFORM_COMMON.FormInstID, formData.APP_EFORM_COMMON.Cocode,
                                             formData.APP_EFORM_COMMON.ApplyDate.ToString("yyyyMMdd"),
                                             formData.APP_EFORM_COMMON.ApplyEmpNo, DeferDateS.ToString("yyyyMMdd"),
                                             DeferDateE.ToString("yyyyMMdd"),
                                             formData.FRM095.ApplyScript, formData.APP_EFORM_COMMON.ApplyEmpNo,
                                             now.ToString("yyyyMMdd"), now.ToString("HH:mm:ss"));

                ee.ExecuteDataTable(sql);
            }
        }*/
        return result;
    }

}