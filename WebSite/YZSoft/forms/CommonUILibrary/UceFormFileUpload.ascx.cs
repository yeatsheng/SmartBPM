using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class YZSoft_forms_CommonUILibrary_UceFormFileUpload : BaseUserControl
{
    private const string BindDB = "BPMFORMDBConnString";
    private const string BindTable = "APP_EFORM_COMMON";

    public bool ReadOnly { get; set; }
    protected void Page_Load(object sender, EventArgs e)
    {
        attAttachFiles.XDataBind = attAttachFiles.GetBPMBindingString(BindDB, BindTable);
        attAttachFiles.Enabled = !ReadOnly;
    }
}