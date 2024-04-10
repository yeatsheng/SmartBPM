using System.Collections.Generic;
using System.Linq;
using Topco.DAL;
using Topco.DAL.Services.DB;
using Topco.Utility.Services;

namespace Topco.Process
{
    public class LangService
    {
        private readonly IDbService _dbSrv;
        private readonly ILogService _logSrv;
        private readonly IConfigService _configSrv;
        public LangService()
        {
            _dbSrv = new DbAPService();
            _logSrv = new APLogService();
            _configSrv = new ConfigService();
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
                var sql = "[TOPCO_SYS].[dbo].[SP_GetLangInfo] @ProjName,@PageName,@Lang,@CoCode = NULL,@OutType = NULL";
                var sqlParams = new
                {
                    ProjName = projName,
                    PageName = pageName,
                    Lang = lang,
                };

                using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
                {
                    resources = ee.Query<LangResource>(sql, sqlParams);
                }

                return resources.GroupBy(x => new { x.TitleKey, x.TitleValue }).ToDictionary(k => k.Key.TitleKey, v => v.Key.TitleValue);
            }
            catch (System.Exception ex)
            {
                _logSrv.Log(LogLevel.Information, ex);
            }
            return new Dictionary<string, string> ();
        }
        /// <summary>
        /// 取得實際語系的人名
        /// </summary>
        /// <param name="cocode"></param>
        /// <param name="empno"></param>
        /// <param name="lang"></param>
        /// <returns></returns>
        public string GetUserNameFromLang(string cocode, string empno, string lang)
        {
            var connString = _configSrv.GetConnString(new BatchClientService().GetConnection(), ConnStringEnum.JPSConnString.ToString(), out var providerName);
            connString += ";Enlist=False;";

            var sql = "select cocode,empno,empnamec,empnamee from dcd003$master where empno=:empno";
            var sqlParams = new
            {
                empno = empno,
            };
            using (var ee = new DbService().CreateBaseExecutionEngineByString(DbServer.Oracle.ToString(), connString))
            {
                var userInfos = ee.Query<UserInfo>(sql, sqlParams);

                if (!userInfos.Any()) return string.Empty;

                var userInfo = userInfos.FirstOrDefault(x => x.cocode == cocode);

                if (userInfo == null) userInfo = userInfos.FirstOrDefault();//無對應的公司別人事資料時，改抓其他公司的

                if (lang == "en_US") return userInfo.empnamee;

                return userInfo.empnamec;
            }
        }
    }

    class LangResource
    {
        public string TitleKey { get; set; }
        public string TitleValue { get; set; }
    }
    class UserInfo
    {
        public string cocode { get; set; }
        public string empno { get; set; }
        public string empnamec { get; set; }
        public string empnamee { get; set; }
    }
}
