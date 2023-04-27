using System;
using Topco.DAL.Services.DB;
using Topco.WebUserControls.AutoComplete;

public partial class YZSoft_forms_CommonUILibrary_eform036_UcAtcDocType : BaseUserControl
{
    private readonly FRM036Service _srv;
    public readonly IDbService _dbSrv;

    public YZSoft_forms_CommonUILibrary_eform036_UcAtcDocType()
    {
        _dbSrv = new DbService();
        _srv = new FRM036Service(_dbSrv);
    }

    public string CoCode { get; set; }
    public string Empno { get; set; }
    public string DocType { get; set; }

    public override void DataBind()
    {
        base.DataBind();
        initControlData();
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        initControlData();

        foreach (AutoCompleteColumn column in atcDocType.Columns)
        {
            column.Title = PageLangs.Get(string.Format("eform036_DocType_{0}", column.BaseFieldName), column.Title);
        }
    }

    private void initControlData()
    {
        var masterTable = "FRM036";
        atcDocType.XDataBindText = atcDocType.GetBPMBindingString(tableName: masterTable, colName: "ChangeEmpName");
        atcDocType.XDataBindValue = atcDocType.GetBPMBindingString(tableName: masterTable, colName: "ChangeEmpno");
        atcDocType.DataSource = _srv.GetDocType(CoCode,Empno,DocType);
        atcDocType.DataBind();
    }
}