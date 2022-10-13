using BPM.Client;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.IO;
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
        var url = string.Format("{0}/CommonApi/EIP/{1}", ConfigurationManager.AppSettings["PreSiteURL"], "GetProjects");
        object postdata = "{\"CoCode\":\"" + LoginUser.CoCode + "\",\"EmpNo\":\"" + LoginUser.UserID + "\",\"QueryDate\":\"" + DateTime.Now.ToString("yyyyMMdd") + "\"}";
        if (_commonSrv.PostAPI(LoginUser.UserID, LoginUser.UserPwd, url, postdata, out result))
        {
            JsonTextReader jsonTextReader = new JsonTextReader(new StringReader(result));
            jsonTextReader.SupportMultipleContent = true;
            if (jsonTextReader.Read())
            {
                var data = new JsonSerializer().Deserialize<Dictionary<string, string>>(jsonTextReader);
            }
        }


        rblApproveType.Enabled = !ReadOnly;
        if (!ReadOnly) ddlProjects.CssClass = ddlProjects.CssClass.Replace("d-none", "");
        if (!ReadOnly) lblExp.CssClass = lblExp.CssClass.Replace("d-none", "");
        if (ReadOnly) lblProjects.CssClass = lblProjects.CssClass.Replace("d-none", "");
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