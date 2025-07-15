using System;
using System.Linq;
using System.Web;
/// <summary>
/// SignHistoryModel 的摘要描述
/// </summary>
public class SignHistoryModel
{
    public string NodeName { get; set; }
    public string DisplayName { get; set; }
    public string ConSignBy { get; set; }
    public string FinishAt { get; set; }
    public bool IsRisedConsign { get; set; }
    /// <summary>
    /// 該節點擁有人
    /// </summary>
    public string OwnerAccount { get; set; }
    /// <summary>
    /// 該節點代理人
    /// </summary>
    public string AgentAccount { get; set; }
    /// <summary>
    /// 該節點實際送件人
    /// </summary>
    public string HandlerAccount { get; set; }
}
