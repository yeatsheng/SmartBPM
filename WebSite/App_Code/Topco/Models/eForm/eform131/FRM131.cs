using System;

public class FRM131
	{
    public int TaskID { get; set; }
	public string CoCode { get; set; }
	public string FormInstID { get; set; }
    public string ClassType { get; set; }
    public string ClassTypeDesc { get; set; }
    public string ClassAttribute { get; set; }
    public string ClassName { get; set; }
    public string SClassDate { get; set; }
    public string EClassDate { get; set; }
    public string SClassTime { get; set; }
    public string EClassTime { get; set; }
    public string Teacher { get; set; }
    public string Unit { get; set; }
    public string Area { get; set; }
    public string AreaDesc { get; set; }   
    public string ClassTime { get; set; }
    public string Score { get; set; }
    public string ClassAmt { get; set; }
    public string Subsidy { get; set; }
    public string TotalEmpno { get; set; }
    public string QuitScript { get; set; }
    public string BackDateFirst { get; set; }
    public string BackDateSecond { get; set; }
    public string BackPercentageFirst { get; set; }
    public string BackPercentageSecond { get; set; }
    public string FormName { get; set; }
    public string FormUrl { get; set; }
    public string FormID { get; set; }
    
        public string FRM130ApplyDate { get; set; }
    public string FrmUpdateDate { get; set; }
}
public class FRM131_TrainUser
{
    public string TrainEmpno { get; set; }
    public string TrainEmpname { get; set; }
    public string TrainDeptno { get; set; }
    public string TrainDeptname { get; set; }
}
public class FRM131_Form
{
    public string name { get; set; }
    public string value { get; set; }
    public string FormName { get; set; }
    public string FormUrl { get; set; }
    //public string FRM130ApplyDate { get; set; }
    //public DateTime? FRM130ApplyDate { get; set; }
    public DateTime? FRM130ApplyDate { get; set; }
}

