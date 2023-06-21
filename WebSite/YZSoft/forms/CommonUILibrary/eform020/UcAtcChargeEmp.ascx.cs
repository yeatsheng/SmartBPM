using System;
using Topco.DAL.Services.DB;
using Topco.WebUserControls.AutoComplete;

public partial class YZSoft_forms_CommonUILibrary_eform020_UcAtcChargeEmp : BaseUserControl
{
    private readonly FRM020Service _srv;
    public readonly IDbService _dbSrv;

    public YZSoft_forms_CommonUILibrary_eform020_UcAtcChargeEmp()
    {
        _dbSrv = new DbService();
        _srv = new FRM020Service(_dbSrv);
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

        foreach (AutoCompleteColumn column in atcChargeEmp.Columns)
        {
            column.Title = PageLangs.Get(string.Format("EForm020_NewDeptno_{0}", column.BaseFieldName), column.Title);
        }
    }

    private void initControlData()
    {
        var masterTable = "FRM020";
        atcChargeEmp.XDataBindText = atcChargeEmp.GetBPMBindingString(tableName: masterTable, colName: "");
        atcChargeEmp.XDataBindValue = atcChargeEmp.GetBPMBindingString(tableName: masterTable, colName: "");
        atcChargeEmp.DataSource = _srv.GetChargeEmp(LoginUser.CoCode, LoginUser.UserID);
        atcChargeEmp.DataBind();
    }
}