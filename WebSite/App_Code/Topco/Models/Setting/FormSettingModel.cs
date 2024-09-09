/// <summary>
/// FormSettingModel 的摘要描述
/// </summary>
public class FormSettingModel
{
    private bool isShowPracticeDept = true;
    private bool isHintByPracticeCoCode = false;

    public string ProcessName { get; set; }
    /// <summary>
    /// 是否改顯示服務部門資訊
    /// </summary>
    public bool IsShowPracticeDept
    {
        get { return isShowPracticeDept; }
        set { isShowPracticeDept = value; }
    }
    /// <summary>
    /// 當服務部門公司與當前公司別不同時，是否出現提示訊息
    /// </summary>
    public bool IsHintByPracticeCoCode
    {
        get { return isHintByPracticeCoCode; }
        set { isHintByPracticeCoCode = value; }
    }
    /// <summary>
    /// 表單設定是否允許顯示上呈按鈕
    /// </summary>
    public bool IsShowReportTo { get; set; }
}