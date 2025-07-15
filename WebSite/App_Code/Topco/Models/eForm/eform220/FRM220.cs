using System;

public class FRM220
{
    public int TaskID { get; set; }
    public string CoCode { get; set; }
    public string FormInstID { get; set; }
    public string EmpCode { get; set; }
    public string EmpName { get; set; }
    public string EssNo { get; set; }
    public string FormName { get; set; }
    public string leave_begin_date { get; set; }
    public string leave_end_date { get; set; }
    public string remark { get; set; }
    public string DestinationUserA { get; set; }
    public string XUserA { get; set; }
}
public class CancelForm
{
    public string formType
    {
        get
        {
            switch (formName)
            {
                case "請假單":
                    return "004";
                case "加班單(多人多時段)":
                    return "009";
                case "出勤補登單":
                    return "008";
                default:
                    return "";
            }
        }
    }
    public string formName { get; set; }
    public string formInstID { get; set; }
    public string startDate { get; set; }
    public DateTime dtStartDate { get; set; }
    public string endDate { get; set; }
    public DateTime dtEndDate { get; set; }
    public string reason { get; set; }
}
public class DateRange
{
    public DateTime StartDate { get; set; }
    public DateTime EndDate { get; set; }
}
public class SetRevokeResultSchema
{
    public string ef_form_id { get; set; }
    public string ef_sheet_no { get; set; }
    public FRM220_D1 detail { get; set; }
}