using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;

/// <summary>
/// BizDCD 的摘要描述
/// </summary>
public class BizDCD : IBizDCD
{

    public bool GetTT_CocodeScope(string cocode)
    {
        var reader = new AppSettingsReader();
        var TT_CocodeScope = (string)reader.GetValue("TT_CocodeScope", typeof(string));
        var TT_CocodeScopeList = TT_CocodeScope.Split(',');

        if (string.IsNullOrEmpty(cocode) || string.IsNullOrEmpty(TT_CocodeScope))
        {
            return false;
        }

        return TT_CocodeScopeList.Contains(cocode);
    }
}