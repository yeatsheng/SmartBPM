using System;

public partial class YZSoft_forms_CommonUILibrary_UceFormHeader : BaseUserControl
{
    public string FormName { get; set; }

    public YZSoft_forms_CommonUILibrary_UceFormHeader()
    {

    }
    protected void Page_Load(object sender, EventArgs e)
    {
        var cocode = _tamSrv.LoginUser.CoCode ?? "A";

        lblFormName.Text = FormName;
        imgLogo.Src = string.Format("../images/eform/form_logo_{0}.gif", cocode.ToLower());

    }
}