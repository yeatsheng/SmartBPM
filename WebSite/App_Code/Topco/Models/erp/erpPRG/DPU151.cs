public class DPU151
{
    public string COCODE { get; set; }
    public string REQ_SERINO { get; set; }
    public string DOC_TYPE { get; set; }
    public string DOC_NO { get; set; }
    public string TRANS_TYPE { get; set; }
    public string STATUS { get; set; }
    public string TCLOSE { get; set; }
    public decimal? PRTCNT { get; set; }
    public string DOC_DATE { get; set; }
    public string ADD_EMPNO { get; set; }
    public string ADD_DEPTNO { get; set; }
    public string REQ_EMPNO { get; set; }
    public string REQ_DEPTNO { get; set; }
    public string SIGN_EMPNO { get; set; }
    public string SIGN_DEPTNO { get; set; }
    public string DOC_DEPTNO { get; set; }
    public string PROJNO { get; set; }
    public string ADD_CAUSE { get; set; }
    public string PURCH_TYPE { get; set; }
    public string PU_TYPE { get; set; }
    public string TRADE_TYPE { get; set; }
    public string TRADE_MARK { get; set; }
    public string WHNO { get; set; }
    public string WHNO_MEMO { get; set; }
    public string SHIPPING { get; set; }
    public string DELIVERY_TYPE { get; set; }
    public string PAYM { get; set; }
    public string PAYM_MEMO { get; set; }
    public string CURR { get; set; }
    public decimal? EXRATE { get; set; }
    public string CUNO { get; set; }
    public string LST_CUNO { get; set; }
    public string LST_ADRSEQ { get; set; }
    public decimal? CURRAMT1 { get; set; }
    public decimal? AMT1 { get; set; }
    public string MEMO { get; set; }
    public string PAYMT1 { get; set; }
    public string PAYMT2 { get; set; }
    public string PAYMT3 { get; set; }
    public string PAYMT4 { get; set; }
    public string ATT_PIC { get; set; }
    public string ATT_COA { get; set; }
    public string COLOR_MEMO { get; set; }
    public string CODE_MEMO { get; set; }
    public string LABEL_MEMO { get; set; }
    public string PACK_MEMO { get; set; }
    public string CODE_TYPE { get; set; }
    public string DELETE_AUTO { get; set; }
    public string DELETE_NEW_NO { get; set; }
    public string DELETE_MEMO { get; set; }
    public string XUSER { get; set; }
    public string XDATE { get; set; }
    public string XTIME { get; set; }
    public string TRIANGLE_TRADE { get; set; }
    public string REQ_TYPE { get; set; }
    public string CONT_YN { get; set; }
    public string CONT_NO { get; set; }
    public string ASSET_YN { get; set; }
    public string CHECK_EMPNO { get; set; }
    public string CHECK_ADDR { get; set; }
    public string CHECK_TEL { get; set; }
    public string INV_EMPNO { get; set; }
    public string INV_ADDR { get; set; }
    public string INV_TEL { get; set; }
    public string SUNO { get; set; }
    public string DEST { get; set; }
    public string NO_PO_CAUSE { get; set; }
    public string COSIGNUSER { get; set; }
    public string TAXCODE { get; set; }
    public string PROJ_NAME { get; set; }
}


public class RPGPostModel
{
    public RPGPostModel()
    {
        DPU151 = new DPU151();
    }
    public DPU151 DPU151 { get; set; }
}