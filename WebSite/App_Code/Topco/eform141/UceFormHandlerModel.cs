using System.Collections.Generic;

/// <summary>
/// UnitModel 的摘要描述
/// </summary>
public class UceFormHandlerModel
{
    public string Unit { get; set; }
    public string Text { get; set; }
    public bool NoCheckBox { get; set; }
    public string TrId { get { return "tr" + Unit; } }
    public string ColName { get { return "IsPassedTo" + Unit; } }
    public string XDataBind { get; set; }
    public IEnumerable<UcDynamicControlModel> D1Source { get; set; }
}