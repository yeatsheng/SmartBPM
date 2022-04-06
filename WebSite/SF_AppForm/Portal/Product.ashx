<%@ WebHandler Language="C#" Class="BPMApp.ExecuteModuleTree" %>

using System;
using System.Web;
using System.Text;
using Newtonsoft.Json.Linq;

namespace BPMApp
{
    public class ExecuteModuleTree : YZServiceHandler
    {
        public object GetModuleTree(HttpContext context)
        {
            object[] modules = new object[] {
                new {
                    text = "資料",//**修改處標記**
                    expanded = true,
                    children = new object[]{
                        new {
                            id = "Maintain",//**修改處標記** 請勿使用重複id
                            text = "維護",//**修改處標記**
                            xclass = "SF_AppForm.Panel.Product"
                        }/*,
                        new {
                            id = "Test",//**修改處標記** 請勿使用重複id
                            text = "產品資料",//**修改處標記**
                            xclass = "YZSoft.BPM.Custom.Panel"//**修改處標記**  若有需要新增第二個頁面時需將Custom改名對應第二個頁面
                        }*/
                    }

                }
            
            };

            return YZSecurityManager.ApplayPermision(modules);
        }
    }
}
