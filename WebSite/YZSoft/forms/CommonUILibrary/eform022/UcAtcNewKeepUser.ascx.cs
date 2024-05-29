using System;
using System.Data;
using Topco.DAL.Services.DB;
using Topco.WebUserControls.AutoComplete;

public partial class YZSoft_forms_CommonUILibrary_eform022_UcAtcNewKeepUser : BaseUserControl
{
    private readonly FRM022Service _srv;
    public readonly IDbService _dbSrv;

    public YZSoft_forms_CommonUILibrary_eform022_UcAtcNewKeepUser()
    {
        _dbSrv = new DbService();
        _srv = new FRM022Service(_dbSrv);
    }

    public string CoCode { get; set; }

    public override void DataBind()
    {
        initControlData();
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        initControlData();

        foreach (AutoCompleteColumn column in atcNewKeepUser.Columns)
        {
            column.Title = PageLangs.Get(string.Format("eform022_atcNewKeepUser_{0}", column.BaseFieldName), column.Title);
        }
    }

    private void initControlData()
    {
        atcNewKeepUser.DataSource = _srv.GetNewKeepUser();
        atcNewKeepUser.DataBind();
    }
}