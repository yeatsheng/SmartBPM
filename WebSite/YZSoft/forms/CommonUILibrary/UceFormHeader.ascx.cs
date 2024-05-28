using System;
using Topco.Utility.Services;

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
        _logSrv.Log(LogLevel.Information, string.Format("開始 Page_Load:{0} {1}", ControlName, tid));
        var cocode = LoginUser.CoCode ?? "A";
        if (!string.IsNullOrEmpty(CoCode)) cocode = CoCode;

        lblFolio.Text = FormName;
        hidFolio.Text = FormName;

        hidFolio.XDataBind = hidFolio.GetBPMBindingString(BindTable);
        hidCoCode.XDataBind = hidCoCode.GetBPMBindingString(BindTable);
        _logSrv.Log(LogLevel.Information, string.Format("結束 Page_Load:{0} {1}", ControlName, tid));
    }
}