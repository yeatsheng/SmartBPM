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
    protected void Page_Load(object sender, EventArgs e)
    {
        var result = string.Empty;
        var _commonSrv = new CommonService();
        var _configSrv = new ConfigService();
        var url = string.Format("{0}/CommonApi/EIP/{1}", _configSrv.GetSetting("PreSiteURL"), "GetProjects");
        object postdata = new { CoCode = "H", EmpNo = "02006", QueryDate = "20210125" };
        if (_commonSrv.PostAPI(LoginUser.UserID, LoginUser.UserPwd, url, JsonConvert.SerializeObject(postdata), out result))
        {
            JsonTextReader jsonTextReader = new JsonTextReader(new StringReader(result));
            jsonTextReader.SupportMultipleContent = true;
            if (jsonTextReader.Read())
            {
                var data = JsonConvert.DeserializeObject<Dictionary<string, object>>(result);
                var responsedata = data["ResponseData"].ToString();
                var ProjectsData = JsonConvert.DeserializeObject<ProjectsObj[]>(responsedata);
                foreach (var item in ProjectsData)
                {
                    ddlProjects.Items.Add(new ListItem
                    {
                        Text = item.PROJNO+" "+item.DSC,
                        Value = item.PROJNO
                    });
                }
            }
        }

        rblApproveType.XDataBind = rblApproveType.GetBPMBindingString("");
        ddlProjects.PromptText = PageLangs.Get("EForm_PleaseSelectProjects", "請選擇專案案號…");
        ddlProjects.Express = string.Format("javascript('Resetddl',{0})", rblApproveType.XDataBind);
        ddlProjects.DisableExpress = string.Format("javascript('Disableddl',{0})", rblApproveType.XDataBind);

        rblApproveType.Enabled = !ReadOnly;
        if (!ReadOnly) ddlProjects.CssClass = ddlProjects.CssClass.Replace("d-none", "");
        if (!ReadOnly) lblExp.CssClass = lblExp.CssClass.Replace("d-none", "");
        if (ReadOnly) lblProjects.CssClass = lblProjects.CssClass.Replace("d-none", "");
        lblExp.Text = PageLangs.Get("EForm_SelectApproveType", "(請務必選取簽核流程路徑)");
        foreach (ListItem listItem in ddlProjects.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm_Projects_{0}", listItem.Value), listItem.Text);
        }
    }
    public bool HasApproveType(string coCode, string deptNo)
    {
        object result = null;
        var hasapprovetype = false;
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"select CoCode, DeptNo from App_ApproveType
                                  where Status = 'Y' and Cocode = @cocode
		                          and (DeptNo = '*' or DeptNo = @deptno)");
            var sqlParams = new {cocode=coCode,deptno=deptNo };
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