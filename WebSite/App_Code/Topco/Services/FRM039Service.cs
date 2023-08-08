using BPM.Client.ESB;
using iTextSharp.text;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Linq;
using System.ServiceModel.Channels;
using System.Web;
using Topco.DAL;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;

/// <summary>
/// FRM039Service 的摘要描述
/// </summary>
public class FRM039Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    private const string FORM_ID = "039";
    public FRM039Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
        _logSrv = new LogService();
    }

    /// <summary>
    /// 取得會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationH(Form039Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }
    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationA(Form039Data formData)
    {
        var bpChainId = "supers-6";//部經理
        var appendUserId = "";
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董
        if (formData.APP_EFORM_COMMON.Cocode == "T")
        {
            bpChainId = "supers-3";//總經理
        }
        else if (formData.APP_EFORM_COMMON.Cocode == "Z")
        {
            bpChainId = "supers-4";//副總經理   
        }

        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo, appendUserId);

        if (nextUsers.Split(';').Length > 1 && nextUsers.Contains(groupChairman))
        {
            nextUsers = string.Join(";", nextUsers.Split(';').Where(x => x != groupChairman));//略過集董
        }
        //if (Array.IndexOf(new String[] { "J07", "J10", "J17" }, formData.APP_EFORM_COMMON.Cocode) != -1 && nextUsers.Contains(groupChairman))
        //{
        //    nextUsers = string.Join(";", nextUsers.Split(';').Where(x => x != groupChairman));
        //}

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }

    #region UI Data
    /// <summary>
    /// 目前使用中的電腦週邊相關設備
    /// </summary>
    /// <param name="empno"></param>
    /// <param name="coCode"></param>
    /// <returns></returns>
    public DataTable getPCList(string empno, string coCode)
    {
        var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString);
        if (coCode == "T")//上海崇越
        {
            ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.SHDBConnString);
        }
        using (ee)
        {
            var sql = string.Format(@"select asno,asdesc,TO_CHAR(TO_DATE(getdate,'yyyymmdd'),'yyyy/mm/dd')getdate from dfx011 
                                      where keepuser=:Account  and asstatus='0' 
		                                    and substr(asno, 4,1) = 'D' and glsort in ('D','X')
                                    ");
            var sqlParams = new { Account = empno };
            return ee.ExecuteDataTable(sql, sqlParams);
        }
    }
    #endregion
}
