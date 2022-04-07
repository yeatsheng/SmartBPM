using System;

public partial class YZSoft_forms_CommonUILibrary_UceFormHeader : BaseUserControl
{
    private const string BindDB = "BPMFORMDBConnString";
    private const string BindTable = "APP_EFORM_COMMON";

    public string FormName { get; set; }
    public string CoCode { get; set; }

    public YZSoft_forms_CommonUILibrary_UceFormHeader()
    {

    }
    protected void Page_Load(object sender, EventArgs e)
    {
        var cocode = _tamSrv.LoginUser.CoCode ?? "A";
        if (!string.IsNullOrEmpty(CoCode)) cocode = CoCode;

        lblFolio.Text = FormName;
        hidFolio.Text = FormName;
        //imgLogo.Src = string.Format("../../images/eform/form_logo_{0}.gif", cocode.ToLower());

        hidFolio.XDataBind = hidFolio.GetBPMBindingString(BindDB, BindTable);
        hidCoCode.XDataBind = hidCoCode.GetBPMBindingString(BindDB, BindTable);
    }
}