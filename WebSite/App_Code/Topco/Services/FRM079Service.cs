using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;

/// <summary>
/// FRM079Service 的摘要描述
/// </summary>
public class FRM079Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "079";
    public FRM079Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }
    /// <summary>
    /// 取得會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationB(Form079Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN, formData.APP_EFORM_COMMON.IsCosignByAdd);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }
    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationA(Form079Data formData)
    {
        //預設
        var bpChainId = "supers-1";//執行長層級
        var appendUserId = "";

        if (formData.APP_EFORM_COMMON.Cocode == "H" || formData.APP_EFORM_COMMON.Cocode == "H01")
        {
            bpChainId = "supers-3";
        }
        else if (BizDCD.IsEligibleEmpNo("T", formData.APP_EFORM_COMMON.ApplyEmpNo))
        {
            appendUserId = _procSrv.GetBPRoleUser("T", "Chairman");
        }

        //撈取原本要簽核的人+董事長
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo, appendUserId);

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    /// <summary>
    /// 取得核准通知人員
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    public string MailReceiver(Form079Data formData)
    {
        List<string> UsersTemp = new List<string>();
        //(1)   取得服務公司別
        var dt = BizDCD.GetServiceCoCode(formData.APP_EFORM_COMMON.Cocode, formData.APP_EFORM_COMMON.ApplyEmpNo);
        var cocode = BizDCD.GetParentCocode(formData.APP_EFORM_COMMON.ApplyEmpNo);
        if (dt.Rows.Count > 0)
        {
            cocode = dt.Rows[0]["PRACTICE_COCODE"].ToString();
        }

        if (formData.APP_EFORM_COMMON.Cocode.IndexOf("Z") < 0)
        {
            IEnumerable<string> BPRoleUsersEnumerable = _procSrv.GetBPRoleUsers(formData.APP_EFORM_COMMON.Cocode, "Return_Assist1");
            foreach (var item in BPRoleUsersEnumerable)
            {
                if (!string.IsNullOrEmpty(item))
                {
                    UsersTemp.Add(item);
                }             
            }
            //(2)崇越秘書
            var Return_Assist1 = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Return_Assist1");
            if (!string.IsNullOrEmpty(Return_Assist1))
            {
                UsersTemp.Add(Return_Assist1);
            }
            //(3)崇越人事承辦
            var HR_Assist2=_procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "HR_Assist2");
            if (!string.IsNullOrEmpty(HR_Assist2))
            {
                UsersTemp.Add(HR_Assist2);
            }
            //(4)崇越會計一部(00221)主管
            var Dept00221=BizDCD.GetLeaderByDeptno(formData.APP_EFORM_COMMON.Cocode, "00221");
            if (!string.IsNullOrEmpty(Dept00221))
            {
                UsersTemp.Add(Dept00221);
            }
            //(5)崇越會計二部(00222)主管
            var Dept00222= BizDCD.GetLeaderByDeptno(formData.APP_EFORM_COMMON.Cocode, "00222");
            if (!string.IsNullOrEmpty(Dept00222))
            {
                UsersTemp.Add(Dept00222);
            }

            if (cocode != "")
            {
                //(6)服務公司別不為空
                var HR_Assist2Temp=_procSrv.GetBPRoleUser(cocode, "HR_Assist2");
                if (!string.IsNullOrEmpty(HR_Assist2Temp))
                {
                    UsersTemp.Add(HR_Assist2Temp);
                }
                //A.031.25.00020 移除底下
                //var Account_Admin =_procSrv.GetBPRoleUser(cocode, "Account_Admin");
                //if (!string.IsNullOrEmpty(Account_Admin))
                //{
                //    UsersTemp.Add(Account_Admin);
                //}
            }
            else// (7) 服務公司別為空
            {
                var HR_Assist2T=_procSrv.GetBPRoleUser("T", "HR_Assist2");
                if (!string.IsNullOrEmpty(HR_Assist2T))
                {
                    UsersTemp.Add(HR_Assist2T);
                }
                var S3010=BizDCD.GetLeaderByDeptno("T", "S3010");
                if (!string.IsNullOrEmpty(S3010))
                {
                    UsersTemp.Add(S3010);
                }
                var HR_Assist2Z=_procSrv.GetBPRoleUser("Z", "HR_Assist2");
                if (!string.IsNullOrEmpty(HR_Assist2Z))
                {
                    UsersTemp.Add(HR_Assist2Z);
                }
               var Z0001=BizDCD.GetLeaderByDeptno("Z", "Z0001");
                if (!string.IsNullOrEmpty(Z0001))
                {
                    UsersTemp.Add(Z0001);
                }
            }
        }
        else
        {
           var Return_Assist1Z = _procSrv.GetBPRoleUser("Z", "Return_Assist1");
            if (!string.IsNullOrEmpty(Return_Assist1Z))
            {
                UsersTemp.Add(Return_Assist1Z);
            }
            var HR_Assist2Z = _procSrv.GetBPRoleUser("Z", "HR_Assist2");
            if (!string.IsNullOrEmpty(HR_Assist2Z))
            {
                UsersTemp.Add(HR_Assist2Z);
            }
            var Chairman_SecretaryZ = _procSrv.GetBPRoleUser("Z", "Chairman_Secretary");
            if (!string.IsNullOrEmpty(Chairman_SecretaryZ))
            {
                UsersTemp.Add(Chairman_SecretaryZ);
            }
        }

        List<string> UsersList =UsersTemp.Distinct().ToList();
        var nextUser = string.Join(";", UsersList.ToArray());
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }
  
}