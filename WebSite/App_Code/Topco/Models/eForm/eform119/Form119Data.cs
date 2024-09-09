using System.Collections.Generic;
/// <summary>
/// Form119Data 的摘要描述
/// </summary>
public class Form119Data : BaseFormData
{
    public FRM119 FRM119 { get; set; }
    public List<FRM119_D1> FRM119_D1 { get; set; }
    public List<FRM119_D2> FRM119_D2 { get; set; }
    public List<FRM119_D3> FRM119_D3 { get; set; }
    public FRM119_D3ContactEmpList FRM119_D3ContactEmpList { get; set; }


}