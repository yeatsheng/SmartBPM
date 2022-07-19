/// <summary>
/// FRM029DestinationUser 的摘要描述
/// </summary>
public class FRM029DestinationUser
{
    /// <summary>
    /// 目前關卡
    /// </summary>
    public string BpStation { get; set; }
    /// <summary>
    /// 是否有選擇接案人，Y – 是；N – 否
    /// </summary>
    public string HasReceiver { get; set; }
    /// <summary>
    /// MIS主管的簽核角色
    /// </summary>
    public string MisAdminBpRoleId { get; set; }
    /// <summary>
    /// 軟體安裝者的簽核角色
    /// </summary>
    public string InstallersBpRoleId { get; set; }
    /// <summary>
    /// 會簽人員關卡所有簽核人，工號以分號間隔開，ex:02042;xxxx
    /// </summary>
    public string DestinationUserH { get; set; }
    /// <summary>
    /// 階層主管關卡所有簽核人，工號以分號間隔開，ex:02042;xxxx
    /// </summary>
    public string DestinationUserA { get; set; }
    /// <summary>
    /// 接案人關卡所有簽核人，工號以分號間隔開，ex:02042;xxxx
    /// </summary>
    public string DestinationUserF { get; set; }

}