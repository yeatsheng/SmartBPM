using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Services;

/// <summary>
/// SettingService 的摘要描述
/// </summary>
public class SettingService
{
    public readonly IDbService _dbSrv;
    public readonly ILogService _logSrv;
    private readonly HttpContext _httpContext;
    public SettingService(HttpContext httpContext)
    {
        _dbSrv = new DbService();
        _logSrv = new LogService();
        _httpContext = httpContext;
    }
    /// <summary>
    /// 取得表單設定檔
    /// </summary>
    /// <param name="formid"></param>
    /// <returns></returns>
    public FormSettingModel GetFormSetting(string procName)
    {        
        var sql = @"
             select * 
             from TOPCO_BPM.dbo.APP_EFORM_SETTINGS
             where ProcessName = @ProcessName
             union all
             select * 
             from TOPCO_BPM.dbo.APP_EFORM_SETTINGS
             where ProcessName = '*'
        ";
        var sqlParams = new
        {
            ProcessName = procName,
        };

        try
        {
            //現階段暫不做快取處理，後續再視運行狀況看是否做調整
            var data = new List<FormSettingModel>().AsEnumerable();
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
            {
                data = ee.Query<FormSettingModel>(sql, sqlParams);
            }

            FormSettingModel result = data.FirstOrDefault(x => x.ProcessName == procName);

            if (result != null) return result;

            result = data.FirstOrDefault(x => x.ProcessName == "*");

            if (result != null) return result;
        }
        catch (Exception ex)
        {
            _logSrv.Log(LogLevel.Warning, ex, "取得表單共用設定失敗");
        }

        return new FormSettingModel();
    }
}