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
    public bool IsProject { get; set; }
    public string SelectedProjectName { get; set; }
    public string SelectedText { get; set; }
    public string SelectedValue { get; set; }
    public bool ReadOnly { get; set; }
    public string CoCode { get; set; }
    public string EmpNo { get; set; }
    public string DeptNo { get; set; }
    public string BindTable { get; set; }
    protected void Page_Load(object sender, EventArgs e)
    {
        if (HasApproveType())
        {
            var result = string.Empty;
            var _commonSrv = new CommonService();
            var _configSrv = new ConfigService();
            var url = string.Empty;

            if (LoginUser.CoCode == "Z")
            {
                 url = string.Format("{0}/CommonApi/EIP/{1}", _configSrv.GetSetting("PreSiteURL"), "GetZProjects");
            }
            else if (LoginUser.CoCode == "H" || LoginUser.CoCode == "H01")
            {
                url = string.Format("{0}/CommonApi/EIP/{1}", _configSrv.GetSetting("PreSiteURL"), "GetProjects");
            }
            else
            {
                url = string.Format("{0}/CommonApi/EIP/{1}", _configSrv.GetSetting("PreSiteURL"), "GetProjects");
            }
                object postdata = new { CoCode = CoCode, EmpNo = EmpNo, QueryDate = DateTime.Now.ToString("yyyyMMdd") };
            if (!string.IsNullOrEmpty(EmpNo))
            {
                if (_commonSrv.PostAPI(EmpNo, LoginUser.UserPwd, url, JsonConvert.SerializeObject(postdata), out result))
                {
                    JsonTextReader jsonTextReader = new JsonTextReader(new StringReader(result));
                    jsonTextReader.SupportMultipleContent = true;
                    if (jsonTextReader.Read())
                    {
                        var data = JsonConvert.DeserializeObject<Dictionary<string, object>>(result);
                        if (data["ResponseData"] != null)
                        {
                            var responsedata = data["ResponseData"].ToString();
                            var ProjectsData = JsonConvert.DeserializeObject<ProjectsObj[]>(responsedata);
                            foreach (var item in ProjectsData)
                            {
                                ddlProjNo.Items.Add(new ListItem
                                {
                                    Text = item.PROJNO + " " + item.DSC,
                                    Value = item.PROJNO
                                });
                            }
                        }
                    }
                }
                hidProjName.XDataBind = hidProjName.GetBPMBindingString(BindTable);
            }            
        }
        rblApproveType.XDataBind = rblApproveType.GetBPMBindingString(BindTable);
        ddlProjNo.PromptText = PageLangs.Get("EForm_PleaseSelectProjects", "請選擇專案案號…");
        ddlProjNo.XDataBind = ddlProjNo.GetBPMBindingString(BindTable);
        ddlProjNo.Express = string.Format("javascript('Resetddl',{0})", rblApproveType.XDataBind);
        ddlProjNo.DisableExpress = string.Format("javascript('Disableddl',{0})", rblApproveType.XDataBind);

        rblApproveType.Enabled = !ReadOnly;
        if (!ReadOnly) ddlProjNo.CssClass = ddlProjNo.CssClass.Replace("d-none", "");
        if (!ReadOnly) lblExp.CssClass = lblExp.CssClass.Replace("d-none", "");
        if (ReadOnly) lblProjName.CssClass = lblProjName.CssClass.Replace("d-none", "");
        lblExp.Text = PageLangs.Get("EForm_SelectApproveType", "(請務必選取簽核流程路徑)");
        lblProjName.XDataBind = lblProjName.GetBPMBindingString(BindTable);
        lblProjName.HiddenExpress = string.Format("javascript('Disableddl',{0})", rblApproveType.XDataBind);
        hidProjName.Express = string.Format("javascript('ProjNoChange',{0})", ddlProjNo.XDataBind);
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
        object result = null;
        var hasapprovetype = false;
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"select CoCode, DeptNo from App_ApproveType
                                  where Status = 'Y' and Cocode = @cocode
		                          and (DeptNo = '*' or DeptNo = @deptno)");
            var sqlParams = new { cocode = CoCode, deptno = DeptNo };
            result = ee.ExecuteScalar(sql, sqlParams);
            if (result != null)
                hasapprovetype = true;
        }
        return hasapprovetype;
    }
}
class ProjectsObj
{
    public string PROJNO { get; set; }
    public string DSC { get; set; }
}