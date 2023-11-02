using System.Collections.Generic;
/// <summary>
/// Form022Data 的摘要描述
/// </summary>
public class Form022Data : BaseFormData
{
    public FRM022 FRM022 { get; set; }
    public List<FRM022_D1> FRM022_D1 { get; set; }
    public List<FRM022_D2> FRM022_D2 { get; set; }
    public List<FRM022_D3> FRM022_D3 { get; set; }
    public FRM022_D3ContactEmpList FRM022_D3ContactEmpList { get; set; }


}