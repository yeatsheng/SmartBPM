using BPM;
using BPM.Server;
using BPM.Server.OAL;
using System;
using System.Linq;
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
                var applyAccount = allSteps.FirstOrDefault(x => x.NodeName == "開始")?.HandlerAccount;
                var handlerAccounts = allSteps
                    .Where(x => !string.IsNullOrEmpty(x.HandlerAccount))
                    .Where(x => x.SelAction.StartsWith("sysRecede") || x.SelAction == "sysJump" || !x.SelAction.StartsWith("sys"))//排除掉運維操作後的紀錄
                    .Select(x => x.HandlerAccount)
                    .Distinct()
                    .ToList();

                foreach (var handlerAccount in handlerAccounts)
                {
                    if (handlerAccount == applyAccount) continue;

                    if (receivers.Any(x => x.Account == handlerAccount)) continue;

                    receivers.Add(User.FromAccount(handlerAccount));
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
