public class FRM021
{
    public int TaskID { get; set; }
    public string CoCode { get; set; }
    public string FormInstID { get; set; }
    public string ApproveType { get; set; }
    public string ProjNo { get; set; }
    /// <summary>
    /// 是否顯示用印需求欄位，Y – 顯示；N – 不顯示，預設值為N
    /// </summary>
    public string IsShowSeal { get; set; }
    /// <summary>
    /// 需要用印，Y：是；N：否
    /// </summary>
    public string NeedSeal { get; set; }
    public string DocNo { get; set; }
    public string DocType { get; set; }
    public string GroupForm { get; set; }
    public string IsShowDocClass { get; set; }
    public string DocClassOptions { get; set; }
    public string DestinationUserA { get; set; }
}

