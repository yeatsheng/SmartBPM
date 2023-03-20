using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using XFormDesigner.Framework;

public partial class YZSoft_forms_CommonUILibrary_UceFormFileUpload : BaseUserControl
{
    private const int MaxFileSize = 15;//單筆檔案限制15MB
    private const string BindTable = "APP_EFORM_COMMON";
    private string _fileTypes = "*.*";

    /// <summary>
    /// 是否顯示上傳者資訊
    /// </summary>
    public bool IsShowUploader { get; set; }

    public string FileTypes
    {
        get { return _fileTypes; }
        set { _fileTypes = value; }
    }
    /// <summary>
    /// 下方提示訊息
    /// </summary>
    public string UnderHint { get; set; }

    public bool ReadOnly { get; set; }
    protected void Page_Load(object sender, EventArgs e)
    {
        attAttachFiles.XDataBind = attAttachFiles.GetBPMBindingString(BindTable);
        attAttachFiles.MaximumFileSize = new XFileSize(MaxFileSize, XFileSizeUnit.MB);
        attAttachFiles.Enabled = !ReadOnly;
        attAttachFiles.FileTypes = FileTypes;
    }
}