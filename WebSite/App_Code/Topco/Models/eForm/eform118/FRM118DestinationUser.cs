using System.Collections.Generic;
/// <summary>
/// FRM118DestinationUser 的摘要描述
/// </summary>
public class FRM118DestinationUser
{
    public string DestinationUserB { get; set; }
    public string DestinationUserA { get; set; }
    public List<FRM118_R2_D1> FRM118_R2_D1 { get; set; }
    public FRM118_R1 FRM118_R1 { get; set; }
    public FRM118_R2 FRM118_R2 { get; set; }

}