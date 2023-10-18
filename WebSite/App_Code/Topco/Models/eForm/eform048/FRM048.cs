	public class FRM048
	{
		public int TaskID { get; set; }
		public string CoCode { get; set; }
		public string FormInstID { get; set; }

		public string Obj_no { get; set; }
        public string Obj_year { get; set; }
        public string Obj_ver { get; set; }
      

}
public class FRM048_D1
{
    public string Cocode { get; set; }
    public string FormInstId { get; set; }
    public int Doc_seq { get; set; }
    public string Face { get; set; }
    public string Obj_des { get; set; }
    public string KPI_no { get; set; }
    public string KPI_des { get; set; }
    public string obj_type { get; set; }
    public string cal_type { get; set; }
    public int s_weight { get; set; }
    public string standa_a { get; set; }
    public string standa_b { get; set; }
    public string standa_c { get; set; }
    public string plan_memo { get; set; }
    public string self_score { get; set; }
    public string manager_score { get; set; }
    public string self_memo { get; set; }
    public string manager_memo { get; set; }
}

public class FRM048_D2
{
    public string Cocode { get; set; }
    public string FormInstId { get; set; }
    public string Doc_seq { get; set; }
    public string Supervisor { get; set; }
    public string Super_name { get; set; }
    public string Obj_score { get; set; }
    public string Obj_class { get; set; }
    public string Obj_Comment { get; set; }
    public string XDatetime { get; set; }
}

