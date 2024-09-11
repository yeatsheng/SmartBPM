using System;
using Topco.DAL.Services.DB;
using Topco.WebUserControls.AutoComplete;

public partial class YZSoft_forms_CommonUILibrary_eform014_UcAtcSelectEmp : BaseUserControl
{
    private readonly FRM014Service _srv;
    public readonly IDbService _dbSrv;

    public YZSoft_forms_CommonUILibrary_eform014_UcAtcSelectEmp()
    {
        _dbSrv = new DbService();
        _srv = new FRM014Service(_dbSrv);
    }

    public string CoCode { get; set; }
    public string DutyNo { get; set; }
    public string DutyScript { get; set; }

    public string jobTypeChangeVal { get; set; }
    

    public override void DataBind()
    {
        base.DataBind();
        initControlData();
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        initControlData();

        foreach (AutoCompleteColumn column in atcDutyNo.Columns)
        {
            column.Title = PageLangs.Get(string.Format("eform049_ChangeEmpno_{0}", column.BaseFieldName), column.Title);
        }
    }
    private void initControlData()
    {
        var masterTable = "FRM014";
        atcDutyNo.XDataBindText = atcDutyNo.GetBPMBindingString(tableName: masterTable, colName: "DutyNo");
        atcDutyNo.XDataBindValue = atcDutyNo.GetBPMBindingString(tableName: masterTable, colName: "DutyScript");
        //atcChangeEmpno.DataSource = _srv.BindEmployee(CoCode);
        atcDutyNo.DataSource = _srv.GetUseJobTypeToDutytype(LoginUser.CoCode, DutyNo);

        //ddlDutyNo.DataSource = srv.GetR2TYPE(LoginUser.CoCode);
        atcDutyNo.DataBind();
    }
    //private void initControlData()
    //{
    //    var masterTable = "FRM014";
    //    atcChangeEmpno.XDataBindText = atcChangeEmpno.GetBPMBindingString(tableName: masterTable, colName: "DutyNo");
    //    atcChangeEmpno.XDataBindValue = atcChangeEmpno.GetBPMBindingString(tableName: masterTable, colName: "DutyScript");
    //    //atcChangeEmpno.DataSource = _srv.BindEmployee(CoCode);
    //    atcChangeEmpno.DataSource = _srv.GetUseJobTypeToDutytype(LoginUser.CoCode, DutyNo);

    //    //ddlDutyNo.DataSource = srv.GetR2TYPE(LoginUser.CoCode);
    //    atcChangeEmpno.DataBind();
    //}
}