<%@ WebHandler Language="C#" Class="BPMApp.MainModuleTree" %>

using System;
using System.Web;
using System.Text;

namespace BPMApp
{
    public class MainModuleTree : YZServiceHandler
    {
        public object GetModuleTree(HttpContext context)
        {
            object[] modules = new object[]{
                new {
                    icon = "YZSoft/frame/images/siteswitch/bpm.png",
                    text = Resources.YZStrings.V2020_Site_BPM,
                    startApp = "2020/BPM"
                },
                new {
                    icon = "YZSoft/frame/images/siteswitch/ment.png",
                    text = Resources.YZStrings.V2020_Site_Ment,
                    modulePerm = new YZModulePermision("71e3df38-475f-40fc-b0a1-9ad23494a7f5", YZModuleDeniedBehavior.Hide),
                    startApp = "2020/Maint",
                    style = "background-color:#10a29a"
                },
                new {
                    icon = "YZSoft/frame/images/siteswitch/admin.png",
                    text = Resources.YZStrings.V2020_Site_Admin,
                    modulePerm = new YZModulePermision("bd4a0c6f-f717-4879-bddb-c52b5cd051bc", YZModuleDeniedBehavior.Hide),
                    startApp = "2020/Admin",
                    style = "background-color:#656cad"
                }
       
            };

            return YZSecurityManager.ApplayPermision(modules);
        }
    }
}