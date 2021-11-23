<%@ WebHandler Language="C#" Class="BPMApp.AppDemoModuleTree" %>

using System;
using System.Web;
using System.Text;
using Newtonsoft.Json.Linq;

namespace BPMApp
{
    public class AppDemoModuleTree : YZServiceHandler
    {        
        public object GetModuleTree(HttpContext context)
        {
            object[] modules = new object[] {
                new {
                    text = "應用開發",
                    expanded = true,
                    modulePerm = new YZModulePermision("db7bb6b5-1578-4b76-8426-6a8247951119", YZModuleDeniedBehavior.Hide),
                    children = new object[]{
                        new {
                            id = "BasicPanel",
                            text = "設備管理",
                            xclass = "Demo.ProductionDevice.BasicPanel"
                        },
                        new {
                            id = "AccessControlPanel",
                            text = "集成權限",
                            modulePerm = new YZModulePermision("d0ebfcf9-0007-44b3-b218-ef94628de67e", YZModuleDeniedBehavior.Hide),
                            xclass = "Demo.ProductionDevice.AccessControlPanel"
                        },
                        new {
                            id = "AssignPermisionPanel",
                            text = "記錄授權",
                            modulePerm = new YZModulePermision("d0ebfcf9-0007-44b3-b218-ef94628de67e", YZModuleDeniedBehavior.Hide),
                            xclass = "Demo.ProductionDevice.AssignPermisionPanel"
                        },
                        new {
                            id = "IntegrationProcessPanel",
                            text = "整合流程",
                            modulePerm = new YZModulePermision("d0ebfcf9-0007-44b3-b218-ef94628de67e", YZModuleDeniedBehavior.Hide),
                            xclass = "Demo.ProductionDevice.IntegrationProcessPanel"
                        }
                    }
                },
                new {
                    text = "Excel 報表",
                    expanded = true,
                    children = new object[]{
                        new {
                            id = "SalesReport",
                            text = "銷售報表",
                            tabs =  new object[]{
                                new {
                                    id = "YearSalesReport",
                                    text = "年度營業報表",
                                    xclass = "Demo.Sales.SalesReportPanel"
                                },
                                new {
                                    id = "YearSalesReportMultiSheet",
                                    text = "年度營業報表（多Sheet）",
                                    xclass = "Demo.Sales.SalesReportPanel",
                                    config = new {
                                        MultiSheet = true
                                    }
                                }
                            }
                        },
                        new {
                            id = "DeviceRepair",
                            text = "維修隊日報表",
                            tabs =  new object[]{
                                new {
                                    id = "YearDeviceRepair",
                                    text = "維修隊日報表",
                                    xclass = "Demo.DeviceRepair.DailyReportPanel"
                                }
                            }
                        }
                    }
                } 
            };

            return YZSecurityManager.ApplayPermision(modules);
        }
    }
}
