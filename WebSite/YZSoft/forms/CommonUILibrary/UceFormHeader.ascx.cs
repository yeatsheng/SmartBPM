using System;
using System.Text;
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

        imgLogo.Attributes.Add("src", string.Format("{0}{1}SharedFile?Type=logo/eform&FileId={2}.gif",
            _config.GetSetting("PreSiteURL"),
            _config.GetSetting("CommonAPI"),
            cocode.ToUpper()
        ));

        RegisterClientScript();

        _logSrv.Log(LogLevel.Information, string.Format("結束 Page_Load:{0} {1}", ControlName, tid));
    }
    /// <summary>
    /// 註冊前端所需JS
    /// </summary>
    private void RegisterClientScript()
    {
        var js = string.Empty;

        #region init js
        js += @"<script type=""text/javascript"">";
        js += "UceFormHeader = {};";
        js += "TOPCO.FnsReady.push(function () {";
        js += string.Format("UceFormHeader['$hidCoCode'] = $('#{0} input');", hidCoCode.ClientID);
        js += string.Format("UceFormHeader['$hidFolio'] = $('#{0} input');", hidFolio.ClientID);
        js += string.Format("UceFormHeader['$imgLogo'] = $('#{0}');", imgLogo.ClientID);
        js += string.Format("UceFormHeader['pureFormName'] = '{0}';", FormName);
        js += string.Format("UceFormHeader['LoginUserCoCode'] = '{0}';", LoginUser.CoCode);
        js += string.Format("UceFormHeader['imgSrcSource'] = '{0}';", string.Format("{0}{1}SharedFile?Type=logo/eform&FileId=", _config.GetSetting("PreSiteURL"), _config.GetSetting("CommonAPI")));
        js += string.Format("YZSoft.LoginUser.DeptNo = '{0}';", LoginUser.UserDeptNo);
        js += string.Format("YZSoft.LoginUser.Lang = '{0}';", LoginUser.Language);
        js += string.Format("TOPCO.API_URL = '{0}';", CommonAPIURL);
        js += string.Format("YZSoft.LoginUser.UserName = \"{0}\";", LoginUser.UserName);
        js += string.Format("YZSoft.LoginUser.UserEName = \"{0}\";", LoginUser.UserEName);
        js += string.Format("YZSoft.LoginUser.UserDeptNameE = \"{0}\";", LoginUser.UserDeptNameE);
        js += string.Format("YZSoft.LoginUser.UserDeptFullName = '{0}';", LoginUser.UserDeptFullName);
        js += string.Format("YZSoft.LoginUser.UserDutyScript = \"{0}\";", LoginUser.UserDutyScript);
        js += string.Format("YZSoft.LoginUser.UserDutyScriptE = \"{0}\";", LoginUser.UserDutyScriptE);
        js += string.Format("YZSoft.LoginUser.Mail = '{0}';", LoginUser.Mail);
        js += string.Format("YZSoft.LoginUser.Practice_Cocode = '{0}';", LoginUser.Practice_Cocode);
        js += string.Format("YZSoft.LoginUser.Practice_Coabbv = \"{0}\";", LoginUser.Practice_Coabbv);
        js += string.Format("YZSoft.LoginUser.Practice_Deptno = '{0}';", LoginUser.Practice_Deptno);
        js += string.Format("YZSoft.LoginUser.Practice_Deptabbv = \"{0}\";", LoginUser.Practice_Deptabbv);
        js += string.Format("this.parent.document.title = $('#{0}').html();", lblFolio.ClientID);
        js += "});";
        js += "</script>";
        #endregion

        if (!Page.ClientScript.IsClientScriptIncludeRegistered(this.Page.GetType(), "YZSoft_forms_CommonUILibrary_UceFormHeader_js_init"))
            Page.ClientScript.RegisterClientScriptBlock(this.GetType(), "YZSoft_forms_CommonUILibrary_UceFormHeader_js_init", js);

        if (!Page.ClientScript.IsClientScriptIncludeRegistered(this.Page.GetType(), "YZSoft_forms_CommonUILibrary_UceFormHeader_js"))
            Page.ClientScript.RegisterClientScriptInclude(this.Page.GetType(), "YZSoft_forms_CommonUILibrary_UceFormHeader_js", "../../scripts/eForm/CommonUILibrary/uceFormHeader.min.js?20240826001");
    }
}