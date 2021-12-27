using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class YZSoft_forms_CommonUILibrary_eform141_UceFormQuitEmpInfo : BaseUserControl
{
    private const string BindDB = "TOPCO_BPM";
    private const string BindTable = "FRM141";

    protected void Page_Load(object sender, EventArgs e)
    {
        //lblSrcFormInstID.XDataBind = lblSrcFormInstID.GetBPMBindingString(BindDB, BindTable);
        //ucSelectEmp.XDataBindValue = ucSelectEmp.GetBPMBindingString(BindDB, BindTable, "QuitEmpno");
        //ucSelectEmp.XDataBindText = ucSelectEmp.GetBPMBindingString(BindDB, BindTable, "QuitEmpName");

        //dtpQuitLeaveDate.Express = "javascript('test')";

        //rblQuitType.Items.Add(new ListItem { Value = "1", Text = "辭職", Selected = true });
        //rblQuitType.Items.Add(new ListItem { Value = "2", Text = "退休" });
        //rblQuitType.Items.Add(new ListItem { Value = "3", Text = "留職停薪" });
    }
}