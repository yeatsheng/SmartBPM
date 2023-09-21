using System;
using System.Collections.Generic;
using System.Linq;
using System.Security;

namespace Topco.Process
{
    public class LangManager
    {
        private Dictionary<string, string> langs { get; set; }
        public LangManager(object projName, object pageName, object lang)
        {
            langs = new LangService().GetLangDic(Convert.ToString(projName), Convert.ToString(pageName), Convert.ToString(lang));
        }
        public string GetText(string titleKey, string defText)
        {
            if (langs == null || langs.Count == 0) return defText;

            if (!langs.ContainsKey(titleKey)) return defText;

            return langs[titleKey];
        }
        public static string Get(object projName, object pageName, object lang, string titleKey, string defText)
        {
            var key = string.Format("{0}_{1}_{2}", projName, pageName, lang);
            var langSrv = new LangService();
            var dic = langSrv.GetLangDic(Convert.ToString(projName), Convert.ToString(pageName), Convert.ToString(lang));

            if (dic == null || !dic.ContainsKey(titleKey)) return defText;

            return dic[titleKey];
        }

        public static string GetUserName(string cocode, string empno, string lang)
        {
            if (string.IsNullOrEmpty(empno) || string.IsNullOrEmpty(cocode)) return string.Empty;

            var langSrv = new LangService();
            return langSrv.GetUserNameFromLang(cocode, empno, lang);
        }
    }
}
