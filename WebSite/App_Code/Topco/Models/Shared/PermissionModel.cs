/// <summary>
/// 表單權限
/// </summary>
public class PermissionModel
{
    /// <summary>
    /// 是否可以複製文字(鎖右鍵)
    /// </summary>
    public string AllowCopy { get; set; }
    /// <summary>
    /// 是否可以列印畫面
    /// </summary>
    public string AllowPrint { get; set; }
    /// <summary>
    /// 是否可以下載表單附件
    /// </summary>
    public string AllowReadFiles { get; set; }
    /// <summary>
    /// 是否可以開啟附加表單
    /// </summary>
    public string AllowReadForm { get; set; }
}

public class PermissionQueryModel
{
    /// <summary>
    /// 公司別
    /// </summary>
    public string CoCode { get; set; }
    /// <summary>
    /// 表單單號
    /// </summary>
    public string Formid { get; set; }
    /// <summary>
    /// 部門
    /// </summary>
    public string Detpno { get; set; }
    /// <summary>
    /// 工號
    /// </summary>
    public string Empno { get; set; }
    /// <summary>
    /// 指定表單的公司別
    /// </summary>
    public string AssignFormCoCode { get; set; }
    /// <summary>
    /// 指定表單的編號
    /// </summary>
    public string AssignFormInstID { get; set; }
}