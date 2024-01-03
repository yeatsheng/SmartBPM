	public class FRM169
	{
    public System.DateTime? AuditDate { get; set; }
    public string AuditPlace { get; set; }
    public string AuditEmpno { get; set; }
    public string AuditCoCode { get; set; }

    public string AuditDeptno { get; set; }
    public string AuditDeptName { get; set; }
    public string AuditEmpName { get; set; }
    public string AuditDeptEmpName { get; set; }
    public string Accompany { get; set; }
    public string AccompanyName { get; set; }
    public string SHAdmin { get; set; }
    public string SHAdminName { get; set; }
    public string FaultMemo { get; set; }
    public string FaultReason { get; set; }
    public string Corrective { get; set; }
    public string Prevent { get; set; }
    public System.DateTime? DueDate { get; set; }
    public string TrackConfirm { get; set; }
    public string TrackConfirmName { get; set; }
    public string CloseCase { get; set; }
    public string CloseCaseName { get; set; }
}
    public class FRM169_D1
    {
        public int TaskID { get; set; }
        public string CoCode { get; set; }
        public string FormInstID { get; set; }
        public int DocSeq { get; set; }
        public string Clause { get; set; }
        public string ClauseName { get; set; }
        public string TitleKey { get; set; }
        public string Content { get; set; }
        public string BpRoleID { get; set; }
    }
    public class FRM169_R1
    {
    public System.DateTime? StartDate { get; set; }
    public System.DateTime? EndDate { get; set; }
    public string Status { get; set; }
    public string Remark { get; set; }
    public string XUser { get; set; }
    public string XUserName { get; set; }
    public System.DateTime? XDateTime { get; set; }
    }
public class FRM169_R2
    {
        public string OrderNo { get; set; }
        public string Clause { get; set; }
        public string ClauseName { get; set; }
        public string TitleKey { get; set; }
        public string BpRoleID { get; set; }
}

