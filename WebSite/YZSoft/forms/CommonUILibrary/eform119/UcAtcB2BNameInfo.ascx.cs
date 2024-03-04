using System;
using Topco.DAL.Services.DB;
using Topco.WebUserControls.AutoComplete;

public partial class YZSoft_forms_CommonUILibrary_eform119_UcAtcB2BNameInfo : BaseUserControl
{
    private readonly FRM119Service _srv;
    public readonly IDbService _dbSrv;

    public YZSoft_forms_CommonUILibrary_eform119_UcAtcB2BNameInfo()
    {
        _dbSrv = new DbService();
        _srv = new FRM119Service(_dbSrv);
    }

    public string CoCode { get; set; }

    public override void DataBind()
    {
        initControlData();
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        initControlData();

        foreach (AutoCompleteColumn column in atcB2BNameInfo.Columns)
        {
            column.Title = PageLangs.Get(string.Format("eform119_atcB2BNameInfo_{0}", column.BaseFieldName), column.Title);
        }
    }

    private void initControlData()
    {
        atcB2BNameInfo.DataSource = _srv.GetB2BNameInfo(CoCode);
        atcB2BNameInfo.DataBind();
    }
}