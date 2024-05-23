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
using System.Threading;
using BPM.Client;
using System.Threading.Tasks;
/// <summary>
///FRM033Service 的摘要描述
/// </summary>
public class FRM033Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    private const string FORM_ID = "033";
    private const string FORM_Name = "FRM033";
    public FRM033Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
        _logSrv = new LogService();
    }
    /// <summary>
    /// 取得崇越(A)人力資源處(00230)的部門主管
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetHrDivisionLeader(Form033Data formData)
    {

        var nextUser = _procSrv.GetLeader("A", "00230");
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }
    #region UI Data

    /// <summary>
    /// 取得提案編號序號的SQL語法
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public string GetProposalNo(Form033Data formData)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            try
            {
                string ApplyDate = formData.APP_EFORM_COMMON.ApplyDate.ToString();
                string ProposalNo = "";
                DataTable dtResult = new DataTable();
                var sqlParams = new
                {
                };
                var sql = string.Format(@"
                    SELECT TOP 1 RIGHT(a.ProposalNo, 3) as No 
                    FROM FRM033 a
                    INNER JOIN APP_EFORM_COMMON b on b.TaskID = a.TaskID
                    WHERE CONVERT(nvarchar(8), b.ApplyDate, 112) = CONVERT(nvarchar(8), GETDATE(), 112) 
                    ORDER BY b.SDateTime DESC
                                    ");
                dtResult = ee.ExecuteDataTable(sql, sqlParams);

                ApplyDate = DateTime.Parse(ApplyDate).ToString("yyyyMMdd");
                if (dtResult.Rows.Count > 0)
                {
                    int No = 0;
                    foreach (DataRow row in dtResult.Rows)
                    {
                        string temp = row["No"].ToString();
                        if (!string.IsNullOrEmpty(temp)) No = int.Parse(temp);
                    }
                    No = No + 1;
                    ProposalNo = string.Format("{0}{1}", ApplyDate, No.ToString().PadLeft(3, '0'));
                }
                else
                {
                    int No = 1;
                    ProposalNo = string.Format("{0}{1}", ApplyDate, No.ToString().PadLeft(3, '0'));
                }

                return ProposalNo;
            }
            catch (Exception ex)
            {
                _logSrv.Log(LogLevel.Warning, string.Format("{0}{1}{2}", FORM_Name, "：", ex.ToString()));
                return "";
            }

        }

    }
    /// <summary>
    /// Handler 作法
    /// </summary>
    /// <param name="TaskID"></param>
    /// <param name="ApplyDate"></param>
    /// <returns></returns>
    public bool GetProposalNoTest(string TaskID, string ApplyDate)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            ee.BeginTransaction();
            try
            {
                string ProposalNo = "";
                DataTable dtResult = new DataTable();
                var sqlParams = new
                {
                };
                var sql = string.Format(@"
                    SELECT TOP 1 RIGHT(a.ProposalNo, 3) as No 
                    FROM FRM033 a
                    INNER JOIN APP_EFORM_COMMON b on b.TaskID = a.TaskID
                    WHERE CONVERT(nvarchar(8), b.ApplyDate, 112) = CONVERT(nvarchar(8), GETDATE(), 112) 
                    ORDER BY b.SDateTime DESC
                                    ");
                dtResult = ee.ExecuteDataTable(sql, sqlParams);

                ApplyDate = DateTime.Parse(ApplyDate).ToString("yyyyMMdd");
                if (dtResult.Rows.Count > 0)
                {
                    int No = 0;
                    foreach (DataRow row in dtResult.Rows)
                    {
                        string temp = row["No"].ToString();
                        if (!string.IsNullOrEmpty(temp)) No = int.Parse(temp);
                    }
                    No = No + 1;
                    ProposalNo = string.Format("{0}{1}", ApplyDate, No.ToString().PadLeft(3, '0'));
                }
                else
                {
                    int No = 1;
                    ProposalNo = string.Format("{0}{1}", ApplyDate, No.ToString().PadLeft(3, '0'));
                }

                var UpdateSqlParams = new
                {
                    TaskID = TaskID,
                    ProposalNo = ProposalNo
                };
                var UpdateSql = string.Format(@"
                        UPDATE FRM033 a
                        SET ProposalNo=@ProposalNo
                        WHERE TaskID=@TaskID
                                    ");
                ee.Execute(UpdateSql, UpdateSqlParams);
                ee.Commit();
                return true;
            }
            catch (Exception ex)
            {
                ee.Rollback();
                _logSrv.Log(LogLevel.Warning, string.Format("{0}{1}{2}", FORM_Name, "：", ex.ToString()));
                return false;
            }


        }

    }

    #endregion

}