using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// FormFilesInfoModel 的摘要描述
/// </summary>
public class FormFilesInfoQueryModel
{
    /// <summary>
    /// 表單連結網址
    /// </summary>
    public string Url { get; set; }
    /// <summary>
    /// 被附加於哪張單
    /// </summary>
    public string FromFormId { get; set; }
}

public class FormFilesInfoModel
{
    public string FileName { get; set; }
    public string DownLoadUrl { get; set; }
    public string Uploader { get; set; }
    public string From { get; set; }
    public string FileID { get; set; }
}