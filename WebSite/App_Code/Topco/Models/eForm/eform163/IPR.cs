public class Nation
{
    public string SID { get; set; }
    public string NationName { get; set; }
}
public class IPR_Main
{
    public string CoCode { get; set; }
    public string Category { get; set; }
    public string IPR_ID { get; set; }
    public string FormInstID { get; set; }
    public string SUser { get; set; }
    public string SUserName { get; set; }
    public string XUser { get; set; }
    public string XUserName { get; set; }
    public string XStatus { get; set; }
    public string NationName { get; set; }
    public string PT_Name { get; set; }
    public string PT_Inventor { get; set; }
    public string PT_Owner { get; set; }

}
public class IPR_File
{
    public string CoCode { get; set; }
    public string XUser { get; set; }
    public string XUserName { get; set; }
    public string Category { get; set; }
    public string FileTypeName { get; set; }
    public string IPR_ID { get; set; }
    public string FileName { get; set; }
}
public class IPR_Form
{
    public string CoCode { get; set; }
    public string Category { get; set; }
    public string XUser { get; set; }
    public string XUserName { get; set; }
    public int XStatus { get; set; }
    public string FormID { get; set; }
    public string FormInstID { get; set; }
    public string IPR_ID { get; set; }

}