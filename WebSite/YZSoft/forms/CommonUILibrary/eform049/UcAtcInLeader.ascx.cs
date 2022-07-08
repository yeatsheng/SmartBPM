using System;
using Topco.DAL.Services.DB;
using Topco.WebUserControls.AutoComplete;

public partial class YZSoft_forms_CommonUILibrary_eform049_UcAtcInLeader : BaseUserControl
{
    private readonly FRM049Service _srv;
    public readonly IDbService _dbSrv;

    public YZSoft_forms_CommonUILibrary_eform049_UcAtcInLeader()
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

        foreach (AutoCompleteColumn column in atcNewLeaderEmpno.Columns)
        {
            column.Title = PageLangs.Get(string.Format("EForm049_NewLeaderEmpno_{0}", column.BaseFieldName), column.Title);
        }
    }

    private void initControlData()
    {
        var masterTable = "FRM049";
        atcNewLeaderEmpno.XDataBindText = atcNewLeaderEmpno.GetBPMBindingString(tableName: masterTable, colName: "NewLeaderEmpName");
        atcNewLeaderEmpno.XDataBindValue = atcNewLeaderEmpno.GetBPMBindingString(tableName: masterTable, colName: "NewLeaderEmpno");
        atcNewLeaderEmpno.DataSource = _srv.GetLeaderDataTable(CoCode);
        atcNewLeaderEmpno.DataBind();
    }
}