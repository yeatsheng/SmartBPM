using BPM;
using BPM.Server;
using BPM.Server.OAL;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Topco.Utility.Services;

namespace Topco.Process
{
    public static class NotifyManager
    {
        /// <summary>
        /// 通知所有簽過表單的人
        /// </summary>
        /// <param name="context"></param>
        /// <param name="msgCat">通知類型</param>
        public static void ToAllOwner(Context context, MessageCat msgCat)
        {
            var members = new MemberCollection();
            var taskId = context.Task.TaskID;
            var receivers = new UserCollection();

            try
            {
                var allSteps = BPMTask.GetAllHumanSteps(taskId);
                var applyAccount = allSteps.FirstOrDefault(x => x.NodeName == "開始")?.OwnerAccount;

                foreach (BPMProcStep step in allSteps)
                {
                    var account = step.OwnerAccount;

                    if (account == applyAccount) continue;

                    if (receivers.Any(x => x.Account == account)) continue;

                    receivers.Add(User.FromAccount(step.OwnerAccount));
                }

                if (receivers.Any())
                {
                    BPM.Server.Notify.NotifyManager.GenerateMessage(context.Process, msgCat, receivers);
                    BPM.Server.Notify.NotifyManager.SendMessages();
                }
            }
            catch (Exception ex)
            {
                new APLogService().Log(LogLevel.Warning, ex, string.Format("通知佇列處理失敗：影響人員：{0}", string.Join(",", receivers)));
            }
        }
    }
}
