/// <summary>
/// 合約撰擬及審閱單
/// </summary>
public class FRM106
{
    public int TaskID { get; set; }
    public string CoCode { get; set; }
    public string FormInstID { get; set; }
    public string SalesmanEmpNo { get; set; }
    public string SalesmanEmpName { get; set; }
    public string SalesmanDeptNo { get; set; }
    public string SalesmanDeptABBV { get; set; }
    
    public string ContractName { get; set; }
    
        public string CaseNumber { get; set; }
    public string LegalEmpNo { get; set; }
    public string LegalEmpName { get; set; }
    public string ContractCode { get; set; }
    public string hfContractCode { get; set; }

    
    public string ContractUseTimes { get; set; }
    public string ContractTypeId { get; set; }
    public string ContractRequirementId { get; set; }

    public string AfterInsertContractCode { get; set; }
    /// <summary>
    /// 會簽人員關卡所有簽核人，工號以分號間隔開，ex:02042;xxxx




}
