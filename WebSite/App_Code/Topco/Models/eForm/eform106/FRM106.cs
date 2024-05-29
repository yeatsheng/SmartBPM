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
    /// </summary>
    public string DestinationUserA { get; set; }

    /// <summary>
    /// 階層主管關卡所有簽核人，工號以分號間隔開，ex:02042;xxxx
    /// </summary>
    public string DestinationUserL { get; set; }

    /// <summary>
    /// 會簽人員(A)關卡當下簽核人員工號
    /// </summary>
    public string XUserA { get; set; }

    /// <summary>
    /// 階層主管(L)關卡當下簽核人員工號
    /// </summary>
    public string XUserL { get; set; }

    /// <summary>
    /// 接案人關卡上一簽核人
    /// </summary>
    public string XUserF { get; set; }

}
