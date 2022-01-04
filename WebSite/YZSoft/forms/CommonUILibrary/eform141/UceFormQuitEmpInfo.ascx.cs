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
    public string CoCode { get; set; }
    protected void Page_Load(object sender, EventArgs e)
    {
        #region XDataBind
        lblSrcFormInstID.XDataBind = lblSrcFormInstID.GetBPMBindingString(BindDB, BindTable);
        ucSelectEmp.XDataBindText = ucSelectEmp.GetBPMBindingString(BindDB, BindTable, "QuitEmpName");
        ucSelectEmp.XDataBindValue = ucSelectEmp.GetBPMBindingString(BindDB, BindTable, "QuitEmpno");
        lblQuitDeptName.XDataBind = lblQuitDeptName.GetBPMBindingString(BindDB, BindTable);
        hidQuitDeptNo.XDataBind = hidQuitDeptNo.GetBPMBindingString(BindDB, BindTable);
        lblQuitTitle.XDataBind = lblQuitTitle.GetBPMBindingString(BindDB, BindTable);
        lblQuitDClass.XDataBind = lblQuitDClass.GetBPMBindingString(BindDB, BindTable);
        lblQuitHireDate.XDataBind = lblQuitHireDate.GetBPMBindingString(BindDB, BindTable);
        dtpQuitLeaveDate.XDataBind = dtpQuitLeaveDate.GetBPMBindingString(BindDB, BindTable);
        rblQuitType.XDataBind = rblQuitType.GetBPMBindingString(BindDB, BindTable);
        chkHasPassLeaver.XDataBind = chkHasPassLeaver.GetBPMBindingString(BindDB, BindTable);
        ddlSiteDirectorEmpo.XDataBind = ddlSiteDirectorEmpo.GetBPMBindingString(BindDB, BindTable);
        ddlRegionManagerEmpno.XDataBind = ddlRegionManagerEmpno.GetBPMBindingString(BindDB, BindTable);
        dtpSstopDate.XDataBind = dtpSstopDate.GetBPMBindingString(BindDB, BindTable);
        dtpEstopDate.XDataBind = dtpEstopDate.GetBPMBindingString(BindDB, BindTable);
        #endregion

        #region DataBind
        rblQuitType.Items.Add(new ListItem { Value = "1", Text = "辭職" });
        rblQuitType.Items.Add(new ListItem { Value = "2", Text = "退休" });
        rblQuitType.Items.Add(new ListItem { Value = "3", Text = "留職停薪" });

        dtpSstopDate.Express = string.Format("javascript('quitTypeChange',{0})", rblQuitType.XDataBind);
        ucSelectEmp.CoCode = CoCode ?? LoginUser.CoCode;
        #endregion
    }
}