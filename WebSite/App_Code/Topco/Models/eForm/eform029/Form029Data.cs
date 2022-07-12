using System.Collections.Generic;
/// <summary>
/// Form029Data 的摘要描述
/// </summary>
public class Form029Data : BaseFormData
{
    public FRM029 FRM029 { get; set; }
}

public class UsagersInfo
{
    public string EmpNo { get; set; }
    public string EmpName { get; set; }
}

public class SetupUsagersInfo
{
    public string AmsId { get; set; }
    public string AmsName { get; set; }
    public List<UsagersInfo> Usagers { get; set; }
}