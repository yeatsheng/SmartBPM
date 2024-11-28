/// <summary>
/// EmpInfoModel 的摘要描述
/// </summary>
public class EmpInfoModel : DCD003
{
    public string DEPTNAMEC { get; set; }
    public string DEPTNAMEE { get; set; }
    public string TELEPHONE { get; set; }
    public string LOCAL_CURRENCY { get; set; }

    public string EMPNAMEE_WITH_EMPNO
    {
        get
        {
            return string.Format("{0} {1}", EMPNO, EMPNAMEE);
        }
    }
    public string EMPNAMEC_WITH_EMPNO
    {
        get
        {
            return string.Format("{0} {1}", EMPNO, EMPNAMEC);
        }
    }
    public string DEPTNAMEC_WITH_DEPTNO
    {
        get
        {
            return string.Format("{0} {1}", DEPTNO, DEPTNAMEC);
        }
    }
    public string DEPTNAMEE_WITH_DEPTNO
    {
        get
        {
            return string.Format("{0} {1}", DEPTNO, DEPTNAMEE);
        }
    }
}