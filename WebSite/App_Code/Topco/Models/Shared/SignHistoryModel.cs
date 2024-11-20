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

public class SignHistoryVM
{
    public int rid { get; set; }
    public string NodeName { get; set; }
    public string SignName { get; set; }
    public string ExtraSignName { get; set; }
    public string SelAction { get; set; }
    public string ExtraSelAction { get; set; }
    public DateTime? FinishAt { get; set; }
    public string IsReject { get; set; }
    public string IsAgent { get; set; }
    public string IsConSign { get; set; }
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
            return IsAgent == "Y";
        }
    }
    public string AgentExtraSignName
    {
        get
        {
            return ExtraSignName.Split('|').FirstOrDefault();
        }
    }
    public bool IsShowCoSignExtraSignName
    {
        get
        {
            return IsConSign == "Y";
        }
    }
    public string CoSignExtraSignName
    {
        get
        {
            return ExtraSignName.Split('|').LastOrDefault();
        }
    }
    public string RecedeFromStep { get; set; }
    public string StepID { get; set; }
    public string SelActionTitleKey
    {
        get
        {
            switch (SelAction)
            {
                case "上呈":
                    return "EForm_Action_REPORTTO";
                case "瞭解":
                    return "UcFlowMetro_Understand";
                case "同意":
                    return "EForm_Action_AGREE";
                case "跳關":
                    return "EForm_Action_BYPASS";
                case "歸檔":
                    return "Archive";
                case "送件":
                    return "ApplySend";
                case "刪除":
                    return "Delete";
                case "直送":
                    return "DirectDelivery";
                case "退件":
                    return "EForm_Action_REJECT";
                case "處理中":
                    return "Running";
                default:
                    return string.Empty;
            }
        }
    }
    public string ExtraSelActionTitleKey
    {
        get
        {
            if(string.IsNullOrEmpty(ExtraSelAction)) return string.Empty;
            if(!ExtraSelAction.Contains("加簽")) return string.Empty;

            return ExtraSelAction.Replace("加簽", "uceformapply_btnAppendSigns");
        }
    }
    public string ExtraSignNameTitleKey
    {
        get
        {
            if (string.IsNullOrEmpty(ExtraSignName)) return string.Empty;

            return ExtraSignName.Replace("加簽", "uceformapply_btnAppendSigns").Replace("代理", "UcFlowMetro_Owner");
        }
    }
    public string HtmlEncodeComments
    {
        get
        {
            if(string.IsNullOrEmpty(Comments)) return string.Empty;

            var result = HttpUtility.HtmlEncode(Comments).Replace("\n", "<br>");

            return result;
        }
    }
}