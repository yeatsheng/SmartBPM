using System;
using System.Web;
using System.Collections.Generic;
using System.Text;
using System.Web.Configuration;
using System.Drawing;
using Newtonsoft.Json;
using Newtonsoft.Json.Linq;
using BPM;
using BPM.Client;
using BPM.Client.TaskTrace;
using Topco.Utility.Services.Common;
using System.Linq;
using BPM.Client.ESB;

namespace YZSoft.Services.REST.BPM
{
    public class FlowChartHandler : YZServiceHandler
    {
        public virtual object GetProcessDefine(HttpContext context)
        {
            YZRequest request = new YZRequest(context);
            string processName = request.GetString("processName");
            Version version = request.GetVersion("version");

            NodeItemCollection nodes = new NodeItemCollection();
            LinkItemCollection links = new LinkItemCollection();

            //讀取資料
            using (BPMConnection cn = new BPMConnection())
            {
                cn.WebOpen();
                BPMProcess.GetTaskTraceInfo(cn, processName, version, out nodes, out links);
            }

            return new
            {
                Nodes = nodes,
                Links = links
            };
        }

        public virtual object GetTaskTraceInfo(HttpContext context)
        {
            YZRequest request = new YZRequest(context);
            int taskid = request.GetInt32("TaskID");

            BPMTask task;
            NodeItemCollection nodes = new NodeItemCollection();
            LinkItemCollection links = new LinkItemCollection();
            BPMStepCollection steps = new BPMStepCollection();

            //讀取資料
            using (BPMConnection cn = new BPMConnection())
            {
                cn.WebOpen();

                task = BPMTask.Load(cn, taskid);
                BPMProcess.GetTaskTraceInfo(cn, task.ProcessName, task.ProcessVersion, out nodes, out links);
                steps = BPMTask.GetAllSteps(cn, taskid);

                //↓↓流程圖新增流程預示 ↓↓
                BPMStepCollection ForecastStep = BPMTask.GetForecastSteps(cn, taskid, null);
                foreach (BPMProcStep step in ForecastStep)
                {
                    if (step.IsHumanStep)
                        steps.Add(step);
                }
                //↑↑流程圖新增流程預示 ↑↑
            }

            if (context.Request.UrlReferrer.AbsolutePath.Contains("TaskTraceInfo.aspx") && LoginUser.Language != "zh_TW")
            {
                #region 只有透過流程圖網址開啟才需要做多語化處理
                PageLangs = _commSrv.GetLangText(LoginUser.UserID, LoginUser.UserPwd, new LangQueryModel
                {
                    ProjName = "BPM",
                    PageName = "ProcNodeName",
                    Lang = LoginUser.Language,
                    OutType = OutTypeEnum.keyByCht
                });

                if (PageLangs.Count > 0 && PageLangs.FirstOrDefault().Key != PageLangs.FirstOrDefault().Value)
                {
                    #region 流程節點
                    foreach (NodeItem node in nodes)
                    {
                        var nodeName = node.Name;

                        if (nodeName.Contains("-")) nodeName = nodeName.Split('-').LastOrDefault();

                        node.Name = node.Name.Replace(nodeName, PageLangs.Get(nodeName, nodeName));
                    }
                    #endregion

                    #region 流程線段
                    foreach (LinkItem link in links)
                    {
                        var toNodeName = link.ToNodeName;
                        var fromNodeName = link.FromNodeName;

                        if (toNodeName.Contains("-")) toNodeName = toNodeName.Split('-').LastOrDefault();
                        if (fromNodeName.Contains("-")) fromNodeName = fromNodeName.Split('-').LastOrDefault();

                        link.ToNodeName = link.ToNodeName.Replace(toNodeName, PageLangs.Get(toNodeName, toNodeName));
                        link.FromNodeName = link.FromNodeName.Replace(fromNodeName, PageLangs.Get(fromNodeName, fromNodeName));
                        link.DisplayString = PageLangs.Get(link.DisplayString, link.DisplayString);
                    }
                    #endregion

                    #region 流程紀錄
                    foreach (BPMProcStep step in steps)
                    {
                        var nodeName = step.NodeName;
                        if (nodeName.Contains("-")) nodeName = nodeName.Split('-').LastOrDefault();

                        step.NodeName = step.StepDisplayName.Replace(nodeName, PageLangs.Get(nodeName, nodeName));

                        if (!string.IsNullOrEmpty(step.SelAction))
                            step.SelAction = step.SelAction.Replace(step.SelAction, PageLangs.Get(step.SelAction, step.SelAction));
                    }
                    #endregion
                } 
                #endregion
            }

            return new
            {
                Task = this.SerializeTask(task),
                Process = new
                {
                    Nodes = nodes,
                    Links = links
                },
                Steps = this.SerializeSteps(steps)
            };
        }

        //↓↓流程圖新增流程預示 ↓↓
        public virtual object GetProcessTraceInfo(HttpContext context)
        {
            YZRequest request = new YZRequest(context);
            string processName = request.GetString("processName");
            Version version = request.GetVersion("version");
            string owner = request.GetString("owner", null);
            string xmlData = request.GetString("xmlData", null);

            BPMTask task;
            NodeItemCollection nodes = new NodeItemCollection();
            LinkItemCollection links = new LinkItemCollection();
            BPMStepCollection steps = new BPMStepCollection();

            //讀取資料
            using (BPMConnection cn = new BPMConnection())
            {
                cn.WebOpen();

                BPMProcess.GetTaskTraceInfo(cn, processName, version, out nodes, out links);
                steps = BPMProcess.GetForecastSteps(cn, processName, version, owner, xmlData);
            }

            return new
            {
                Process = new
                {
                    Nodes = nodes,
                    Links = links
                },
                Steps = this.SerializeSteps(steps)
            };
        }
        //↑↑流程圖新增流程預示 ↑↑

        public virtual object GetTaskLastSteps(HttpContext context)
        {
            YZRequest request = new YZRequest(context);
            int taskid = request.GetInt32("TaskID");
            int lastStepId = request.GetInt32("LastStepID");

            BPMStepCollection steps;

            //讀取資料
            using (BPMConnection cn = new BPMConnection())
            {
                cn.WebOpen();
                steps = BPMTask.GetAllSteps(cn, taskid);
            }

            BPMStepCollection newSteps = new BPMStepCollection();
            foreach (BPMProcStep step in steps)
            {
                if (step.StepID > lastStepId)
                    newSteps.Add(step);
            }

            return new
            {
                Steps = this.SerializeSteps(newSteps)
            };
        }

        protected virtual object SerializeTask(BPMTask task)
        {
            return new
            {
                ProcessName = task.ProcessName,
                ProcessVersion = task.ProcessVersion.ToString(2)
            };
        }

        protected virtual JArray SerializeSteps(BPMStepCollection steps)
        {
            JArray jsteps = new JArray();

            foreach (BPMProcStep step in steps)
            {
                JObject item = new JObject();
                jsteps.Add(item);

                item["StepID"] = step.TaskID == -1 ? -1 : step.StepID; //流程圖新增流程預示
                item["Finished"] = step.Finished;
                item["IsHumanStep"] = step.IsHumanStep;
                item["AutoProcess"] = step.AutoProcess;
                item["NodeNameOrg"] = step.RegularNodeName;
                item["NodeName"] = step.StepDisplayName;
                item["SelAction"] = step.SelAction;
                item["SelActionDisplayString"] = step.SelActionDisplayString;
                item["OwnerAccount"] = step.OwnerAccount;
                item["OwnerDisplayName"] = step.OwnerFullName;
                item["AgentAccount"] = step.AgentAccount;
                item["AgentDisplayName"] = step.AgentFullName;
                item["RecipientAccount"] = step.RecipientAccount;
                item["RecipientDisplayName"] = step.RecipientFullName;
                item["HandlerAccount"] = step.HandlerAccount;
                item["HandlerDisplayName"] = step.HandlerFullName;
                item["ReceiveAt"] = step.ReceiveAt;
                item["FinishAt"] = step.FinishAt;
                item["Comments"] = step.Comments;
                item["Memo"] = step.Memo;
                item["Share"] = step.Share;
            }

            return jsteps;
        }
    }
}