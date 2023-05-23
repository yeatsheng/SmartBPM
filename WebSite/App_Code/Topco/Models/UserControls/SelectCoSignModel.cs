using System.ServiceModel.PeerResolvers;

public class CoSignSettingModel
{
    public string EmpNoExclude { get; set; }
    public string EmpNoInclude { get; set; }
}

public class CoSignEmpModel
{
    public string empno { get; set; }
    public string empnamec { get; set; }
    public string empnamee { get; set; }
}

public class CoSignDialogSelectModel
{
    /// <summary>
    /// 員工工號
    /// </summary>
    public string EmpNo { get; set; }
    /// <summary>
    /// 選項顯示文字
    /// </summary>
    public string DisplayText { get; set; }
    /// <summary>
    /// 員工姓名
    /// </summary>
    public string EmpName { get; set; }
}