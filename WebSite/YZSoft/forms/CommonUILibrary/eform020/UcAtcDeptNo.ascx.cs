using System;
using Topco.DAL.Services.DB;
using Topco.WebUserControls.AutoComplete;

public partial class YZSoft_forms_CommonUILibrary_eform020_UcAtcDeptNo : BaseUserControl
{
    private readonly FRM020Service _srv;
    public readonly IDbService _dbSrv;

    public YZSoft_forms_CommonUILibrary_eform020_UcAtcDeptNo()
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

        foreach (AutoCompleteColumn column in atcDept.Columns)
        {
            column.Title = PageLangs.Get(string.Format("EForm020_NewDeptno_{0}", column.BaseFieldName), column.Title);
        }
    }

    private void initControlData()
    {
        var masterTable = "FRM020";
        atcDept.XDataBindText = atcDept.GetBPMBindingString(tableName: masterTable, colName: "deptabbv");
        atcDept.XDataBindValue = atcDept.GetBPMBindingString(tableName: masterTable, colName: "deptno");
        atcDept.DataSource = _srv.GetDeptData(LoginUser.CoCode);
        atcDept.DataBind();
    }
}