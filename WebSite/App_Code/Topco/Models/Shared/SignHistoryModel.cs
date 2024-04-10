using System;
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

public class SignHistoryVM
{
    public string rid { get; set; }
    public string NodeName { get; set; }
    public string SignName { get; set; }
    public string ExtraSignName { get; set; }
    public string SelAction { get; set; }
    public string ExtraSelAction { get; set; }
    public DateTime? FinishAt { get; set; }
    public string IsReject { get; set; }
    public string IsAgent { get; set; }
    public string Comments { get; set; }
    public string FormatFinishAt
    {
        get
        {
            if (!FinishAt.HasValue) return string.Empty;
            return FinishAt.Value.ToString("yyyy-MM-dd HH:mm");
        }
    }
    public bool IsShowAgentExtraSignName
    {
        get
        {
            return !string.IsNullOrEmpty(ExtraSignName) && IsAgent == "Y";
        }
    }
    public bool IsShowCoSignExtraSignName
    {
        get
        {
            return !string.IsNullOrEmpty(ExtraSignName) && IsAgent != "Y";
        }
    }
    public string RecedeFromStep { get; set; }
    public string StepID { get; set; }
}