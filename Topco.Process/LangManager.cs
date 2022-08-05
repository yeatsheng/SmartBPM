using System;
using System.Linq;

namespace Topco.Process
{
    public class LangManager
    {        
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
