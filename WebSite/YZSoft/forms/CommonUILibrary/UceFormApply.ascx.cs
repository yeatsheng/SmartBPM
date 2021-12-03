using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class YZSoft_forms_CommonUILibrary_UceFormApply : BaseUserControl
{
    protected void Page_Load(object sender, EventArgs e)
    {
        chkReminds.Text = PageLangs.Get("EForm_FormApply_Msg_1", "表單歸檔後，請通知我。");
    }

    /// <summary>
    /// 送審按鈕點擊JS事件
    /// </summary>
    public string SendClientClick
    {
        get
        {
            return ibtnSend.OnClientClick;
        }
        set
        {
            ibtnSend.OnClientClick = value;
        }
    }
    /// <summary>
    /// 暫存按鈕點擊JS事件
    /// </summary>
    public string TempClientClick
    {
        get
        {
            return ibtnSaveAsTemp.OnClientClick;
        }
        set
        {
            ibtnSaveAsTemp.OnClientClick = value;
        }
    }
}