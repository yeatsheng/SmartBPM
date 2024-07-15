using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Topco.Utility.Services;
using XFormDesigner.Framework;

public partial class YZSoft_forms_CommonUILibrary_UceFormFileUpload : BaseUserControl
{
    private const int MaxFileSize = 15;//單筆檔案限制15MB
    private string _bindTable = string.Empty;
    private string _bindColumn = string.Empty;
    private string _labelName = string.Empty;
    private string _fileTypes = "*.*";
    /// <summary>
    /// 上傳控件資料綁定的資料表
    /// </summary>
    public string BindTable
    {
        get
        {
            if (string.IsNullOrEmpty(_bindTable)) return "APP_EFORM_COMMON";
            return _bindTable;
        }
        set
        {
            _bindTable = value;
        }
    }
    public string BindColumn
    {
        get
        {
            if (string.IsNullOrEmpty(_bindColumn)) return "AttachFiles";
            return _bindColumn;
        }
        set
        {
            _bindColumn = value;
        }
    }

    public string XDataBind
    {
        set
        {
            if (string.IsNullOrEmpty(value) || !value.Contains(":") || !value.Contains(".")) return;

            var tableInfo = value.Split(':').LastOrDefault();
            BindTable = tableInfo.Split('.').FirstOrDefault();
            BindColumn = tableInfo.Split('.').LastOrDefault();
        }
    }
    /// <summary>
    /// 控件敘述文字
    /// </summary>
    public string LabelName
    {
        get
        {
            if (string.IsNullOrEmpty(_labelName)) return PageLangs.Get("EForm_AttachFile", "附加檔案");
            return _labelName;
        }
        set
        {
            _labelName = value;
        }
    }

    /// <summary>
    /// 是否顯示上傳者資訊
    /// </summary>
    public bool IsShowUploader { get; set; }
    /// <summary>
    /// 是否顯示上傳時間
    /// </summary>
    public bool IsShowUploadTime { get; set; }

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
    /// <summary>
    /// 附加檔案前端資料完全載入後需要觸發的JS事件
    /// </summary>
    public string AfterReady { get; set; }
    protected void Page_Load(object sender, EventArgs e)
    {
        _logSrv.Log(LogLevel.Information, string.Format("開始 Page_Load:{0} {1}", ControlName, tid));
        attAttachFiles.XDataBind = attAttachFiles.GetBPMBindingString(tableName: BindTable, colName: BindColumn);
        attAttachFiles.MaximumFileSize = new XFileSize(MaxFileSize, XFileSizeUnit.MB);
        attAttachFiles.Enabled = !ReadOnly;
        attAttachFiles.FileTypes = FileTypes;

        AfterReady = AfterReady ?? "undefined";

        RegisterClientScript();

        _logSrv.Log(LogLevel.Information, string.Format("結束 Page_Load:{0} {1}", ControlName, tid));
    }
    private void RegisterClientScript()
    {
        var js = string.Empty;
        js += "<script type=\"text/javascript\">";
        js += "TOPCO.FnsReady.push(function () {";
        js += string.Format("UceFormFileUploadInit('{0}', '{1}', '{2}', '{3}', '{4}', '{5}');"
            , this.ID, IsShowUploader, IsShowUploadTime, BindTable, BindColumn, AfterReady);
        js += "});";
        js += "</script>";

        if (!Page.ClientScript.IsClientScriptIncludeRegistered(this.Page.GetType(), "YZSoft_forms_CommonUILibrary_UceFormFileUpload_js_init"))
            Page.ClientScript.RegisterClientScriptBlock(this.GetType(), "YZSoft_forms_CommonUILibrary_UceFormFileUpload_js_init", js.ToString());

        if (!Page.ClientScript.IsClientScriptIncludeRegistered(this.Page.GetType(), "YZSoft_forms_CommonUILibrary_UceFormFileUpload_js"))
            Page.ClientScript.RegisterClientScriptInclude(this.Page.GetType(), "YZSoft_forms_CommonUILibrary_UceFormFileUpload_js", "../../scripts/eForm/CommonUILibrary/uceFormFileUpload.min.js?20240430001");
    }
}