	public class FRM116
	{
		public int TaskID { get; set; }
		public string CoCode { get; set; }
		public string FormInstID { get; set; }
		public string QuitUser { get; set; }

        public string QuitUserName { get; set; }
        public string QuitUserLeader { get; set; }
        public string QuitUserLeaderName { get; set; }
        public string PointSendUser { get; set; }
        public string PointSendUserName { get; set; }
        public string iseMail { get; set; }
        public string DestinationUserD { get; set; }
}

public class FRM116_D1
{
    public int TaskID { get; set; }
    public string CoCode { get; set; }
    public string FormInstID { get; set; }
    public string DocSeq { get; set; }
    public string Asno { get; set; }
    public string Asdesc { get; set; }
    public string Coabbv { get; set; }
    public string Keepdeptnon { get; set; }
    public string Keepusern { get; set; }
    public string Storage { get; set; }
    public string Receriver { get; set; }
    public string ReceriverName { get; set; }
}

public class FRM116_Computer
{
    public string empno { get; set; }
    public string empnamec { get; set; }
}
public class FRM116_LeaveDate
{
    public string LeaveDate { get; set; }
}
