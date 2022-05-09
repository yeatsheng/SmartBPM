using System;
using System.Collections.Generic;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Topco.DAL.Services.DB;
using Topco.WebUserControls.AutoComplete;

public partial class YZSoft_forms_CommonUILibrary_ucUsereFormHistory : BaseUserControl
{
    private const string BindDB = "BPMFORMDBConnString";
    private const string BindTable = "APP_EFORM_COMMON";

    protected void Page_Load(object sender, EventArgs e)
    {
        InitControl();
    }

    private void InitControl()
    {
        atcAttachForm.XDataBindText = atcAttachForm.GetBPMBindingString(BindDB, BindTable, "AttachFormName");
        atcAttachForm.XDataBindValue = atcAttachForm.GetBPMBindingString(BindDB, BindTable, "AttachForm");
        atcAttachForm.Columns.Add(new AutoCompleteColumn { BaseFieldName = "FormInstID", Title = PageLangs.Get("DocNo", "單號"), Width = 150 });
        atcAttachForm.Columns.Add(new AutoCompleteColumn { BaseFieldName = "Folio", Title = PageLangs.Get("EForm_FormHistory_eFormInfo", "表單資訊"), Width = 250 });
        atcAttachForm.BackColor = Color.White;

        if (ReadOnly)
        {
            if (Colorable) atcAttachForm.BackColor = Color.WhiteSmoke;
            atcAttachForm.Visible = false;

            var attachInfo = GetAttachInfo().FirstOrDefault();
            if (attachInfo != null)
            {
                linkAttach.Visible = true;
                linkAttach.NavigateUrl = string.Format("../Read.aspx?pid={0}&tid={1}", attachInfo.StepID, attachInfo.TaskID);
                linkAttach.Text = attachInfo.AttachFormName;
            }

            return;
        }

        if (Colorable) atcAttachForm.BackColor = Color.LightGoldenrodYellow;
        atcAttachForm.Enabled = true;
        BindingData();
    }

    private IEnumerable<AttachInfo> GetAttachInfo()
    {
        var taskId = Request.Params.AllKeys.Contains("tid") ? Request.Params["tid"] : string.Empty;
        if (string.IsNullOrEmpty(taskId))
        {
            return new List<AttachInfo>().AsEnumerable();
        }

        var sql = @"
            with base as (
            select s.AttachFormName,t.TaskID
            from APP_EFORM_COMMON s
            inner join APP_EFORM_COMMON t on t.FormInstID = s.AttachForm
            where s.TaskID = @TaskID
            )
            select AttachFormName,base.TaskID,max(StepID) as 'StepID'
            from base
            inner join BPMDB.dbo.BPMInstProcSteps step on step.TaskID = base.TaskID
            group by AttachFormName,base.TaskID 
        ";
        var sqlParams = new
        {
            TaskID = taskId
        };

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            return ee.Query<AttachInfo>(sql, sqlParams);
        }
    }

    private void BindingData()
    {
        var extraBPMSQL = string.Empty;
        var extraK2SQL = string.Empty;

        if (AssignForms != null && AssignForms.Any())
        {
            var formatData = AssignForms.Select(x => string.Format("'{0}'", x));
            extraBPMSQL += string.Format(" and e.DocType in ({0})", string.Join(",", formatData));
            extraK2SQL += string.Format(" and DocID in ({0})", string.Join(",", formatData));
        }

        var sql = string.Format(@"
            with BPM as (
	            SELECT e.FormInstID,CONVERT(varchar(20), SDateTime, 120) + ' ' + e.ApplyEmpName+':: '+ + e.Folio as Folio,SDateTime
	            FROM [TOPCO_BPM].[dbo].[APP_EFORM_COMMON] e
	            inner join BPMInstTasks t on t.TaskID = e.TaskID
	            WHERE e.Cocode = @Cocode and e.SUser = @SUser and t.State=N'Approved' {0}
            ),
            K2 as (
	            SELECT eFormInstID as 'FormInstID', CONVERT(varchar(20), SDateTime, 120) + ' ' + eFormInstFolio  AS 'Folio',SDateTime
	            FROM TOPCO_EFORM.dbo.APP_EFORM_HISTORY
	            WHERE eFormAction = 'START' AND eFormStatus = 'FILED' AND CoCode = @Cocode AND SUser = @SUser {1}
            )
            select * from BPM
            union
            select * from K2
            ORDER BY SDateTime DESC
        ", extraBPMSQL, extraK2SQL);
        var sqlParams = new
        {
            Cocode = LoginUser.CoCode,
            SUser = LoginUser.UserID
        };

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMDBConnString))
        {
            atcAttachForm.DataSource = ee.ExecuteDataTable(sql, sqlParams);
        }
    }

    public bool Colorable { get; set; }

    public bool ReadOnly { get; set; }
    /// <summary>
    /// 指定單別
    /// </summary>
    public IEnumerable<string> AssignForms { get; set; }
}

class AttachInfo
{
    public string AttachFormName { get; set; }
    public int TaskID { get; set; }
    public int StepID { get; set; }
}