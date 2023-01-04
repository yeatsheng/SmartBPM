using System;
using Topco.DAL.Services.DB;
using Topco.WebUserControls.AutoComplete;

public partial class YZSoft_forms_CommonUILibrary_eform112_UcAtcSelectEmp : BaseUserControl
{
    private readonly FRM112Service _srv;
    public readonly IDbService _dbSrv;

    public YZSoft_forms_CommonUILibrary_eform112_UcAtcSelectEmp()
    {
        _dbSrv = new DbService();
        _srv = new FRM112Service(_dbSrv);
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

        foreach (AutoCompleteColumn column in atcChangeEmpno.Columns)
        {
            column.Title = PageLangs.Get(string.Format("eform112_ChangeEmpno_{0}", column.BaseFieldName), column.Title);
        }
    }

    private void initControlData()
    {
        var masterTable = "FRM112";
        atcChangeEmpno.XDataBindText = atcChangeEmpno.GetBPMBindingString(tableName: masterTable, colName: "ChangeEmpName");
        atcChangeEmpno.XDataBindValue = atcChangeEmpno.GetBPMBindingString(tableName: masterTable, colName: "ChangeEmpno");
        atcChangeEmpno.DataSource = _srv.BindEmployee(CoCode);
        //atcChangeEmpno.DataSource = _srv.GetFrom();
        atcChangeEmpno.DataBind();
    }
}