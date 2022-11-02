public class FRM207
{
    public int TaskID { get; set; }
    public string CoCode { get; set; }
    public string FormInstID { get; set; }
    public string Year { get; set; }
    public string Month { get; set; }
    public string DeptNo { get; set; }
    public string DeptName { get; set; }
    public string LeaderNo { get; set; }
    public string LeaderName { get; set; }
}

public class DeptBudgetInfo
{
    public string YM { get; set; }
    public decimal RevBG { get; set; }
    public decimal ProfitBG { get; set; }
    public decimal ExpBudget { get; set; }
}
public class FCT_ORG
{
    public string CoCode { get; set; }
    public string CoName { get; set; }
    public string GroupNo { get; set; }
    public string GroupName { get; set; }
    public string DivNo { get; set; }
    public string DivName { get; set; }
    public string DeptNo { get; set; }
    public string DeptName { get; set; }
    public string DeptAbbv { get; set; }
}