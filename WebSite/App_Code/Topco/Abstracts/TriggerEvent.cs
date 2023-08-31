using System;
/// <summary>
/// 各表單擴充事件來源設定
/// </summary>
public abstract class TriggerEvent
{
    /// <summary>
    /// 表單被刪除後
    /// </summary>
    /// <param name="taskID">表單流程編號</param>
    /// <exception cref="NotImplementedException"></exception>
    public virtual void AfterFormDelete(int taskID)
    {
        throw new NotImplementedException();
    }
}