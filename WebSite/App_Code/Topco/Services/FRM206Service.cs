using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;

/// <summary>
/// FRM006Service 的摘要描述
/// </summary>
public class FRM206Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "206";
    public FRM206Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }
    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationA(Form206Data formData)
    {
        string coCode = formData.APP_EFORM_COMMON.Cocode;
        string applyDeptNo = formData.APP_EFORM_COMMON.ApplyDeptNO;
        string applyEmpNo = formData.APP_EFORM_COMMON.ApplyEmpNo;

        //規則1
        var bpChainId = "supers-3";//總經理層級
        List<string> Users= _procSrv.GetFoodChainAllUsers(FORM_ID, coCode, bpChainId, applyDeptNo, applyEmpNo).Split(';').ToList();

        //規則2
        if (formData.FRM206.NoticeImportant == "2")
        {
            var ceo = _procSrv.GetFoodChainAllUsersInBpChainId(coCode, "supers-1", applyDeptNo, applyEmpNo).Split(';').Where(x => !string.IsNullOrEmpty(x)).ToList();
            var ceoRole = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "CEO");

            Users.RemoveAll(x => ceo.Contains(x));
            Users.Remove(ceoRole);
        }

        //規則3-直屬主管非集董但簽核歷程有集董，則移除集董
        //var groupChairman = _procSrv.GetBPRoleUser(coCode, "GroupChairman"); //集董
        //var directLeader = _procSrv.GetLeaderFromEmployee(coCode, applyEmpNo);
        //if (Users.Contains(groupChairman) && !directLeader.Equals(groupChairman))
        //{
        //    Users.Remove(groupChairman);
        //}

        var nextUsers = string.Join(";", Users.ToArray());

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    /// <summary>
    /// 取得會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationB(Form206Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN, formData.APP_EFORM_COMMON.IsCosignByAdd);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }
    /// <summary>
    /// 取得FINISHA部門主管(FINISHA)關卡的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationC(Form206Data formData)
    {
        var bpChainId = "supers-6";
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);

        //直屬主管非集董但簽核歷程有集董，則移除集董
        //var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman");
        //var directLeader = _procSrv.GetLeaderFromEmployee(formData.APP_EFORM_COMMON.Cocode, formData.APP_EFORM_COMMON.ApplyEmpNo);

        //if (!directLeader.Equals(groupChairman) && nextUsers.Contains(groupChairman))
        //{
        //    nextUsers = string.Join(";", nextUsers.Split(';').Where(x => x != groupChairman));
        //}

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }

    /// <summary>
    /// 取得執行長節點資料
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationD(Form206Data formData)
    {
        string stationD = string.Empty;

        if (formData.FRM206.NoticeImportant == "2")
        {
            var ceo = _procSrv.GetFoodChainAllUsersInBpChainId(formData.APP_EFORM_COMMON.Cocode, "supers-1", formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo).Split(';').Where(x => !string.IsNullOrEmpty(x)).ToList();
            var ceoRole = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "CEO");
            var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman");

            if (!ceo.Contains(ceoRole))
            {
                ceo.Add(ceoRole);
            }

            //集董是組織線的執行長 且 執行長簽核角色非集董，調整集董為最後簽核人
            if (ceo.Contains(groupChairman))
            {
                ceo.Remove(groupChairman);
                ceo.Add(groupChairman);
            }

            stationD = string.Join(";", ceo);
        }

        return stationD;
    }
}