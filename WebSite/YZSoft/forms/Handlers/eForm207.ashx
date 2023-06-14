<%@ WebHandler Language="C#" Class="eForm207" %>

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

public class eForm207 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly IEncryptService _encryptSrv;
    private readonly IConfigService _configSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private readonly ILogService _logSrv;
    private readonly FRM207Service _frmSrv;

    public eForm207()
    {
        _dbSrv = new DbService();
        _encryptSrv = new EncryptService();
        _configSrv = new ConfigService();
        _bpmClientSrv = new BPMClientService();
        _logSrv = new LogService();
        _frmSrv = new FRM207Service(_dbSrv);
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form207Data>();
        var ym = Convert.ToDateTime(formData.FRM207.Year + "/" + formData.FRM207.Month + "/01");
        var result = new FRM207DestinationUser();
        var bpStation = GetBPstation();
        switch (bpStation)
        {
            case "A":
                result.DestinationUserB = _frmSrv.GetAllUsersInStationA(formData);
                break;
            case "B":
                using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMDBConnString))
                {
                    ee.BeginTransaction();
                    try
                    {
                        InsertForecast(ee, formData);
                        ee.Commit();
                    }
                    catch (Exception ex)
                    {
                        _logSrv.Log(LogLevel.Information, ex, string.Format("業績預估表單儲存失敗：{0}", ex));
                        ee.Rollback();
                    }
                }
                break;
            default:
                break;
        }

        return result;
    }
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
    private void InsertForecast(IExecutionEngine ee, Form207Data formData)
    {
        var idx = 1;
        foreach (var detail in formData.FRM207_D1)
        {
            var header = formData.FRM207;
            FCT_ORG fctOrg = GetOrgSetting(header.CoCode, header.DeptNo);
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
    private FCT_ORG GetOrgSetting(string cocode, string deptno)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMDBConnString))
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
}
