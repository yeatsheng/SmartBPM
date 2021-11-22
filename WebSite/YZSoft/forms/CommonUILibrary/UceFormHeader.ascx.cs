using System;
using Topco.Utility.Service.Authentication;

public partial class YZSoft_forms_CommonUILibrary_UceFormHeader : System.Web.UI.UserControl
{
    private readonly ITAMService _tamSrv;

    public string FormName { get; set; }

    public YZSoft_forms_CommonUILibrary_UceFormHeader()
    {
        _tamSrv = new TAMService(Context);
    }
    protected void Page_Load(object sender, EventArgs e)
    {
        var cocode = _tamSrv.CoCode ?? "A";

        lblFormName.Text = FormName;
        imgLogo.Src = string.Format("../images/eform/form_logo_{0}.gif", cocode.ToLower());

    }
}