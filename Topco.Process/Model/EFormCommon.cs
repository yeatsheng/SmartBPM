namespace Topco.Process
{
    public class EFormCommon
    {
        public int TaskID { get; set; }
        public string Cocode { get; set; }
        public string FormInstID { get; set; }
        public string SysID { get; set; }
        public string Folio { get; set; }
        public string ApplyEmpNo { get; set; }
        public string ApplyEmpName { get; set; }
        public string ApplyDeptNO { get; set; }
        public string ApplyDeptName { get; set; }
        public string Priority { get; set; }
        public string Action { get; set; }
        public string Status { get; set; }
        public string SUser { get; set; }
        public string SUserName { get; set; }
        public string XUser { get; set; }
        public string XUserName { get; set; }
        public string Formid
        {
            get
            {
                var splits = FormInstID.Split('.');
                if (SysID == "eForm" && splits.Length == 4)
                {
                    return splits[1];
                }

                return string.Empty;
            }
        }
    }
}
