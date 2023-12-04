using System;
using Topco.DAL.Services.DB;
using Topco.WebUserControls.AutoComplete;

public partial class YZSoft_forms_CommonUILibrary_eform022_UcAtcAsNo : BaseUserControl
{
    private readonly FRM022Service _srv;
    public readonly IDbService _dbSrv;

    public YZSoft_forms_CommonUILibrary_eform022_UcAtcAsNo()
    {
        _dbSrv = new DbService();
        _srv = new FRM022Service(_dbSrv);
    }

    public string CoCode { get; set; }

    public override void DataBind()
    {
        initControlData();
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        initControlData();

        foreach (AutoCompleteColumn column in atcAsNo.Columns)
        {
            column.Title = PageLangs.Get(string.Format("eform022_atcAsNo_{0}", column.BaseFieldName), column.Title);
        }
    }

    private void initControlData()
    {
        BizDCD bizDCD = new BizDCD();
        string msg = "";
        if (bizDCD.GetTT_CocodeScope(CoCode))
        {
            //資產資料已上TT公司別： J07,J10,J17,J19,L,H,H01
            atcAsNo.DataSource = _srv.GetAsNoByTT(CoCode,out msg);
        }
        else
        {
            //atcAsNo.DataSource = _srv.GetAsNoByTT("J07", out msg);//測試
            atcAsNo.DataSource = _srv.GetAsNo(CoCode);
        }
        atcAsNo.DataBind();
    }
}