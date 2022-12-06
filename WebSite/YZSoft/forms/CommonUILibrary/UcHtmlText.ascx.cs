using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class YZSoft_forms_CommonUILibrary_UcHtmlText : System.Web.UI.UserControl
{
    private string _XDataBind = string.Empty;
    private string _tableName = string.Empty;
    private string _colName = string.Empty;


    /// <summary>
    /// 對應資料表名稱
    /// </summary>
    public string TableName
    {
        get
        {
            return _tableName;
        }
    }
    /// <summary>
    /// 對應資料表欄位
    /// </summary>
    public string ColName
    {
        get
        {
            return _colName;
        }
    }
    /// <summary>
    /// 資料綁定
    /// </summary>
    public string XDataBind
    {
        get
        {
            return _XDataBind;
        }
        set
        {
            _XDataBind = value;

            if (string.IsNullOrEmpty(XDataBind)) return;

            var text = XDataBind.Split(':').LastOrDefault();

            if (string.IsNullOrEmpty(text)) return;

            var infos = text.Split('.');

            _tableName = infos.FirstOrDefault();
            _colName = infos.LastOrDefault();
        }
    }

    public string TargetId
    {
        get
        {
            return string.Format("span{0}_{1}", TableName, ColName);
        }
    }

    protected void Page_Load(object sender, EventArgs e)
    {

    }
}