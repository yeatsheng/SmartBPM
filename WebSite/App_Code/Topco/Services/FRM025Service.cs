using iTextSharp.text;
using Newtonsoft.Json;
using NLog.LayoutRenderers;
using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using Topco.DAL;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;
using System.Collections.Generic;
/// <summary>
/// FRM025Service 的摘要描述
/// </summary>
public class FRM025Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    private const string FORM_ID = "025";
    private const string FORM_Name = "FRM025";
    public FRM025Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
        _logSrv = new LogService();
    }
    /// <summary>
    /// 取得相關會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationB(Form025Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN, formData.APP_EFORM_COMMON.IsCosignByAdd);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }

    /// <summary>
    /// 取得負責人員階層主管資料
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationA(Form025Data formData, out string OriSupervisor)
    {
        string coCode = formData.APP_EFORM_COMMON.Cocode;
        string applyDeptNo = formData.APP_EFORM_COMMON.ApplyDeptNO;
        string applyEmpNo = formData.APP_EFORM_COMMON.ApplyEmpNo;

        var bpChainId = "supers-3";//簽到總經理等級
        List<string> Users = _procSrv.GetFoodChainAllUsers(FORM_ID, coCode, bpChainId, applyDeptNo, applyEmpNo).Split(';').ToList();
        //將原取得階層主管工號儲存至主表{ OriSupervisor }
        var OriSupervisorNextUsers = string.Join(";", Users.ToArray());
        if (string.IsNullOrEmpty(OriSupervisorNextUsers)) OriSupervisorNextUsers = string.Empty;
        OriSupervisor = OriSupervisorNextUsers;

        var groupChairman = _procSrv.GetBPRoleUser(coCode, "GroupChairman"); //集董
        var ceo = _procSrv.GetFoodChainAllUsersInBpChainId(coCode, "supers-1", applyDeptNo, applyEmpNo).Split(';').ToList();
        var ceoRole = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "CEO");
        var viceChairman = _procSrv.GetFoodChainAllUsersInBpChainId(coCode, "supers-0", applyDeptNo, applyEmpNo).Split(';').ToList();
        var Chairman = _procSrv.GetBPRoleUser(coCode, "Chairman"); //董事長

        //若取得的所有簽核人員含有執行長級以上(執行長(CEO)、董事長(Chairman)及集董(GroupChairman))，則移除以上人員
        if (Users.Contains(groupChairman)) Users.Remove(groupChairman);
        Users.RemoveAll(x => ceo.Contains(x));
        if (Users.Contains(ceoRole)) Users.Remove(ceoRole);
        Users.RemoveAll(x => viceChairman.Contains(x));
        if (Users.Contains(Chairman)) Users.Remove(Chairman);

        var nextUsers = string.Join(";", Users.ToArray());

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;

    }

    /// <summary>
    /// 取得執行長節點資料
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationD(Form025Data formData)
    {
        var ceo = _procSrv.GetFoodChainAllUsersInBpChainId(formData.APP_EFORM_COMMON.Cocode, "supers-1", formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo).Split(';').Where(x => !string.IsNullOrEmpty(x)).ToList();
        var ceoRole = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "CEO");

        if (!ceo.Contains(ceoRole))
            ceo.Add(ceoRole);

        return string.Join(";", ceo);
    }

    /// <summary>
    /// 取得董事長節點資料
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationF(Form025Data formData, string OriSupervisor, string UpperTwoSupervisor = "")
    {
        List<string> Users = new List<string>();
        //副董事長
        var viceChairman = _procSrv.GetFoodChainAllUsersInBpChainId(formData.APP_EFORM_COMMON.Cocode, "supers-0", formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo).Split(';').Where(x => !string.IsNullOrEmpty(x)).ToList();
        var Chairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman"); //董事長
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董
        viceChairman.Remove(groupChairman);

        //2.若公開資訊種類 = 1(重大訊息) 或2(外部媒體報導) 或 3(新聞稿) 或(發起部門為稽核單位(00020) 且 公開資訊種類 = 0(一般訊息))，董事長(Chairman)及集董(GroupChairman)需簽核
        if ((Array.IndexOf(new string[] { "1", "2", "3" }, formData.FRM025.NoticeImportant) != -1) || UpperTwoSupervisor.Contains(Chairman) || (formData.APP_EFORM_COMMON.ApplyDeptNO == "00020") && formData.FRM025.NoticeImportant == "0")
        {
            Users.AddRange(viceChairman);
            if (!Users.Contains(Chairman)) Users.Add(Chairman);
            if (!Users.Contains(groupChairman)) Users.Add(groupChairman);
        }
        else
        {
            //1.A - 階層主管節點有副董事長、董事長(Chairman)或集董(GroupChairman)，移至此節點簽核
            Users.AddRange(viceChairman.Where(x => OriSupervisor.Contains(x)));
            if (OriSupervisor.Contains(Chairman) && !Users.Contains(Chairman)) Users.Add(Chairman);
            if (OriSupervisor.Contains(groupChairman) && !Users.Contains(groupChairman)) Users.Add(groupChairman);
        }

        var nextUsers = string.Join(";", Users.ToArray());

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;

    }

    /// <summary>
    /// 取得紀錄申請人員向上簽核2個人員的工號資料
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetUpperTwoSupervisor(Form025Data formData)
    {

        var bpChainId = "super2";//取得申請人員往上2個簽核人員的所有工號
        List<string> Users = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo).Split(';').ToList();

        var nextUsers = string.Join(";", Users.ToArray());

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;

    }

    #region UI Data

    #endregion

}