/// <summary>
/// FRM112DestinationUser 的摘要描述
/// </summary>
public class FRM112DestinationUser
{
    /// <summary>
    /// 目前關卡
    /// </summary>
    public string BpStation { get; set; }
    /// <summary>
    ///簽收人no
    /// </summary>
    public string SignerID { get; set; }
    /// <summary>
    ///簽收人name
    /// </summary>
    public string SignerName { get; set; }
    /// <summary>
    ///簽收日
    /// </summary>
    public string SignDate { get; set; }
    /// <summary>
    /// MIS主管的簽核角色
    /// </summary>
    public string MisAdminBpRoleId { get; set; }
    /// <summary>
    /// 會簽人員關卡所有簽核人，工號以分號間隔開，ex:02042;xxxx
    /// </summary>
    public string DestinationUserH { get; set; }
    /// <summary>
    /// 階層主管關卡所有簽核人，工號以分號間隔開，ex:02042;xxxx
    /// </summary>
    public string DestinationUserA { get; set; }

}