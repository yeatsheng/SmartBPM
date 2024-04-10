using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;

/// <summary>
/// UserControlExt 的摘要描述
/// </summary>
public static class UserControlExt
{
    public static void SetCtrlValue(this Control ctrl, object values)
    {
        var props = values.GetType().GetProperties();
        foreach (var prop in props)
        {
            var name = prop.Name;
            var value = prop.GetValue(values, null);

            var targetCtrl = ctrl.FindControl("lbl" + name);

            if (targetCtrl == null) continue;

            var targetProp = targetCtrl.GetType().GetProperty("Text");
            if (targetProp != null)
            {
                switch (targetProp.PropertyType.Name)
                {
                    case "String":
                        targetProp.SetValue(targetCtrl, Convert.ToString(value), null);
                        continue;
                    default:
                        continue;
                }
            }
        }
    }
}