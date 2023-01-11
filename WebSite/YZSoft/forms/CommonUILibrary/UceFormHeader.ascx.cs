using System;

public partial class YZSoft_forms_CommonUILibrary_UceFormHeader : BaseUserControl
{
    private const string BindTable = "APP_EFORM_COMMON";

    public string FormName { get; set; }
    public string CoCode { get; set; }
    public string CommonAPIURL
    {
        get
        {
            return _config.GetSetting("CommonAPI");
        }
    }

    public YZSoft_forms_CommonUILibrary_UceFormHeader()
    {

    }
    protected void Page_Load(object sender, EventArgs e)
    {
        var cocode = LoginUser.CoCode ?? "A";
        if (!string.IsNullOrEmpty(CoCode)) cocode = CoCode;

        lblFolio.Text = FormName;
        hidFolio.Text = FormName;

        hidFolio.XDataBind = hidFolio.GetBPMBindingString(BindTable);
        hidCoCode.XDataBind = hidCoCode.GetBPMBindingString(BindTable);
    }
}