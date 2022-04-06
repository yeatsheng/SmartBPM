using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Topco.DAL.Services.DB;

public partial class YZSoft_forms_CommonUILibrary_eform141_UceFormQuitEmpInfo : BaseUserControl
{
    private const string BindDB = "TOPCO_BPM";
    private const string BindTable = "FRM141";
    public string CoCode { get; set; }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (IsPostBack) return;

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

    protected void ucSelectEmp_SelectedValueChanged(object sender, EventArgs e)
    {
        lblQuitDeptName.Text = ucSelectEmp.SelectedDeptabbv;
        hidQuitDeptNo.Text = ucSelectEmp.SelectedDeptNo;
        lblQuitTitle.Text = ucSelectEmp.SelectedDutyscript;
        lblQuitDClass.Text = ucSelectEmp.SelectedDclass;
        lblQuitHireDate.Text = ucSelectEmp.SelectedHiredate;

        var uceFormHandler = Parent.FindControl("uceFormHandler") as YZSoft_forms_CommonUILibrary_eform141_UceFormHandler;
        uceFormHandler.Bind(ucSelectEmp.SelectedCoCode, ucSelectEmp.Value);

        var sql = @"
            SELECT DISTINCT a.empno,a.empno || ' ' || c.empnamec as empnamec,a.adm_rank
            FROM DPJ236 a,DPJ200 b,DCD003 c
            WHERE a.cocode=b.cocode AND a.projno=b.projno
            AND DECODE(SUBSTR(a.empno,1,1),'1','H',a.cocode) =c.cocode AND a.empno=c.empno
            AND (RTRIM(quitdate) IS NULL OR quitdate >=TO_CHAR(SYSDATE,'YYYYMMDD'))
            AND b.status='N' AND RTRIM(b.aclosedate) IS NULL
            AND (a.adm_rank='2')
            AND a.start_date <= TO_CHAR(SYSDATE,'YYYYMMDD')
            AND (RTRIM(a.end_date) IS NULL OR a.end_date >= TO_CHAR(SYSDATE,'YYYYMMDD'))
            AND a.status='N' AND a.empno <> :empno
            AND (a.cocode,a.projno) IN (
              SELECT cocode,projno 
              FROM DPJ236
              WHERE empno=:empno AND 
              start_date <= TO_CHAR(SYSDATE,'YYYYMMDD') AND (RTRIM(end_date) IS NULL OR end_date >= TO_CHAR(SYSDATE,'YYYYMMDD')) and job_type='M' AND status='N') and substr(c.g_deptno,0,2) = '04' and c.quitdate is null
            ORDER BY adm_rank,empno
        ";
        var sqlParams = new
        {
            empno = ucSelectEmp.Value
        };

        using (var _ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.UMDBConnString, CoCode))
        {
            var SDs = _ee.Query<SiteDirector>(sql, sqlParams);
            trSM.Visible = SDs.Any();
            if (trSM.Visible)
            {
                ddlSiteDirectorEmpo.Items.Clear();
                foreach (var SD in SDs)
                {
                    ddlSiteDirectorEmpo.Items.Add(new ListItem { Text = SD.empnamec, Value = SD.empno });
                }
            }
        }
    }
}

class SiteDirector
{
    public string empno { get; set; }
    public string empnamec { get; set; }
}