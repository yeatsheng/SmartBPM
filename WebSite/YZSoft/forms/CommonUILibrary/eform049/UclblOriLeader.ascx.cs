using System;
using Topco.DAL.Services.DB;

public partial class YZSoft_forms_CommonUILibrary_eform049_UclblOriLeader : System.Web.UI.UserControl
{
    private readonly FRM049Service _srv;
    public readonly IDbService _dbSrv;

    public YZSoft_forms_CommonUILibrary_eform049_UclblOriLeader()
    {
        _dbSrv = new DbService();
        _srv = new FRM049Service(_dbSrv);
    }

    public string CoCode { get; set; }
    public string EmpNo { get; set; }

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
        var UserInfo_dt = _srv.BindEmployee(CoCode, EmpNo);
        lblOriLeader.Text = _srv.GetEmpName(UserInfo_dt.Rows[0]["COCODE"].ToString(), UserInfo_dt.Rows[0]["LEADER"].ToString());
    }
}