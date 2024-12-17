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
    }

    private void initControlData()
    {
        atcReceriverUser.DataSource = _srv.GetPointSendUser();
        atcReceriverUser.DataBind();
    }
}