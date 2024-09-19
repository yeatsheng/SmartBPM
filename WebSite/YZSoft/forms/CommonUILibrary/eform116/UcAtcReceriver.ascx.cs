using System;
using Topco.DAL.Services.DB;
using Topco.WebUserControls.AutoComplete;

public partial class YZSoft_forms_CommonUILibrary_eform116_UcAtcReceriver : BaseUserControl
{
    private readonly FRM116Service _srv;
    public readonly IDbService _dbSrv;

    public YZSoft_forms_CommonUILibrary_eform116_UcAtcReceriver()
    {
        _dbSrv = new DbService();
        _srv = new FRM116Service(_dbSrv);
    }

    public string CoCode { get; set; }

    public override void DataBind()
    {
        initControlData();
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        initControlData();

        //foreach (AutoCompleteColumn column in atcReceriver.Columns)
        //{
        //    column.Title = PageLangs.Get(string.Format("eform116_Receriver_{0}", column.BaseFieldName), column.Title);
        //}
    }

    private void initControlData()
    {
        //var masterTable = "FRM116";
        //atcReceriver.XDataBindText = atcReceriver.GetBPMBindingString(tableName: masterTable, colName: "ReceriverName");
        //atcReceriver.XDataBindValue = atcReceriver.GetBPMBindingString(tableName: masterTable, colName: "Receriver");
        atcReceriver.DataSource = _srv.GetPointSendUser();
        atcReceriver.DataBind();
    }
}