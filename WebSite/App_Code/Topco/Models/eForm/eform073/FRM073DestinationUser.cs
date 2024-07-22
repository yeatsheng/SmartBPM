using System.Data;
/// <summary>
/// FRM073DestinationUser 的摘要描述
/// </summary>
public class FRM073DestinationUser
{
    /// <summary>
    /// 目前關卡
    /// </summary>
    public string BpStation { get; set; }
    public string SetDestination { get; set; }
    public string UpdateDestination { get; set; }

}

public class FRM073Product
{
    /// <summary>
    /// 目前關卡
    /// </summary>
    public DataTable dt { get; set; }

}