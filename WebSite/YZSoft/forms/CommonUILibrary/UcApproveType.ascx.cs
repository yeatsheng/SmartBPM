using BPM.Client;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.IO;
using System.Web.UI.WebControls;
using System.Windows.Forms;
using Topco.DAL;
using Topco.DAL.Services.DB;
using Topco.Utility.Services;
using Topco.Utility.Services.Common;

public partial class YZSoft_forms_CommonUILibrary_UcApproveType : BaseUserControl
{
    public bool? _isActive;
    public bool IsProject { get; set; }
    public string SelectedProjectName { get; set; }
    public string SelectedText { get; set; }
    public string SelectedValue { get; set; }
    public bool ReadOnly { get; set; }
    public string CoCode { get; set; }
    public string EmpNo { get; set; }
    public string DeptNo { get; set; }
    public string FormId { get; set; }
    public string BindTable { get; set; }
    /// <summary>
    /// 是否啟用簽核類別
    /// </summary>
    public bool IsActive
    {
        get { 
            if(_isActive.HasValue == false)
            {
                _isActive = HasApproveType();
            }
            return _isActive.Value;
        }
    }

    public YZSoft_forms_CommonUILibrary_UcApproveType()
    {
        CoCode = CoCode ?? LoginUser.CoCode;
        EmpNo = EmpNo ?? LoginUser.UserID;
        DeptNo = DeptNo ?? LoginUser.UserDeptNo;
    }
    protected void Page_Load(object sender, EventArgs e)
    {
        this.Visible = IsActive;
        this.FormId = this.FormId ?? base.FormId;

        rblApproveType.XDataBind = rblApproveType.GetBPMBindingString(BindTable);
        ddlProjNo.PromptText = PageLangs.Get("EForm_PleaseSelectProjects", "請選擇專案案號…");
        ddlProjNo.XDataBind = ddlProjNo.GetBPMBindingString(BindTable);
        ddlProjNo.Express = string.Format("javascript('Resetddl',{0})", rblApproveType.XDataBind);
        ddlProjNo.DisableExpress = string.Format("javascript('Disableddl',{0})", rblApproveType.XDataBind);
        hidProjName.XDataBind = hidProjName.GetBPMBindingString(BindTable);
        hidDestinationUserP.XDataBind = hidDestinationUserP.GetBPMBindingString(BindTable);

        rblApproveType.Enabled = !ReadOnly;
        if (!ReadOnly) ddlProjNo.CssClass = ddlProjNo.CssClass.Replace("d-none", "");
        if (!ReadOnly) lblExp.CssClass = lblExp.CssClass.Replace("d-none", "");
        if (ReadOnly) lblProjName.CssClass = lblProjName.CssClass.Replace("d-none", "");
        lblExp.Text = PageLangs.Get("EForm_SelectApproveType", "(請務必選取簽核流程路徑)");
        lblProjName.XDataBind = lblProjName.GetBPMBindingString(BindTable);
        lblProjName.HiddenExpress = string.Format("javascript('Disableddl',{0})", rblApproveType.XDataBind);
        //hidProjName.Express = string.Format("javascript('ProjNoChange',{0})", ddlProjNo.XDataBind);
        hidProjName.HiddenExpress = string.Format("javascript('ProjNoChange',{0})", ddlProjNo.XDataBind);

        rblApproveType.Items.Add(new ListItem(PageLangs.Get("EForm_Projects_false", "非專案"), "HR"));
        rblApproveType.Items.Add(new ListItem(PageLangs.Get("EForm_Projects_true", "專案"), "PRJ"));
    }
    /// <summary>
    /// 是否顯示簽核類別
    /// </summary>
    /// <param name="coCode">表單公司別</param>
    /// <param name="deptNo">申請部門代碼</param>
    /// <returns></returns>
    public bool HasApproveType()
    {
        //TODO 改成private
        var sql = @"
                with a as (
                    select CoCode, FormId, DeptNo 
                    from TOPCO_BPM.dbo.App_ApproveType
                    where Status= 'Y'and (CoCode = (left(@CoCode, 1) +'*') or CoCode =@CoCode) and (DeptNo = '*'or DeptNo =@DeptNo) and  FormId ='*'
                    union
                    select CoCode, FormId, DeptNo 
                    from TOPCO_BPM.dbo.App_ApproveType
                    where Status= 'Y'and (CoCode = (left(@CoCode, 1) +'*') or CoCode =@CoCode) and (DeptNo = '*'or DeptNo =@DeptNo) and FormId =@FormId
                )
                select count(*) from a
                ";
        var sqlParams = new { CoCode = CoCode, DeptNo = DeptNo, FormId = FormId };

        try
        {
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
            {

                var count = 0;
                var countData = Convert.ToString(ee.ExecuteScalar(sql, sqlParams));

                return int.TryParse(countData, out count) && count > 0;
            }
        }
        catch (Exception ex)
        {
            _logSrv.Log(LogLevel.Information, ex, string.Format("{0},{1}", sql, JsonConvert.ToString(sqlParams)));
        }
        return false; ;
    }
}
class ProjectsObj
{
    public string PROJNO { get; set; }
    public string DSC { get; set; }
}