<%@ WebHandler Language="C#" Class="eForm210" %>

using System;
using System.Web;
using Topco.DAL.Services.DB;
using System.Collections.Generic;
using Newtonsoft.Json;
using Topco.DAL.Services.Encrypt;
using System.Linq;
using System.Text;
using Topco.DAL;
using Topco.Utility.Services;

public class eForm210 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly IEncryptService _encryptSrv;
    private readonly IConfigService _configSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private readonly ILogService _logSrv;
    private readonly FRM210Service _frmSrv;

    public eForm210()
    {
        _dbSrv = new DbService();
        _encryptSrv = new EncryptService();
        _configSrv = new ConfigService();
        _bpmClientSrv = new BPMClientService();
        _logSrv = new LogService();
        _frmSrv = new FRM210Service(_dbSrv);
    }

    public void DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form210Data>();
        var ym = Convert.ToDateTime(formData.FRM210.Year + "/" + formData.FRM210.Month + "/01");

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMDBConnString))
        {
            ee.BeginTransaction();
            try
            {
                //DeleteForecast(ee, formData.FRM210.CoCode, formData.FRM210.DeptNo, new List<string> { ym.ToString("yyyyMM") });
                InsertForecast(ee, formData);

                ee.Commit();
            }
            catch (Exception ex)
            {
                _logSrv.Log(LogLevel.Information, ex, string.Format("當月業績預估表單儲存失敗：{0}", ex));
                ee.Rollback();
            }
        }
    }
    /// <summary>
    /// 刪除戰情室預估資料表中當月份資料
    /// </summary>
    /// <param name="ee"></param>
    /// <param name="cocode"></param>
    /// <param name="deptno"></param>
    /// <param name="ym"></param>
    private void DeleteForecast(IExecutionEngine ee, string cocode, string deptno, List<string> ym)
    {
        var sql = @"delete from TOPCO_WARROOM.dbo.MEA_FORECAST_EFORM207 where cocode = @cocode and deptno = @deptno and [year]+[month] in ('" + string.Join("','", ym) + "')";
        var sqlParams = new
        {
            cocode = cocode,
            deptno = deptno
        };
        ee.Execute(sql, sqlParams);
    }
    /// <summary>
    /// 寫入當月預估資料到戰情室的預估資料表
    /// </summary>
    /// <param name="ee"></param>
    /// <param name="formData"></param>
    private void InsertForecast(IExecutionEngine ee, Form210Data formData)
    {
        var idx = 1;
        foreach (var detail in formData.FRM210_D1)
        {
            var header = formData.FRM210;
            FCT_ORG fctOrg = GetOrgSetting(ee, header.CoCode, header.DeptNo);
            var sql = @"MERGE INTO TOPCO_WARROOM.dbo.MEA_FORECAST_EFORM207 t
USING (select @CoCode as CoCode, @GroupNo as GroupNo, @DivNo as DivNo, @DeptNo as DeptNo, @ProductNo as ProductNo, @Year as Year, @Month as Month) s 
ON t.CoCode = s.CoCode and t.GroupNo = s.GroupNo and t.DivNo = s.DivNo and t.DeptNo = s.Deptno and t.ProductNo = s.ProductNo and t.Year = s.Year and t.Month = s.Month 
WHEN MATCHED THEN UPDATE SET t.FormInstID = @FormInstID, t.RevEsti = @RevEsti, t.GrossEsti = @GrossEsti, t.XUser = @XUser, t.XUserName = @XUserName, t.XDatetime = GETDATE() 
WHEN NOT MATCHED THEN INSERT (CoCode, CoName, FormInstID, DocSeq, GroupNo, GroupName, DivNo, DivName, DeptNo, DeptName, LeaderNo, LeaderName, ProductNo, ProductName, Year, Month, RevEsti, GrossEsti, XUser, XUserName, XDatetime)
VALUES (@CoCode, @CoName, @FormInstID, @DocSeq, @GroupNo, @GroupName, @DivNo, @DivName, @DeptNo, @DeptName, @LeaderNo, @LeaderName, @ProductNo, @ProductName, @Year, @Month, @RevEsti, @GrossEsti, @XUser, @XUserName, GETDATE());";
            var sqlParams = new
            {
                CoCode = header.CoCode,
                CoName = fctOrg.CoName,
                FormInstID = formData.APP_EFORM_COMMON.FormInstID,
                DocSeq = idx,
                GroupNo = fctOrg.GroupNo,
                GroupName = fctOrg.GroupName,
                DivNo = fctOrg.DivNo,
                DivName = fctOrg.DivName,
                DeptNo = header.DeptNo,
                DeptName = fctOrg.DeptAbbv,
                LeaderNo = header.LeaderNo,
                LeaderName = header.LeaderName,
                ProductNo = detail.ProductNo,
                ProductName = detail.ProductName,
                Year = detail.Year_D,
                Month = detail.Month_D,
                RevEsti = detail.RevEsti,
                GrossEsti = detail.GrossEsti,
                XUser = header.LeaderNo,
                XUserName = header.LeaderName
            };
            _logSrv.Log(LogLevel.Information, string.Format("SQL = {0}, Params = {1}", sql, sqlParams));
            ee.Execute(sql, sqlParams);
            idx++;
        }
    }
    /// <summary>
    /// 取得戰情室的組織資訊(公司-事業本部-事業部-部門)
    /// </summary>
    /// <param name="ee"></param>
    /// <param name="cocode"></param>
    /// <param name="deptno"></param>
    /// <returns></returns>
    private FCT_ORG GetOrgSetting(IExecutionEngine ee, string cocode, string deptno)
    {
        var sql = @"select * from TOPCO_WARROOM.dbo.FCT_ORG where cocode = @cocode and deptno = @deptno";
        var sqlParams = new
        {
            cocode = cocode,
            deptno = deptno
        };
        return ee.Query<FCT_ORG>(sql, sqlParams).First();
    }
}
