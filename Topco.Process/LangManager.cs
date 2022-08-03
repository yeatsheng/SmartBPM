using BPM.Server;
using System;
using System.Linq;
using Topco.Utility.Services;

namespace Topco.Process
{
    public class LangManager
    {
        private static readonly ILogService _logSrv = new APLogService();
        public static string GetMail(Context context, string titleKey, string defText)
        {
            var lang = string.Empty;
           
            try
            {
                lang = Convert.ToString(context.FormDataSet["APP_EFORM_COMMON.Language"]);
            }
            catch (Exception ex)
            {
                _logSrv.Log(LogLevel.Information, ex);
            }
            return GetMail(lang, titleKey, defText);
        }

        public static string GetMail(object lang, string titleKey, string defText)
        {
            return Get("BPM", "Mail", lang, titleKey, defText);
        }

        public static string Get(object projName, object pageName, object lang, string titleKey, string defText)
        {
            var key = string.Format("{0}_{1}_{2}", projName, pageName, lang);
            var dic = CacheManager.GetCacheData<string, string>(key);

            if (dic == null || !dic.Any())
            {
                var langSrv = new LangService();
                dic = langSrv.GetLangDic(Convert.ToString(projName), Convert.ToString(pageName), Convert.ToString(lang));
                CacheManager.SetCacheData<string, string>(key, dic);
            }

            if (dic == null || !dic.ContainsKey(titleKey)) return defText;

            return dic[titleKey];
        }
    }
}
