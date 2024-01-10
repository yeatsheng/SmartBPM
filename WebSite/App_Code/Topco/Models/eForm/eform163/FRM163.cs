public class FRM163
{
    public int TaskID { get; set; }
    public string CoCode { get; set; }
    public string FormInstID { get; set; }
    public string Topic { get; set; }
    public string Context { get; set; }
    public string LegalIPR { get; set; }
    public string IPR_ID { get; set; }
    public string DestinationUserA { get; set; }
    public string DestinationUserH { get; set; }
    public string XUserA { get; set; }
    public string XUserH { get; set; }
}
public class FRM163_D1
{
    public int TaskID { get; set; }
    public string CoCode { get; set; }
    public string FormInstID { get; set; }
    public string DocSeq { get; set; }
    public string TM_NationID { get; set; }
    public string TM_NationName { get; set; }
    public string TM_Name { get; set; }
    public string TM_Color { get; set; }
    public string TM_Products { get; set; }
    public string TM_LogoFileID { get; set; }
    public string TM_LogoName { get; set; }
}


public class FRM163_NationName
{
    public string SID { get; set; }
    public string NationName { get; set; }
}