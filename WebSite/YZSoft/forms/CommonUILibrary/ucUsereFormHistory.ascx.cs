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
    private const string BindDB = "TOPCO_BPM";
    private const string BindTable = "APP_EFORM_COMMON";

    protected void Page_Load(object sender, EventArgs e)
    {
        InitControl();
        BindingData();
    }

    private void InitControl()
    {
        atcAttachForm.XDataBindText = atcAttachForm.GetBPMBindingString(BindDB, BindTable, "AttachFormName");
        atcAttachForm.XDataBindValue = atcAttachForm.GetBPMBindingString(BindDB, BindTable, "AttachForm");
        atcAttachForm.Columns.Add(new AutoCompleteColumn { BaseFieldName = "FormInstID", Title = PageLangs.Get("DocNo", "單號"), Width = 150 });
        atcAttachForm.Columns.Add(new AutoCompleteColumn { BaseFieldName = "Folio", Title = PageLangs.Get("EForm_FormHistory_eFormInfo", "表單資訊"), Width = 150 });
        atcAttachForm.BackColor = Color.White;

        if (ReadOnly)
        {
            if (Colorable) atcAttachForm.BackColor = Color.WhiteSmoke;
            atcAttachForm.Enabled = false;
            return;
        }

        if (Colorable) atcAttachForm.BackColor = Color.LightGoldenrodYellow;
        atcAttachForm.Enabled = true;
    }

    private void BindingData()
    {
        var extraSQL = string.Empty;

        if (AssignForms != null && AssignForms.Any())
        {
            var formatData = AssignForms.Select(x => string.Format("'{0}'", x));
            extraSQL += string.Format(" and e.DocType in ({0})", string.Join(",", formatData));
        }

        var sql = string.Format(@"
            SELECT e.FormInstID,e.Folio
            FROM [TOPCO_BPM].[dbo].[APP_EFORM_COMMON] e
            inner join BPMInstTasks t on t.TaskID = e.TaskID
            WHERE e.Cocode = @Cocode and e.SUser = @SUser and t.State=N'Approved' {0}
            ORDER BY e.SDateTime DESC
        ", extraSQL);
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