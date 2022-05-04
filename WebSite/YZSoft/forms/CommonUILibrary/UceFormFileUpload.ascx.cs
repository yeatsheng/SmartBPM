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
    private string _fileTypes = "*.pptx;*.ppt;*.doc;*.docx;*.xls;*.xlsx;*.pdf;*.png;*.jpg;*.jpeg;*.gif";

    public string FileTypes
    {
        get { return _fileTypes; }
        set { _fileTypes = value; }
    }

    public bool ReadOnly { get; set; }
    protected void Page_Load(object sender, EventArgs e)
    {
        attAttachFiles.XDataBind = attAttachFiles.GetBPMBindingString(BindDB, BindTable);
        attAttachFiles.Enabled = !ReadOnly;
        attAttachFiles.FileTypes = FileTypes;
    }
}