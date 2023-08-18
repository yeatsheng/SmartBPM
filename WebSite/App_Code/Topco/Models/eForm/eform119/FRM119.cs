public class FRM119
{
    public int TaskID { get; set; }
    public string CoCode { get; set; }
    public string FormInstID { get; set; }
    public string DestinationUserA { get; set; }

    /// <summary>
    ///取得B2B帳號資訊SQL語法
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    /// <summary>
    public string cocode { get; set; }
    ///取得窗口申請執行之作業範圍
    /// </summary>
    /// <param name="workscopeid"></param>
    /// <param name="eformid"></param>
    /// <returns></returns>
    /// <summary>
    public string workscopeid { get; set; }
    public string eformid { get; set; }
    ///判斷是否已有核准人員SQL語法
    /// </summary>
    /// <param name="b2bUrl"></param>
    /// <param name="accountName"></param>
    /// <param name="subAccountName"></param>
    /// <param name="permitCoCode"></param>
    /// <param name="permitDeptNo"></param>
    /// <param name="permitEmpNo"></param>
    /// <returns></returns>
    public string b2bUrl { get; set; }
    public string accountName { get; set; }
    public string subAccountName { get; set; }
    public string permitCoCode { get; set; }
    public string permitDeptNo { get; set; }
    public string permitEmpNo { get; set; }
    public string Url { get; set; }
    public string Account { get; set; }
    public string SubAccount { get; set; }

}

