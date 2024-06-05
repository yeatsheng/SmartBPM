/// <summary>
/// PRGDetailModel 的摘要描述
/// </summary>
public class PRGDetailModel
{
    public string DOC_SEQ { get; set; }
    public string ITEMNO { get; set; }
    public string ABBV_E { get; set; }
    public string ABBV_C { get; set; }
    public string QTY { get; set; }
    public string QTY1 { get; set; }
    public string MEMO1 { get; set; }
    public string MEMO2 { get; set; }
    public string CURRAMT1 { get; set; }
    public string CUST_PONO { get; set; }
    public string PD_DATE { get; set; }
    public string CURRPRICE1 { get; set; }
    public string EXUNIT { get; set; }
    public string ITEM_STOCK_QTY { get; set; }
    public string ABBV { get; set; }
    public string SUNO_MEMO { get; set; }
    public string TrClass
    {
        get
        {
            var number = DOC_SEQ.ToInt();
            if (number % 2 == 0) return "bg-yellow";

            return string.Empty;
        }
    }
}
