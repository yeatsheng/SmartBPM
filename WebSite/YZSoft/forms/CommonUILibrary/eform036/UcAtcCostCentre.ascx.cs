using System;
using Topco.DAL.Services.DB;
using Topco.WebUserControls.AutoComplete;

public partial class YZSoft_forms_CommonUILibrary_eform036_UcAtcCostCentre : BaseUserControl
{
    private readonly FRM036Service _srv;
    public readonly IDbService _dbSrv;

    public YZSoft_forms_CommonUILibrary_eform036_UcAtcCostCentre()
    {
        _dbSrv = new DbService();
        _srv = new FRM036Service(_dbSrv);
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

        foreach (AutoCompleteColumn column in atcCostCentre.Columns)
        {
            column.Title = PageLangs.Get(string.Format("eform036_CostCentre_{0}", column.BaseFieldName), column.Title);
        }
    }

    private void initControlData()
    {
        var masterTable = "FRM036";
        atcCostCentre.XDataBindText = atcCostCentre.GetBPMBindingString(tableName: masterTable, colName: "DEPTABBV");
        atcCostCentre.XDataBindValue = atcCostCentre.GetBPMBindingString(tableName: masterTable, colName: "DEPTNO");
        atcCostCentre.DataSource = _srv.GetCostCentre(CoCode);
        atcCostCentre.DataBind();
    }
}