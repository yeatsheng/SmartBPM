using System;
using Topco.DAL.Services.DB;
using Topco.WebUserControls.AutoComplete;

public partial class YZSoft_forms_CommonUILibrary_eform049_UcAtcInDeptno : BaseUserControl
{
    private readonly FRM049Service _srv;
    public readonly IDbService _dbSrv;

    public YZSoft_forms_CommonUILibrary_eform049_UcAtcInDeptno()
    {
        _dbSrv = new DbService();
        _srv = new FRM049Service(_dbSrv);
    }

    public string CoCode { get; set; }

    public override void DataBind()
    {
        base.DataBind();
        initControlData();
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        initControlData();

        foreach (AutoCompleteColumn column in atcNewDeptno.Columns)
        {
            column.Title = PageLangs.Get(string.Format("EForm049_NewDeptno_{0}", column.BaseFieldName), column.Title);
        }
    }

    private void initControlData()
    {
        var masterTable = "FRM049";
        atcNewDeptno.XDataBindText = atcNewDeptno.GetBPMBindingString(tableName: masterTable, colName: "NewDeptName");
        atcNewDeptno.XDataBindValue = atcNewDeptno.GetBPMBindingString(tableName: masterTable, colName: "NewDeptno");
        atcNewDeptno.DataSource = _srv.GetDeptnoDataTable(CoCode);
        atcNewDeptno.DataBind();
    }
}