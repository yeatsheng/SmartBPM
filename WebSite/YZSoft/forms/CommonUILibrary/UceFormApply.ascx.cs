using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class YZSoft_forms_CommonUILibrary_UceFormApply : BaseUserControl
{
    private bool _hasApprove = true;
    private bool _hasRemind = false;
    /// <summary>
    /// 是否顯示上呈按鈕
    /// </summary>
    public bool HasReportTo { get; set; }
    /// <summary>
    /// 是否顯示瞭解按鈕
    /// </summary>
    public bool HasUnderstand { get; set; }
    /// <summary>
    /// 是否顯示列印按鈕
    /// </summary>
    public bool HasPrint { get; set; }
    /// <summary>
    /// 是否顯示送件按鈕
    /// </summary>
    public bool HasApprove
    {
        get { return _hasApprove; }
        set { _hasApprove = value; }
    }
    /// <summary>
    /// 是否顯示暫存按鈕
    /// </summary>
    public bool HasSave { get; set; }
    /// <summary>
    /// 是否顯示歸檔通知選項
    /// </summary>
    public bool HasRemind
    {
        get { return _hasRemind; }
        set { _hasRemind = value; }
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        var imgSuffix = string.Empty;
        switch (LoginUser.Language)
        {
            case "zh_CN":
                imgSuffix = "_CH";
                break;
            case "en_US":
                imgSuffix = "_US";
                break;
        }

        Custom_Approve_XButton.ImageUrl = string.Format("../images/eform/form_icon_send{0}.gif", imgSuffix);
        Custom_Resend_XButton.ImageUrl = string.Format("../images/eform/form_icon_resend{0}.gif", imgSuffix);
        Custom_Agree_XButton.ImageUrl = string.Format("../images/eform/form_icon_agree{0}.gif", imgSuffix);
        Custom_Understand_XButton.ImageUrl = string.Format("../images/eform/form_icon_agree3{0}.gif", imgSuffix);
        Custom_ReportTo_XButton.ImageUrl = string.Format("../images/eform/form_icon_mboupto{0}.gif", imgSuffix);
        Custom_RecedeBack_XButton.ImageUrl = string.Format("../images/eform/form_icon_reject{0}.gif", imgSuffix);
        Custom_PostSaveDraft_XButton.ImageUrl = string.Format("../images/eform/form_icon_temp{0}.gif", imgSuffix);
        ibtnBack.ImageUrl = string.Format("../images/eform/form_icon_back{0}.gif", imgSuffix); ;

        if (HasReportTo) Custom_ReportTo_XButton.CssClass = Custom_ReportTo_XButton.CssClass.Replace("d-none", "");
        if (HasUnderstand) Custom_Understand_XButton.CssClass = Custom_Understand_XButton.CssClass.Replace("d-none", "");
        if (!HasApprove) Custom_Agree_XButton.Style.Add("display", "none");
        if (HasPrint) btnPrint.Attributes["class"] = btnPrint.Attributes["class"].Replace("d-none", "");
        if (HasSave) Custom_PostSaveDraft_XButton.CssClass = Custom_PostSaveDraft_XButton.CssClass.Replace("d-none", "");
    }
}