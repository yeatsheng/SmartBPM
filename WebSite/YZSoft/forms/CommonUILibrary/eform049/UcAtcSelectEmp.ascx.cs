using System;
using Topco.DAL.Services.DB;

public partial class YZSoft_forms_CommonUILibrary_eform049_UcAtcSelectEmp : System.Web.UI.UserControl
{
    private readonly FRM049Service _srv;
    public readonly IDbService _dbSrv;

    public YZSoft_forms_CommonUILibrary_eform049_UcAtcSelectEmp()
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
    }

    private void initControlData()
    {
        atcChangeEmpno.DataSource = _srv.BindEmployee(CoCode);
        atcChangeEmpno.DataBind();
    }
}