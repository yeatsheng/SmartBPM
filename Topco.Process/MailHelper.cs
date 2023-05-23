using BPM;
using BPM.Server;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Security.Principal;
using System.Text;
using System.Threading.Tasks;
using Topco.DAL;
using Topco.Utility.Services;

namespace Topco.Process
{
    public class MailHelper
    {
        private static readonly ILogService _logSrv = new APLogService();
        private static readonly IConfigService _configSrv = new ConfigService();

        /// <summary>
        /// 取得對應的語系文字
        /// </summary>
        /// <param name="context"></param>
        /// <param name="titleKey"></param>
        /// <param name="defText"></param>
        /// <returns></returns>
        public static string GetLangs(Context context, string titleKey, string defText)
        {
            var lang = "zh_TW";

            try
            {
                var cocode = Convert.ToString(context.FormDataSet["APP_EFORM_COMMON.Cocode"]);
                using (var ee = new DbAPService().CreateExecutionEngine(DAL.Services.DB.ConnStringEnum.BPMDBConnString))
                {
                    var sql = "select Lang from TOPCO_SYS.dbo.APP_LANG_COCODE where CoCode = @CoCode";
                    var sqlParams = new { CoCode = cocode };
                    var result = Convert.ToString(ee.ExecuteScalar(sql, sqlParams));
                    if (string.IsNullOrEmpty(result)) _logSrv.Log(LogLevel.Information, "查無此公司別語系:" + cocode);

                    lang = result;
                }
            }
            catch (Exception ex)
            {
                _logSrv.Log(LogLevel.Information, ex);
            }
            return GetLangs(lang, titleKey, defText);
        }
        /// <summary>
        /// 取得對應的語系文字
        /// </summary>
        /// <param name="lang"></param>
        /// <param name="titleKey"></param>
        /// <param name="defText"></param>
        /// <returns></returns>
        public static string GetLangs(object lang, string titleKey, string defText)
        {
            return LangManager.Get("BPM", "Mail", lang, titleKey, defText);
        }
        /// <summary>
        /// 取得對應的簽核歷程
        /// </summary>
        /// <param name="context"></param>
        /// <param name="lang"></param>
        /// <returns></returns>
        public static string GetHistory(Context context, object lang = null)
        {
            var taskId = context.Step.TaskID;
            try
            {
                var agree = LangManager.Get("BPM", "Mail", lang, "EForm_Action_AGREE", "同意");
                var send = LangManager.Get("BPM", "Mail", lang, "UcFlowMetro_Send", "送件");
                var reportTo = LangManager.Get("BPM", "Mail", lang, "UcFlowMetro_ReportTo", "上呈");
                var understand = LangManager.Get("BPM", "Mail", lang, "UcFlowMetro_Understand", "瞭解");
                var agent = LangManager.Get("BPM", "Mail", lang, "UcFlowMetro_Owner", "代理");
                var appendSigns = LangManager.Get("BPM", "Mail", lang, "uceformapply_btnAppendSigns", "加簽");
                var reject = LangManager.Get("BPM", "Mail", lang, "EForm_Action_REJECT", "退件");

                var signName = LangManager.Get("BPM", "Mail", lang, "sign", "簽名");
                var actionName = LangManager.Get("BPM", "Mail", lang, "action", "動作");
                var dateName = LangManager.Get("BPM", "Mail", lang, "historydate", "日期");
                var memoName = LangManager.Get("BPM", "Mail", lang, "Memo", "備註");
                var consignName = LangManager.Get("BPM", "Mail", lang, "uceformapply_btnAppendSigns", "加簽");
                var agentName = LangManager.Get("BPM", "Mail", lang, "EForm_FlowMetro_Substitute", "代理");

                //TODO 加簽
                using (var ee = new DbAPService().CreateExecutionEngine(DAL.Services.DB.ConnStringEnum.BPMDBConnString))
                {
                    var sql = @"
                        select o.DisplayName as 'OwnerName',a.DisplayName as 'AgentName',c.DisplayName as 'ConsignOwnerName',step.SelAction,CONVERT(char(16),step.FinishAt,120) as 'XDateTime',step.Comments,step.Comments,step.NodeName,
                        case when step.RisedConsignID is null then 0 else 1 end as 'IsSelConsign'
                        from BPMDB.dbo.BPMInstProcSteps step
                        left join BPMDB.dbo.BPMSysUsers o on o.Account = step.OwnerAccount
                        left join BPMDB.dbo.BPMSysUsers a on a.Account = step.AgentAccount
                        left join BPMDB.dbo.BPMSysUsers c on c.Account = step.ConsignOwnerAccount
                        where step.HumanStep = 1 and step.FinishAt is not null and step.FormSaved = 1 
                        and step.HandlerAccount in (step.ExtRecipient,step.OwnerAccount)
                        and step.TaskID = @TaskID
                        order by step.FinishAt
                    ";

                    var sqlParams = new { TaskID = taskId };
                    var steps = ee.Query<StepHistory>(sql, sqlParams);
                    if (!steps.Any()) return string.Empty;

                    var html = new StringBuilder();
                    html.Append("<table width=\"90%\" border=\"1\" cellspacing=\"0\" cellpadding=\"0\" bordercolor=\"#000000\">");

                    #region 標題列
                    html.AppendFormat(@"
                        <thead>
	                        <tr style=""text-align: center;background-color: #32404e;color: white;"">
		                        <td style=""width: 100px;"">{0}</td>
		                        <td style=""width: 100px;"">{1}</td>
		                        <td style=""width: 140px;"">{2}</td>
		                        <td>{3}</td>
	                        </tr>
                        </thead>
                    ", signName, actionName, dateName, memoName);
                    #endregion

                    foreach (var step in steps)
                    {
                        if (string.IsNullOrEmpty(step.SelAction)) continue;

                        var action = step.SelAction.Replace("送件", agree).Replace("上呈", reportTo).Replace("瞭解", understand).Replace("sysRecedeRestart", reject).Replace("sysRecedeBack", reject);
                        var name = step.OwnerName;

                        if (!string.IsNullOrEmpty(step.ConsignOwnerName))
                        {
                            name = string.Format("{0}<div>{1} by {2}</div>", step.ConsignOwnerName, consignName, step.OwnerName);
                        }

                        if (!string.IsNullOrEmpty(step.AgentName) && string.IsNullOrEmpty(step.ConsignOwnerName))
                        {
                            name = string.Format("{0}({1}:{2})", step.AgentName, agentName, step.OwnerName);
                        }

                        if (step.IsSelConsign)
                        {
                            action += string.Format("<div>{0}</div>", consignName);
                        }

                        if (step.NodeName == "開始") action = send;

                        if (!string.IsNullOrEmpty(step.ConsignOwnerName)) name = string.Format("{0}({1}:{2})", step.ConsignOwnerName, appendSigns, step.OwnerName);
                        if (string.IsNullOrEmpty(step.ConsignOwnerName) && !string.IsNullOrEmpty(step.AgentName)) name = string.Format("{0}({1}:{2})", step.AgentName, agent, step.OwnerName);

                        html.Append("<tr>");
                        html.AppendFormat("<td>{0}</td>", name);
                        html.AppendFormat("<td>{0}</td>", action);
                        html.AppendFormat("<td>{0}</td>", step.XDateTime.Replace("-","/"));
                        html.AppendFormat("<td>{0}</td>", step.Comments);
                        html.Append("</tr>");
                    }

                    html.Append("</table>");
                    return html.ToString();
                }
            }
            catch (Exception ex)
            {
                _logSrv.Log(LogLevel.Information, ex, taskId.ToString());
            }

            return string.Empty;
        }
        /// <summary>
        /// 該得該環境的域名
        /// </summary>
        /// <returns></returns>
        public static string GetPreSiteURL()
        {
            return _configSrv.GetSetting("PreSiteURL");
        }
        /// <summary>
        /// 寄信給所有簽核過的人員
        /// </summary>
        /// <param name="context"></param>
        /// <param name="msgCat">所用的寄信範本格式</param>
        public static void SendAllUsers(Context context, MessageCat msgCat)
        {
            var taskId = context.Task.TaskID;
            var allSteps = BPMTask.GetAllHumanSteps(taskId);

            foreach (BPMProcStep step in allSteps)
            {
                if (step.NodeName == "開始") continue;//排除申請人

                SendAllUsers(context, msgCat, step.OwnerAccount);
            }
        }

        public static void SendAllUsers(Context context, MessageCat msgCat, params object[] accounts)
        {
            if (accounts == null || accounts.Length == 0) return;
            var appendAccounts = string.Empty;

            foreach (object account in accounts)
            {
                if (string.IsNullOrEmpty(Convert.ToString(account))) continue; ;

                if (account.GetType() != typeof(string))
                {
                    throw new Exception("SendAllUsers提供的參數accounts必須為字串格式資料!");
                }

                appendAccounts += string.Format(";{0}", account.ToString());
            }
            var taskId = context.Task.TaskID;
            var firstNode = BPMTask.GetAllHumanSteps(taskId).FirstOrDefault(x=>x.NodeName == "開始");
            //排除重複工號 & 申請人
            var empnos = appendAccounts.ToString().Split(';').Where(x => !string.IsNullOrEmpty(x) && firstNode.OwnerAccount != x).Distinct();

            foreach (var emp in empnos)
            {
                SendAllUsers(context, msgCat, emp);
            }
        }

        /// <summary>
        /// 寄信給所有簽核過的人員
        /// </summary>
        /// <param name="context"></param>
        /// <param name="msgCat">所用的寄信範本格式</param>
        /// <param name="account">寄信對象</param>
        private static void SendAllUsers(Context context, MessageCat msgCat, string account)
        {
            try
            {
                BPM.Server.OAL.User allUser = BPM.Server.OAL.User.FromAccount(account);
                BPM.Server.Notify.NotifyManager.GenerateMessage(context.Process, msgCat, allUser);
                BPM.Server.Notify.NotifyManager.SendMessages();
            }
            catch (Exception ex)
            {
                _logSrv.Log(LogLevel.Warning, ex, string.Format("account:{0},msgCat:{1}", account, msgCat.ToString()));
            }
        }
    }

    class StepHistory
    {
        public string OwnerName { get; set; }
        public string AgentName { get; set; }
        public string ConsignOwnerName { get; set; }
        public string SelAction { get; set; }
        public string XDateTime { get; set; }
        public string Comments { get; set; }
        public string NodeName { get; set; }
        public bool IsSelConsign { get; set; }
    }
}
