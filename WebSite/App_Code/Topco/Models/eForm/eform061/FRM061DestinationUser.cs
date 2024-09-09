/// <summary>
/// FRM029DestinationUser 的摘要描述
/// </summary>
public class FRM061DestinationUser
{
    /// <summary>
    /// 目前關卡
    /// </summary>
    public string BpStation { get; set; }
    /// <summary>
    /// 直屬主管關卡人員
    /// </summary>
    public string DestinationUserB { get; set; }
    /// <summary>
    /// 階層主管關卡所有簽核人，工號以分號間隔開，ex:02042;xxxx
    /// </summary>
    public string DestinationUserD { get; set; }
}