using System.Collections.Generic;
using System.Linq;
using Topco.DAL.Services.DB;
using Topco.Utility.Services;

namespace Topco.Process
{
    public class LangService
    {
        private readonly IDbService _dbSrv;
        private readonly ILogService _logSrv;
        public LangService()
        {
            _dbSrv = new DbAPService();
            _logSrv = new APLogService();
        }
        /// <summary>
        /// 取得多語系資料
        /// </summary>
        /// <param name="projName"></param>
        /// <param name="pageName"></param>
        /// <param name="lang"></param>
        /// <returns></returns>
        public Dictionary<string, string> GetLangDic(string projName, string pageName, string lang)
        {
            try
            {
                var resources = new List<LangResource>().AsEnumerable();
                var sql = @"
                SELECT [TitleKey],[zh_TW],[zh_CN],[en_US],[ja_JP]
                FROM [TOPCO_SYS].[dbo].[APP_LANG_RESOURCE]
                where TitleKey in (SELECT [TitleKey] FROM [TOPCO_SYS].[dbo].[APP_LANG_PROJ] where ProjName = 'BPM' and PageName = 'Mail')
            ";
                using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
                {
                    resources = ee.Query<LangResource>(sql);
                }

                switch (lang)
                {
                    case "zh_TW":
                        return resources.ToDictionary(k => k.TitleKey, v => v.zh_TW);
                    case "zh_CN":
                        return resources.ToDictionary(k => k.TitleKey, v => v.zh_CN);
                    case "en_US":
                        return resources.ToDictionary(k => k.TitleKey, v => v.en_US);
                    case "ja_JP":
                        return resources.ToDictionary(k => k.TitleKey, v => v.ja_JP);
                    default:
                        _logSrv.Log(LogLevel.Information, "無此語系:" + lang);
                        return resources.ToDictionary(k => k.TitleKey, v => v.zh_TW);
                }
            }
            catch (System.Exception ex)
            {
                _logSrv.Log(LogLevel.Information, ex);
            }
            return new Dictionary<string, string>();
        }
    }

    class LangResource
    {
        public string TitleKey { get; set; }
        public string zh_TW { get; set; }
        public string zh_CN { get; set; }
        public string en_US { get; set; }
        public string ja_JP { get; set; }
    }
}
