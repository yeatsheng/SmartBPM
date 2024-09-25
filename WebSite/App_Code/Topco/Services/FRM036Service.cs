using GleamTech.Cryptography;
using ICSharpCode.SharpZipLib.Zip;
using iTextSharp.text;
using Newtonsoft.Json;
using NPOI.OpenXmlFormats.Dml;
using System;
using System.Collections.Generic;
using System.Data;
using System.Diagnostics;
using System.IO;
using System.Linq;
using System.Runtime.ConstrainedExecution;
using System.Security.Policy;
using System.ServiceModel.Activities;
using System.Text;
using System.Web;
using System.Web.UI.Design.WebControls;
using System.Web.Util;
using Topco.DAL;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;
using XFormDesigner.Framework;

/// <summary>
/// FRM036Service 的摘要描述
/// </summary>
public class FRM036Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    public readonly IConfigService _config;
    private readonly SharedService _shareSrv;
    private const string FORM_ID = "036";
    private const string FORM_NO = "FRM036";
    private string OriSignUsers = "";
    private string OriSupervisor = "";
    private string CDeptNoLeaders = "";
    private string CDeptNoLeadersD = "";
    public FRM036Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
        _logSrv = new LogService();
        _config = new ConfigService();
    }
    public string EasyFlowId(UserInfoModel loginUser)
    {
        return new SharedService().GetEasyFlowSuperHashId(loginUser.UserID);
    }
    /// <summary>
    /// 取得會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationE(Form036Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }
    /// <summary>
    /// 取得原本原表單簽核人員的簽核資訊JSON格式
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    public string GetOriSignUsersD(Form036Data formData)
    {
        var result = new List<string>();
        var orisignuserslistall = new List<OriSignUsers>();
        var nextUsers = "";
        if (formData.FRM036_D1.Any())
        {
            foreach (var d1 in formData.FRM036_D1)
            {
                if (formData.FRM036.SystemId.Equals("2"))
                {
                    var url = d1.FormUrl;
                    if (url.Split('=')[0].Contains("tid"))
                        result = GetBPMFormHistoryUsers(url.Split('=')[1]).ToList();
                    else
                        result = GeteFormHistoryUsers(formData.APP_EFORM_COMMON.Cocode, d1.FormDocNo).ToList();
                }
                if (formData.FRM036.SystemId.Equals("1"))
                {
                    var cdeptnoleader = JsonConvert.DeserializeObject<CDeptNoLeaders[]>(CDeptNoLeadersD);
                    result = GetERPHistoryUsers(formData.APP_EFORM_COMMON.Cocode, d1.DocType, d1.FormDocNo).ToList();
                    foreach (var d2 in formData.FRM036_D2)
                    {
                        if (d1.DocType == d2.DocTypeD && d1.FormDocNo == d2.FormDocNoD)
                        {
                            foreach (var item in cdeptnoleader)
                            {
                                if (d2.OldCDeptNo.Equals(item.CDeptNo) || d2.NewCDeptNo.Equals(item.CDeptNo))
                                    result.Add(item.CDeptLeader);
                            }
                            result = result.Distinct().ToList();
                        }
                    }
                }
                if (formData.FRM036.SystemId.Equals("4"))
                {
                    result = GeteEasyFlowHistoryUsers(d1.DocType, d1.FormDocNo, formData.APP_EFORM_COMMON.ApplyEmpNo).ToList();                    
                }
                nextUsers = string.Join(";", result.ToArray());
                OriSignUsers orisignuserslist = new OriSignUsers { DocType = d1.DocType, FormInstID = d1.FormDocNo, EmpNo = nextUsers };
                orisignuserslistall.Add(orisignuserslist);
            }
        }
        var json = JsonConvert.SerializeObject(orisignuserslistall);
        return json;
    }
    /// <summary>
    /// 取得原本原表單簽核人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    public string GetOriSignUsers(Form036Data formData)
    {
        var applyempno = formData.APP_EFORM_COMMON.ApplyEmpNo;
        var eforminstids = new List<string>();
        var taskids = new List<string>();
        var k2= new List<string>();
        var bpm = new List<string>();
        var result = new List<string>();
        if (formData.FRM036_D1.Any())
        {
            foreach (var d1 in formData.FRM036_D1)
            {
                if (formData.FRM036.SystemId.Equals("2"))
                {
                    var url = d1.FormUrl;
                    if (url.Split('=')[0].Contains("tid"))
                        bpm = bpm.Union(GetBPMFormHistoryUsers(url.Split('=')[1])).ToList();
                    else
                        k2 = k2.Union(GeteFormHistoryUsers(formData.APP_EFORM_COMMON.Cocode, d1.FormDocNo)).ToList();                        
                    result = k2.Union(bpm).ToList();
                }
                if (formData.FRM036.SystemId.Equals("1"))
                {
                    var cdeptnoleader = JsonConvert.DeserializeObject<CDeptNoLeaders[]>(CDeptNoLeadersD);
                    result = result.Union(GetERPHistoryUsers(formData.APP_EFORM_COMMON.Cocode, d1.DocType, d1.FormDocNo)).ToList();
                    foreach (var d2 in formData.FRM036_D2)
                    {
                        if (d1.DocType == d2.DocTypeD && d1.FormDocNo == d2.FormDocNoD)
                        {
                            foreach (var item in cdeptnoleader)
                            {
                                if (d2.OldCDeptNo.Equals(item.CDeptNo) || d2.NewCDeptNo.Equals(item.CDeptNo))
                                    result.Add(item.CDeptLeader);
                            }
                            result = result.Distinct().ToList();
                        }
                    }
                }
                if (formData.FRM036.SystemId.Equals("4"))
                {
                    result = result.Union(GeteEasyFlowHistoryUsers(d1.DocType, d1.FormDocNo, formData.APP_EFORM_COMMON.ApplyEmpNo)).ToList();
                }
            }
        }        

        result.RemoveAll(x => x == applyempno);
        var nextUsers = string.Join(";", result.ToArray());
        OriSignUsers = nextUsers;
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }    
    /// <summary>
    /// 取得原本階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    public string GetOriSupervisor(Form036Data formData)
    {
        var bpChainId = GetBPChainID(formData.APP_EFORM_COMMON.Cocode, formData.FRM036.SystemId);
        var chairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman");//母公司董事長
        var nextUsers = "";
        var stationASigners = new List<string>();        

        //原表單簽核流程
        if (new List<string> { "2", "1", "4" }.Any(x => formData.FRM036.SystemId == x))
        {
            var orisignusers = !string.IsNullOrEmpty(formData.FRM036.OriSignUsers) ? formData.FRM036.OriSignUsers.Split(';').ToList() : OriSignUsers.Split(';').ToList();
            var fooldChainCeos = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, "supers-1", formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
            var fooldChainChairmans = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, "supers-0", formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
            var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董       
            var CeoChairman = new List<string>();
            foreach (var item in fooldChainCeos.Split(';').ToList())
                CeoChairman.Add(item);
            foreach (var item in fooldChainChairmans.Split(';').ToList())
                CeoChairman.Add(item);
            CeoChairman.Add(groupChairman);
            CeoChairman = CeoChairman.Distinct().ToList();

            bpChainId = "supers-3"; //預設簽核層級為總經理(supers-3)
            //若原表單簽核人員工號(OriSignUsers)欄位有執行長、董事長或集團董事長或系統類別 = WEB-ERP，則簽核層級改為執行長(supers-1)
            foreach (var item in CeoChairman)
            {
                if (orisignusers.Contains(item) || formData.FRM036.SystemId.Equals("1"))
                    bpChainId = "supers-1";
            }
            nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
            stationASigners = nextUsers.Split(';').ToList(); //階層主管簽核人員資料            
        }
        //非原表單簽核流程
        else
        {
            nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
            stationASigners = nextUsers.Split(';').ToList(); //階層主管簽核人員資料
            var laststationASigners = stationASigners.Last(); //階層主管最後一個簽核人員
            var applyempnoleader = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, "supers-6", formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo); //部級主管

            //若系統類別 = 3 (日週報系統) 且 最後一位簽核人與申請人部級主管相同 且 申請人部級主管非母公司董事長，則階層主管人員集合加上最後一位簽核人的直屬主管(即向上二階主管簽核)
            if (formData.FRM036.SystemId.Equals("3") && applyempnoleader.Equals(laststationASigners) && !applyempnoleader.Equals(chairman))
            {
                var laststationASignersleader = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, "supers-6", GetDeptNo(formData.APP_EFORM_COMMON.Cocode, laststationASigners), laststationASigners);
                stationASigners.Add(laststationASignersleader);
            }
        }
        nextUsers = string.Join(";", stationASigners.ToArray());
        //nextUsers = _procSrv.SortByBP(nextUsers);
        OriSupervisor = nextUsers;
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    public string GetCDeptNoLeaders(Form036Data formData)
    {
        return CDeptNoLeaders;
    }
    /// <summary>
    /// 取得WEB-ERP成本中心主管JSNO格式
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetCDeptNoLeadersD(Form036Data formData)
    {
        var cdeptnoleaderslistall = new List<CDeptNoLeaders>();
        var cdeptnoleaderslist = new CDeptNoLeaders();
        var deptno = new List<string>();
        var cdeptnoleaders = new List<string>();
        var leader = "";

        if (formData.FRM036_D1.Any())
        {
            foreach (var d1 in formData.FRM036_D1)
            {
                if (formData.FRM036.SystemId.Equals("1"))
                {
                    foreach (var d2 in formData.FRM036_D2)
                    {
                        deptno.Add(d2.OldCDeptNo);
                        deptno.Add(d2.NewCDeptNo);
                    }
                }               
            }
        }
        deptno = deptno.Distinct().ToList();
        foreach(var item in deptno)
        {
            leader = GetLeaderByDeptno(formData.APP_EFORM_COMMON.Cocode, item);
            cdeptnoleaderslist = new CDeptNoLeaders { CDeptNo = item, CDeptLeader = leader };
            cdeptnoleaderslistall.Add(cdeptnoleaderslist);
            cdeptnoleaders.Add(leader);
        }
        CDeptNoLeaders = string.Join(";", cdeptnoleaders.ToArray());
        var json = JsonConvert.SerializeObject(cdeptnoleaderslistall);
        CDeptNoLeadersD = json;
        return json;        
    }
    /// <summary>
    /// 取得原表單簽核人員的簽核資訊
    /// 簽核順序：原表單非階層主管與高階主管人員->階層主管->高階主管(執行長級以上)
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationF(Form036Data formData)
    {
        var oriSignUsers = !string.IsNullOrEmpty(formData.FRM036.OriSignUsers) ? formData.FRM036.OriSignUsers.Split(';').ToList() : OriSignUsers.Split(';').ToList(); //原本原簽核人
        var oriSupervisor = !string.IsNullOrEmpty(formData.FRM036.OriSupervisor) ? formData.FRM036.OriSupervisor.Split(';').ToList() : OriSupervisor.Split(';').ToList(); //原本階層主管

        if (oriSignUsers.Count == 0)
            return string.Join(";", oriSupervisor);

        var misAdmin = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, GetMisAdminBpRoleId(formData)); //I-MIS主管
        var misAdminLeader = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "MIS_Admin"); //H-資訊處主管
        var ceoRole = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "CEO");
        var chairmanRole = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman");    // 公司董事長
        var masterChairmanRole = _procSrv.GetBPRoleUser("A", "Chairman");                           // 母公司董事長
        var groupChairmanRole = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman");   // 集團董事長
        var fooldChainCeos = _procSrv.GetFoodChainAllUsersInBpChainId(formData.APP_EFORM_COMMON.Cocode, "supers-1", formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo).Split(';').ToList();
        var fooldChainChairmans = _procSrv.GetFoodChainAllUsersInBpChainId(formData.APP_EFORM_COMMON.Cocode, "supers-0", formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo).Split(';').ToList();

        //移除階層主管人員
        var newSignUsers = oriSignUsers.Except(oriSupervisor).ToList();
        var newSupervisor = new List<string>(oriSupervisor);
        //移除MIS主管的簽核角色及執行長簽核角色
        newSignUsers.RemoveAll(x => new List<string>() { "", misAdmin, misAdminLeader, ceoRole, formData.APP_EFORM_COMMON.ApplyEmpNo }.Contains(x)); //原表單簽核人移除I-MIS主管及H-資訊處主管
        newSupervisor.RemoveAll(x => new List<string>() { "", misAdmin, misAdminLeader, ceoRole }.Contains(x));
        //移除副董事長層級
        var removedLeader = new List<string>();
        foreach (var chairman in fooldChainChairmans)
        {
            if (newSignUsers.Contains(chairman) || newSupervisor.Contains(chairman))
            {
                newSignUsers.Remove(chairman);
                newSupervisor.Remove(chairman);
                removedLeader.Add(chairman);
            }
        }

        //移除董事長層級以上的角色
        if (newSignUsers.Contains(chairmanRole) || newSupervisor.Contains(chairmanRole))
        {
            newSignUsers.Remove(chairmanRole);
            newSupervisor.Remove(chairmanRole);
            if (!removedLeader.Contains(chairmanRole))
            {
                removedLeader.Add(chairmanRole);
            }
        }

        if (newSignUsers.Contains(masterChairmanRole) || newSupervisor.Contains(masterChairmanRole))
        {
            newSignUsers.Remove(masterChairmanRole);
            newSupervisor.Remove(masterChairmanRole);
            if (!removedLeader.Contains(masterChairmanRole))
            {
                removedLeader.Add(masterChairmanRole);
            }
        }

        if (newSignUsers.Contains(groupChairmanRole) || newSupervisor.Contains(groupChairmanRole))
        {
            newSignUsers.Remove(groupChairmanRole);
            newSupervisor.Remove(groupChairmanRole);
            if (!removedLeader.Contains(groupChairmanRole))
            {
                removedLeader.Add(groupChairmanRole);
            }
        }

        //以下重新加入
        //剩下的原表單簽核人過濾已離職人員
        var employeeQuit = new List<string>();
        foreach (var item in newSignUsers)
        {
            if (_procSrv.IsEmployeeQuit(formData.APP_EFORM_COMMON.Cocode, item))
            {
                employeeQuit.Add(item);
            }
        }
        //將離職人員移除
        newSignUsers = newSignUsers.Except(employeeQuit).ToList();


        //加入階層主管，最高層級只到執行長層級
        newSignUsers = newSignUsers.Concat(newSupervisor).ToList();

        //加入執行長角色
        if (oriSignUsers.Contains(ceoRole) || oriSupervisor.Contains(ceoRole))
        {
            if (!newSignUsers.Contains(ceoRole))
            {
                newSignUsers.Add(ceoRole);
            }
        }

        //加入組織線上的董事長
        foreach (string chairman in fooldChainChairmans)
        {
            if (removedLeader.Contains(chairman) && !newSignUsers.Contains(chairman))
            {
                newSignUsers.Add(chairman);
            }
        }

        if (removedLeader.Contains(chairmanRole) && !newSignUsers.Contains(chairmanRole))
        {
            newSignUsers.Add(chairmanRole);
        }

        if (removedLeader.Contains(masterChairmanRole) && !newSignUsers.Contains(masterChairmanRole))
        {
            newSignUsers.Add(masterChairmanRole);
        }

        if (removedLeader.Contains(groupChairmanRole) && !newSignUsers.Contains(groupChairmanRole))
        {
            newSignUsers.Add(groupChairmanRole);
        }

        return string.Join(";", newSignUsers);
    }
    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationA(Form036Data formData)
    {
        //var orisignusers = !string.IsNullOrEmpty(formData.FRM036.OriSignUsers) ? formData.FRM036.OriSignUsers.Split(';').ToList() : GetOriSignUsers(formData).Split(';').ToList(); //原本原簽核人       
        var nextUsers = "";
        //原本原簽核人為空
        //if (orisignusers[0].Equals(""))

        //有原表單簽核人的系統類別
        if(new List<string> { "2", "1", "4" }.Any(x => formData.FRM036.SystemId == x))
        {
            nextUsers = "";
        }
        //無原表單簽核人的系統類別
        else
        {
            nextUsers = !string.IsNullOrEmpty(formData.FRM036.OriSupervisor) ? formData.FRM036.OriSupervisor : OriSupervisor; //原本階層主管
        }
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    #region 原本原表單簽核人和階層主管取法
    /// <summary>
    /// 取得原表單簽核人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    //public string GetAllUsersInStationF(Form036Data formData)
    //{
    //    var leader = string.Empty;
    //    var fooldChainCeos = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, "supers-1", formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo).Split(';').ToList();
    //    var fooldChanChairmans = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, "supers-0", formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo).Split(';').ToList();
    //    var masterChairman = _procSrv.GetBPRoleUser("A", "Chairman"); //崇越董事長
    //    var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董
    //    var misadmin = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, GetMisAdminBpRoleId(formData)); //I-MIS主管
    //    var misadminleader = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "MIS_Admin"); //H-資訊處主管
    //    var orisignusers = !string.IsNullOrEmpty(formData.FRM036.OriSignUsers) ? formData.FRM036.OriSignUsers.Split(';').ToList() : GetOriSignUsers(formData).Split(';').ToList(); //原本原簽核人
    //    var orisupervisor = !string.IsNullOrEmpty(formData.FRM036.OriSupervisor) ? formData.FRM036.OriSupervisor.Split(';').ToList() : GetOriSupervisor(formData).Split(';').ToList(); //原本階層主管
    //    var newsignusers = orisignusers.Except(orisupervisor).ToList(); //過濾完階層主管的原簽核人
    //    var employeequit = new List<string>();
    //    newsignusers.RemoveAll(x => x == misadmin || x == misadminleader); //原表單簽核人移除I-MIS主管及H-資訊處主管
    //    newsignusers = newsignusers.Except(fooldChainCeos).Except(fooldChanChairmans).ToList(); //組織異動執行長和董事長會有多個
    //    newsignusers.RemoveAll(x => x == masterChairman || x == groupChairman); //高階主管移到階層主管剩下的就是原簽核人

    //    //取得原表單簽核人已離職的人員
    //    foreach (var item in newsignusers)
    //    {
    //        if (_procSrv.IsEmployeeQuit(formData.APP_EFORM_COMMON.Cocode, item, out leader))
    //        {
    //            employeequit.Add(item);
    //        }
    //    }
    //    //將離職人員移除
    //    newsignusers = newsignusers.Except(employeequit).ToList();

    //    var nextUsers = string.Join(";", newsignusers.ToArray());
    //    nextUsers = _procSrv.SortByBP(nextUsers);
    //    if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
    //    return nextUsers;
    //}
    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    //public string GetAllUsersInStationA(Form036Data formData)
    //{
    //    var orisignusers = !string.IsNullOrEmpty(formData.FRM036.OriSignUsers) ? formData.FRM036.OriSignUsers.Split(';').ToList() : GetOriSignUsers(formData).Split(';').ToList(); //原本原簽核人
    //    var stationASigners = !string.IsNullOrEmpty(formData.FRM036.OriSupervisor) ? formData.FRM036.OriSupervisor.Split(';').ToList() : GetOriSupervisor(formData).Split(';').ToList(); //原本階層主管
    //    var fooldChainCeos = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, "supers-1", formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo).Split(';').ToList();
    //    var fooldChanChairmans = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, "supers-0", formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo).Split(';').ToList();
    //    var masterChairman = _procSrv.GetBPRoleUser("A", "Chairman"); //崇越董事長
    //    var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董
    //    //若原表單簽核人員工號(OriSignUsers)欄位有執行長且階層主管人員集合沒有，則階層主管人員集合加入執行長工號
    //    foreach(var item in fooldChainCeos)
    //    {
    //        if (orisignusers.Contains(item) && !stationASigners.Contains(item))
    //            stationASigners.Add(item);
    //    }
    //    //若原表單簽核人員工號(OriSignUsers)欄位有董事長且階層主管人員集合沒有，則階層主管人員集合加入董事長工號
    //    foreach(var item in fooldChanChairmans)
    //    {
    //        if (orisignusers.Contains(item) && !stationASigners.Contains(item))
    //            stationASigners.Add(item);
    //    }
    //    //若原表單簽核人員工號(OriSignUsers)欄位有母公司(A)董事長且階層主管人員集合沒有，則階層主管人員集合加入母公司(A)董事長工號
    //    if (orisignusers.Contains(masterChairman) && !stationASigners.Contains(masterChairman))
    //        stationASigners.Add(masterChairman);
    //    //若原表單簽核人員工號(OriSignUsers)欄位有集團董事長且階層主管人員集合沒有，則階層主管人員集合加入集團董事長工號
    //    if (orisignusers.Contains(groupChairman) && !stationASigners.Contains(groupChairman))
    //        stationASigners.Add(groupChairman);

    //    var nextUsers = string.Join(";", stationASigners.ToArray());
    //    //nextUsers = _procSrv.SortByBP(nextUsers);
    //    if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
    //    return nextUsers;
    //}
    #endregion
    /// <summary>
    /// 取得Mis主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetMisAdminBpRoleId(Form036Data formData)
    {
        return GetBPRoleID(formData.APP_EFORM_COMMON.Cocode, formData.FRM036.SystemId);
    }
    /// <summary>
    /// 取得階層主管關卡簽核層級
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="systemid"></param>
    /// <returns></returns>
    public string GetBPChainID(string cocode, string systemid)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"SELECT BPChainID FROM FRM036_R1 WHERE Status = 'Y' AND CoCode = @CoCode AND SystemId=@SystemId");
            dynamic sqlParams = new System.Dynamic.ExpandoObject();
            sqlParams.CoCode = cocode;
            sqlParams.SystemId = systemid;
            var result = ee.ExecuteScalar(sql, sqlParams);
            if (result == null)
            {
                sqlParams.CoCode = "*";
                result = ee.ExecuteScalar(sql, sqlParams);
            }
            return result != null ? result.ToString() : string.Empty;
        }
    }
    /// <summary>
    /// 取得MIS主管關卡簽核角色
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="systemid"></param>
    /// <returns></returns>
    public string GetBPRoleID(string cocode, string systemid)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"SELECT BPRoleID FROM FRM036_R1 WHERE Status = 'Y' AND CoCode = @CoCode AND SystemId=@SystemId");
            dynamic sqlParams = new System.Dynamic.ExpandoObject();
            sqlParams.CoCode = cocode;
            sqlParams.SystemId = systemid;
            var result = ee.ExecuteScalar(sql, sqlParams);
            if (result == null)
            {
                sqlParams.CoCode = "*";
                result = ee.ExecuteScalar(sql, sqlParams);
            }
            return result != null ? result.ToString() : string.Empty;
        }
    }
    /// <summary>
    /// 取得部門資訊
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="empno"></param>
    /// <returns></returns>
    public string GetDeptNo(string cocode, string empno)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = string.Format(@"select deptno from dcd003$master where cocode=:cocode and empno=:empno");
            var sqlParams = new { cocode = cocode, empno = empno };
            var result = ee.ExecuteScalar(sql, sqlParams);
            return result != null ? result.ToString() : string.Empty;
        }
    }
    /// <summary>
    /// 取得BPM原表單簽核人員
    /// </summary>
    /// <param name="taskid"></param>
    /// <returns></returns>
    public List<string> GetBPMFormHistoryUsers(string taskid)
    {
        var dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = @"
	                  select TaskID, OwnerAccount
	                  from BPMDB.dbo.BPMInstProcSteps 
	                  where TaskID = @TaskID and HumanStep = 1 and CHARINDEX('sys',SelAction) = 0
                      order by StepID";
            dynamic sqlParams = new System.Dynamic.ExpandoObject();
            sqlParams.TaskID = taskid;
            dt = ee.ExecuteDataTable(sql, sqlParams);
        }
        var result = dt.AsEnumerable().Select(r => r.Field<string>("OwnerAccount")).Distinct().ToList();
        return result;
    }
    /// <summary>
    /// 取得K2原表單簽核人員
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="eFormInstID"></param>
    /// <returns></returns>
    public List<string> GeteFormHistoryUsers(string cocode , string eFormInstID)
    {
        var dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
        {
            var sql = string.Format(@"select cocode + '_' + eFormInstID as TaskID, xuser as OwnerAccount
                      from APP_EFORM_HISTORY 
                      where cocode = @cocode and eFormInstID = @eforminstid
                      order by id");
            dynamic sqlParams = new System.Dynamic.ExpandoObject();
            sqlParams.cocode = cocode;
            sqlParams.eforminstid = eFormInstID;
            dt = ee.ExecuteDataTable(sql, sqlParams);
        }
        var result = dt.AsEnumerable().Select(r => r.Field<string>("OwnerAccount")).Distinct().ToList();
        return result;
    }
    /// <summary>
    /// 取得WEB-ERP原表單簽核人員
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="doctype"></param>
    /// <param name="docno"></param>
    /// <returns></returns>
    public List<string> GetERPHistoryUsers(string cocode, string doctype,string docno)
    {
        var dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString,cocode))
        {
            var sql = string.Format(@"with s as (select s.cocode,s.eFormInstID,s.xuser from APP_EFORM_HISTORY s where s.cocode = :cocode and doc_type = :doctype and s.eFormInstID = :docno
            and id>=(select max(id) FROM APP_EFORM_HISTORY where cocode=s.cocode and doc_type=s.doc_type and eFormInstID=s.eFormInstID and eFormAction in('START','RESTART')) order by s.ID)
            SELECT s.cocode || '_' || s.eFormInstID AS TaskID,s.xuser AS OwnerAccount
            FROM s");
            dynamic sqlParams = new System.Dynamic.ExpandoObject();
            sqlParams.cocode = cocode;
            sqlParams.doctype = doctype;
            sqlParams.docno = docno;
            dt = ee.ExecuteDataTable(sql, sqlParams);
        }
        var result = dt.AsEnumerable().Select(r => r.Field<string>("OwnerAccount")).Distinct().ToList();
        return result;
    }
    /// <summary>
    /// 取得EF原表單簽核人員
    /// </summary>
    /// <param name="EFDocType"></param>
    /// <param name="EFDocNo"></param>
    /// <param name="empno"></param>
    /// <returns></returns>
    public List<string> GeteEasyFlowHistoryUsers(string EFDocType, string EFDocNo, string empno)
    {
        var result = new List<string>();
        var sql = string.Format(@"SELECT resdd.resdd007 FROM resdd JOIN resak ON resdd.resdd007 = resak.resak001
                  WHERE resdd001 = @DocType and resdd002 = @DocNo AND resdd015 in (2,3,4)  AND ( resak.resak898 is null
                  or resak.resak898 = '' or (resak.resak898 > CONVERT(nvarchar(8), GETDATE(), 112)) )
                  AND resdd.resdd007 <> @EmpNo order by resdd.resdd009");
        var sqlParams = new { DocType = EFDocType, DocNo = EFDocNo, EmpNo = empno };
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EasyFlowConnString))
        {
            var dt = ee.ExecuteDataTable(sql, sqlParams);
            result = dt.AsEnumerable().Select(r => r.Field<string>("resdd007")).Distinct().ToList();            
        }
        return result;
    }
    /// <summary>
    /// 取得集董前一個簽核人
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    public string ReportToPreSigner(Form036Data formData)
    {
        var reporttopresigner = "";
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董
        List<string> stationASigners = GetAllUsersInStationA(formData).Split(';').ToList(); //階層主管簽核人員資料
        for (var i = 0; i < stationASigners.Count; i++)
        {
            if (stationASigners[i].Equals(groupChairman) && !i.Equals(0))
                reporttopresigner = stationASigners[i - 1];
        }
        return reporttopresigner;
    }
    #region UI Data
    /// <summary>
    /// 取得系統類別資料
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public IEnumerable<FRM036_R1> GetSystem(string cocode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"SELECT SystemId, SystemName FROM FRM036_R1 WHERE Status = 'Y' AND CoCode=@CoCode ORDER BY OrderNo");
            dynamic sqlParams = new System.Dynamic.ExpandoObject();
            sqlParams.CoCode = cocode;
            var result = new List<FRM036_R1>().AsEnumerable();
            result = ee.Query<FRM036_R1>(sql, sqlParams);
            if (!result.Any())
            {
                sqlParams.CoCode = "*";
                result = ee.Query<FRM036_R1>(sql, sqlParams);
            }
            return result;
        }
    }
    /// <summary>
    /// 取得系統名稱資料
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public IEnumerable<FRM036_R4> GetPlatForm(string cocode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"SELECT PlatFormId, PlatFormName FROM FRM036_R4 WHERE CoCode = @CoCode ORDER BY OrderNo");
            dynamic sqlParams = new System.Dynamic.ExpandoObject();
            sqlParams.CoCode = cocode;
            var result = new List<FRM036_R4>().AsEnumerable();
            result = ee.Query<FRM036_R4>(sql, sqlParams);
            if (!result.Any())
            {
                sqlParams.CoCode = "*";
                result = ee.Query<FRM036_R4>(sql, sqlParams);
            }
            return result;
        }
    }
    /// <summary>
    /// 取得原始資料和異動資料控件資訊
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="systemid"></param>
    /// <param name="systemsubId"></param>
    /// <returns></returns>
    public DataTable GetControl(string cocode,string systemid,string systemsubId)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = string.Format(@"select ChangeColumnType, ChangeColumnName, ChangeColumnKey, SourceControlType,ChangeControlType from TOPCO_BPM.dbo.FRM036_R3 where ((StartDate IS NULL AND EndDate IS NULL) OR (StartDate IS NULL AND GETDATE() < EndDate) OR (EndDate IS NULL AND GETDATE() > StartDate) OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate)) AND CoCode=@CoCode AND SystemId = @SystemId AND SystemSubId = @SystemSubId order by OrderNo asc");
            dynamic sqlParams = new System.Dynamic.ExpandoObject();
            sqlParams.CoCode = cocode;
            sqlParams.SystemId = systemid;
            sqlParams.SystemSubId = systemsubId;
            var result = new DataTable();
            result = ee.ExecuteDataTable(sql, sqlParams);
            if (result.Rows.Count.Equals(0))
            {
                sqlParams.CoCode = "*";
                result = ee.ExecuteDataTable(sql, sqlParams);
                if (result.Rows.Count.Equals(0))
                {
                    sqlParams.CoCode = "*";
                    sqlParams.SystemId = "*";
                    sqlParams.SystemSubId = "*";
                    result = ee.ExecuteDataTable(sql, sqlParams);
                }
            }
            return result;
        }
    }
    /// <summary>
    /// 取得會簽幕僚單位資訊
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public IEnumerable<CoSignDialogSelectModel> GetCoSign(string cocode)
    {
        var Account_Admin = _procSrv.GetBPRoleUser(cocode, "Account_Admin"); //會計
        var Financial_admin = _procSrv.GetBPRoleUser(cocode, "Financial_admin"); //財務
        var sql = "";
        var sqlParams = new { cocode = cocode };
        List<string> empno = new List<string>() { "'" + Account_Admin + "'", "'" + Financial_admin + "'" };
        var empnos = string.Join(",", empno.ToArray());
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            sql = string.Format(@"select deptabbv||' '||empname DisplayText,empno,empname from(select case when B.deptno='00180' then '財務單位' else '會計單位' end deptabbv,A.empno, A.empnamec as EmpName from dcd003$master A,dcd002$master B where B.cocode=:cocode and B.status='1' and B.cocode=A.cocode and B.leader=A.empno and A.quitdate is null and A.empno in (" + empnos + ") and B.deptno in ('00180','00220') order by B.deptno)");
            return ee.Query<CoSignDialogSelectModel>(sql, sqlParams);
        }
    }

    /// <summary>
    /// 取得表單類別
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="suser"></param>
    /// <returns></returns>
    public DataTable GetDocType(string cocode,string suser,string systemid)
    {
        var sql = "";
        var sqlParams = new { Cocode = cocode, SUser = suser };
        var dt = new DataTable();
        systemid = !string.IsNullOrEmpty(systemid) ? systemid : "";
        if (systemid.Equals("2"))
        {
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
            {
                sql = string.Format(@"with BPM_BASE as (
	                  SELECT e.Cocode, e.FormInstID, e.Folio
	                  FROM [TOPCO_BPM].[dbo].[APP_EFORM_COMMON] e
	                  inner join BPMDB.dbo.BPMInstTasks t on t.TaskID = e.TaskID
	                  WHERE e.Cocode = '{0}' and e.SUser = '{1}' and t.State = N'Approved' ),
                      BPM as (
	                  select distinct Left(REPLACE(FormInstID, Cocode + '.', ''), CHARINDEX('.', REPLACE(FormInstID, Cocode + '.', ''), 1) - 1) as eFormID
	                  from BPM_BASE
	                  where CHARINDEX('.', REPLACE(FormInstID, Cocode + '.', ''), 1) > 0),
                      K2_BASE as (
	                  select ROW_NUMBER() over (partition by eFormID order by len(eFormName) asc) as rowNum, *
	                  from [TOPCO_EFORM].[dbo].[APP_EFORM]
	                  where Status = '1' and Cocode = '{0}'),
                      K2 as (
	                  select distinct DocID as formid
	                  from [TOPCO_EFORM].[dbo].[APP_EFORM_HISTORY]
	                  where Cocode = '{0}' and SUser = '{1}' and eFormAction = N'START' and eFormStatus = N'FILED')
                      select distinct eFormID as doc_type, eFormName,eFormID+' '+eFormName as doc_type_desc
                      from K2_BASE a inner join (
	                  select * from K2
	                  union
	                  select * from BPM
                      )b on rowNum = 1 and a.eFormID=b.formid
                      order by eFormID", cocode, suser);
                dt = ee.ExecuteDataTable(sql, sqlParams);
            }
        }
        else if (systemid.Equals("1"))
        {
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString,cocode))
            {
                sql = string.Format(@"select distinct a.doc_type || ' ' || b.doc_desc as doc_type_desc,a.doc_type, b.doc_desc
                      from APP_EFORM_HISTORY a, dcd802 b
                      where a.cocode=b.cocode and a.doc_type=b.doc_type and a.cocode=:Cocode
                      order by a.doc_type");
                dt = ee.ExecuteDataTable(sql, sqlParams);
            }
        }
        else if (systemid.Equals("4"))
        {
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EasyFlowConnString))
            {
                sql = string.Format(@"SELECT DISTINCT resdd.resdd001 as doc_type, resca.resca003 as doc_type_desc
                      FROM resdd
                      INNER JOIN resda
                      ON resdd.resdd001 = resda.resda001 AND resdd.resdd002 = resda.resda002
                      INNER JOIN resak
                      ON resda.resda016 = resak.resak001
                      INNER JOIN resca
                      ON resdd.resdd001 = resca.resca001
                      WHERE 1 = 1
	                  AND (resda.resda020 = 3 AND resda.resda021 = 2) 
	                  AND replace(substring(case when resda.resda065 is null or resda.resda065 ='' then resak.resak015 else resda.resda065 END,1,3),'XX','') = @Cocode
	                  AND (resak.resak001 = @SUser)");
                dt = ee.ExecuteDataTable(sql, sqlParams);
            }
        }

        return dt;
    }
    /// <summary>
    /// 取得原表單資料
    /// </summary>
    /// <param name="type"></param>
    /// <param name="cocode"></param>
    /// <param name="empno"></param>
    /// <param name="formid"></param>
    /// <param name="start"></param>
    /// <param name="end"></param>
    /// <param name="forminstid"></param>
    /// <returns></returns>
    public DataTable GetFormData(string type, string cocode, string empno, string formid, DateTime start, DateTime end, string forminstid ,DateTime date,string systemsubid)
    {
        var sql = "";
        dynamic sqlParams = new System.Dynamic.ExpandoObject();
        sqlParams.CoCode = cocode;
        sqlParams.Suser = empno;
        sqlParams.FormId = formid;
        sqlParams.StartDate = start;
        sqlParams.EndDate = end;
        sqlParams.FormInstID = forminstid;
        var dt = new DataTable();
        var forminstidstr = "";
        var k2forminstidstr = "";
        if (type.Equals("2"))
        {
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
            {
                forminstidstr = !forminstid.Equals("0") ? " and e.FormInstID = @FormInstID " : "";
                k2forminstidstr = !forminstid.Equals("0") ? " and eFormInstID = @FormInstID " : "";
                sql = string.Format(@"with BPM as (
                      SELECT e.Cocode as CoCode, e.FormInstID, (e.ApplyEmpName + '::' + e.Folio) as Folio,'/BPM/yzsoft/forms/Read.aspx?tid='+CONVERT(varchar(10), t.TaskID) as FormUrl
                      FROM [TOPCO_BPM].[dbo].[APP_EFORM_COMMON] e
                      inner join BPMDB.dbo.BPMInstTasks t on t.TaskID = e.TaskID
                      WHERE t.State = N'Approved' and e.Cocode = @CoCode and e.SUser = @SUser
		              and Left(REPLACE(e.FormInstID, e.Cocode + '.', ''), CASE WHEN (CHARINDEX('.', REPLACE(e.FormInstID, e.Cocode + '.', ''), 1) - 1) < 0 THEN 0 ELSE (CHARINDEX('.', REPLACE(e.FormInstID, e.Cocode + '.', ''), 1) - 1) END) = @FormId
		              and Convert(nvarchar(10), e.ApplyDate, 111) >= @StartDate
		              and Convert(nvarchar(10), e.ApplyDate, 111) <= @EndDate
		              {0}),K2 as (
                      select CoCode, eFormInstID as FormInstID, eFormInstFolio as Folio,ItemClient+'?FormStatus=FILED&FormInstSN='+eFormInstID+'&cocode='+CoCode as FormUrl
                      from [TOPCO_EFORM].[dbo].APP_EFORM_HISTORY
                      where eFormAction = N'START' and eFormStatus = N'FILED' 
		              and Cocode = @CoCode and SUser = @Suser and DocID = @FormId
		              and Convert(nvarchar(12), SDateTime, 111) >= @StartDate
		              and Convert(nvarchar(12), SDateTime, 111) <= @EndDate
		              {1})
                      select * from BPM
                      union
                      select * from K2", forminstidstr, k2forminstidstr);
                dt = ee.ExecuteDataTable(sql, sqlParams);
            }
        }
        else if (type.Equals("1"))
        {
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString,cocode))
            {
                sqlParams.StartDate = start.ToString("yyyyMMdd");
                sqlParams.EndDate = end.ToString("yyyyMMdd");
                sqlParams.FormInstID = "%" + forminstid + "%";
                forminstidstr = !forminstid.Equals("0") ? " and eFormInstID like :FormInstID " : "";
                sql = string.Format(@"select A.cocode OriCocode, A.cocode, A.eforminstid as FormInstID, A.id, A.eforminstfolio as Folio, A.ItemClient||'?FormStatus='||A.EFORMSTATUS||'&'||'FormAction='||A.EFORMACTION||'&'||'FormInstSN='||A.EFORMINSTID||'&'||'ProcInstID='||A.PROCINSTID||'&'||'doc_type='||A.DOC_TYPE||'&'||'cocode='||A.COCODE as FormUrl,
                      A.suser, A.susername, to_char(A.sdatetime,'yyyyMMdd') as sdatetime, A.xuser, A.xusername,to_char(A.xdatetime,'yyyyMMdd') as xdatetime, 
                      A.eformaction, A.procinstid, A.actinstid, A.itemclient, A.eformstatus, 
                      A.priority, A.doc_type, A.nextuser, A.nextusername
                      from APP_EFORM_HISTORY A, (select procinstid,max(id) max_id
                      from APP_EFORM_HISTORY
                      group by procinstid) B
                      where A.procinstid=B.procinstid and A.id=B.max_id
                      and A.cocode=:CoCode and doc_type=:FormId and eFormStatus='FILED'
                      and ( 
                      A.suser = :Suser
                      or  A.suser in (select empno from dcd003 where cocode= A.cocode
                      and deptno = (select deptno from dcd003 where empno = :Suser and  cocode= A.cocode ) 
                      and quitdate is not null))
                      {0}
                      and to_char(SDateTime,'yyyyMMdd') >= :StartDate
                      and to_char(SDateTime,'yyyyMMdd') <= :EndDate", forminstidstr);
                dt = ee.ExecuteDataTable(sql, sqlParams);
            }
        }
        else if (type.Equals("4"))
        {
            var EasyFlowURL = _config.GetSetting("EasyFlowURL");
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EasyFlowConnString))
            {
                forminstidstr = !forminstid.Equals("0") ? " and resdd.resdd002 = @FormInstID " : "";
                sql = string.Format(@"SELECT A.* 
                      FROM (
	                  SELECT DISTINCT replace(substring(case when resda.resda065 is null or resda.resda065 ='' then resak.resak015 else resda.resda065 END,1,3),'XX','') as CoCode,
		              resdd.resdd001 as FormID, resca.resca003 as FormName, resdd.resdd002 as FormInstID,	
		              resda.resda031 as Folio, '{1}/EFNET/sso/sso_entry.aspx?Action=EIP&FormStatus=Display&ProgramId='+resdd.resdd001+'&SheetNo='+resdd.resdd002+'' as FormUrl,
		              Convert(nvarchar(12), Convert(DateTime, resda.resda015), 111) as SDateTime, Convert(nvarchar(12), Convert(DateTime, resda.resda015), 111) as XDateTime,  
		              resak.resak002 as SUserName, resak.resak001 as SUser
	                  FROM resdd
	                  INNER JOIN resda ON resdd.resdd001 = resda.resda001 AND resdd.resdd002 = resda.resda002
	                  INNER JOIN resak ON resda.resda016 = resak.resak001
	                  INNER JOIN resca ON resdd.resdd001 = resca.resca001
	                  WHERE 1 = 1
		              AND (resda.resda020 = 3 AND resda.resda021 = 2) 
		              AND replace(substring(case when resda.resda065 is null or resda.resda065 ='' then resak.resak015 else resda.resda065 END,1,3),'XX','') = @CoCode
		              AND resak.resak001 = @Suser
		              AND resdd.resdd001 = @FormId
		              AND Convert(nvarchar(12), Convert(DateTime, resda.resda015), 111) >= @StartDate
		              AND Convert(nvarchar(12), Convert(DateTime, resda.resda015), 111) <= @EndDate
		              {0}) A", forminstidstr, EasyFlowURL);
                dt = ee.ExecuteDataTable(sql, sqlParams);
            }
        }
        else if (type.Equals("3"))
        {
            dt = GetReportNo(cocode, empno, date.ToString("yyyyMMdd"), systemsubid,"OLD");
        }
        return dt;
    }
    /// <summary>
    /// 取得成本中心資訊
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetCostCentre(string cocode)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString,cocode))
        {
            var sql = string.Format(@"select deptno,deptabbv,deptno||' '||deptabbv deptno_deptabbv,deptnamec,deptnamee
                      from dcd002 where cocode=:cocode and status='1' order by deptno");
            var sqlParams = new { cocode = cocode };
            return ee.ExecuteDataTable(sql, sqlParams);
        }
    }
    /// <summary>
    /// 取得日週報資訊
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="empno"></param>
    /// <param name="date"></param>
    /// <param name="systemsubid"></param>
    /// <returns></returns>
    public DataTable GetReportNo(string cocode, string empno, string date,string systemsubid,string type)
    {
        var sql = "";
        dynamic sqlParams = new System.Dynamic.ExpandoObject();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.MYRPTConnString))
        {
            if (systemsubid.Equals("1"))
            {
                sql = string.Format(@"select DAILY_NO as REPORT_NO, SOP_DESC_C, (SOP_DESC_C || ' ' || TO_CHAR(TO_DATE(DOC_DATE,'yyyyMMdd'),'YYYY/MM/DD')) as ORIDATA from tdr_master where cocode=:cocode and empno=:empno and  doc_date =:docdate and Status = 'N' and leave_hr is null and serino is null order by DAILY_NO asc");
                sqlParams = new { docdate = date, cocode = cocode, empno = empno };
            }
            //建越工程和光宇工程的選項值預設都一樣，再依照公司別撈取對應資料
            else if (systemsubid.Equals("3"))
            {
                sql = cocode.Equals("H") ? string.Format(@"select tdr_master.DAILY_NO as REPORT_NO,DPJ240.PROJNO as PROJNO , tdr_master.SOP_DESC_C, (tdr_master.SOP_DESC_C || ' ' || TO_CHAR(TO_DATE(tdr_master.DOC_DATE,'yyyyMMdd'),'YYYY/MM/DD')) as ORIDATA from tdr_master inner join DPJ240 on  tdr_master.COCODE = DPJ240.COCODE  and tdr_master.EMPNO = DPJ240.EMPNO and tdr_master.DOC_DATE = DPJ240.DOC_DATE and tdr_master.DAILY_NO = DPJ240.DAILY_NO where tdr_master.cocode=:cocode and tdr_master.empno=:empno and  tdr_master.doc_date =:docdate and tdr_master.Status = 'N' and tdr_master.leave_hr is null and tdr_master.serino is null and DPJ240.STATUS not in ('T', 'D') order by tdr_master.DAILY_NO asc")
                    : string.Format(@"select tdr_master.DAILY_NO as REPORT_NO,DPJ23_master.PROJNO as PROJNO , tdr_master.SOP_DESC_C, (tdr_master.SOP_DESC_C || ' ' || TO_CHAR(TO_DATE(tdr_master.DOC_DATE,'yyyyMMdd'),'YYYY/MM/DD')) as ORIDATA from tdr_master inner join DPJ23_master on  tdr_master.COCODE = DPJ23_master.COCODE  and tdr_master.EMPNO = DPJ23_master.EMPNO and tdr_master.DOC_DATE = DPJ23_master.DOC_DATE and tdr_master.DAILY_NO = DPJ23_master.DAILY_NO where tdr_master.cocode=:cocode and tdr_master.empno=:empno and  tdr_master.doc_date =:docdate and tdr_master.Status = 'N' and tdr_master.leave_hr is null and tdr_master.serino is null and DPJ23_master.STATUS not in ('T', 'D') order by tdr_master.DAILY_NO asc");
                sqlParams = new { docdate = date, cocode = cocode, empno = empno };
            }
            else if (systemsubid.Equals("4"))
            {
                sql = string.Format(@"select tdr_master.DAILY_NO as REPORT_NO,pjr_master.PROJNO as PROJNO , tdr_master.SOP_DESC_C, (tdr_master.SOP_DESC_C || ' ' || TO_CHAR(TO_DATE(tdr_master.DOC_DATE,'yyyyMMdd'),'YYYY/MM/DD')) as ORIDATA from tdr_master inner join pjr_master on  tdr_master.COCODE = pjr_master.COCODE  and tdr_master.EMPNO = pjr_master.EMPNO and tdr_master.DOC_DATE = pjr_master.DOC_DATE and tdr_master.DAILY_NO = pjr_master.DAILY_NO where tdr_master.cocode=:cocode and tdr_master.empno=:empno and  tdr_master.doc_date =:docdate and tdr_master.Status = 'N' and tdr_master.leave_hr is null and tdr_master.serino is null and pjr_master.STATUS not in ('T', 'D') order by tdr_master.DAILY_NO asc");
                sqlParams = new { docdate = date, cocode = cocode, empno = empno };
            }
            else
            {
                //週報已繳交的週報SQL語法(原資料)
                if (type.Equals("OLD"))
                {
                    sql = string.Format(@"select WEEKLY_NO as REPORT_NO, YY, WEEK_NO, SDATE, EDATE, (YY || N' 年 第' || WEEK_NO || N'週(' || SDATE || N'~' || EDATE || N')') as ORIDATA from tdr_weekly_master where Status = 'N' and yy = :year and cocode=:cocode and empno=:empno order by WEEK_NO desc");
                    sqlParams = new { year = DateTime.Now.ToString("yyyy"), cocode = cocode, empno = empno };
                }
                //週報異動資料欄位的週數下拉選單內容
                else
                {
                    sql = string.Format(@"select distinct YY, WEEK_NO, SDATE, EDATE,(YY || N' 年 第' || WEEK_NO || N'週(' || SDATE || N'~' || EDATE || N')') as ORIDATA from tdr_weekly_master where yy=:year and cocode=:cocode order by WEEK_NO desc");
                    sqlParams = new { year = DateTime.Now.ToString("yyyy"), cocode = cocode };
                }
            }
            return ee.ExecuteDataTable(sql, sqlParams);
        }
    }
    /// <summary>
    /// 取得原始資料工作項目資訊
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="empno"></param>
    /// <param name="date"></param>
    /// <param name="projno"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns>
    public DataTable GetWorkData(string cocode,string empno,string date,string projno,string reportno, UserInfoModel loginUser)
    {
        var sql = "";
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.MYRPTConnString))
        {
            if (cocode.Equals("H"))
            {
                sql = string.Format(@"select DPJ245.DOC_DATE,DPJ245.PROJNO, DPJ245.SERINO, DPJ245.SEQ, DPJ245.JOB_TYPE, DPJ245.WK_TYPE, DPJ245.WK_HOUR, DPJ240.MEMO_JOB, DPJ240.MEMO_MATE from DPJ245 
                      inner join DPJ240 on DPJ245.COCODE = DPJ240.COCODE and DPJ245.SERINO = DPJ240.SERINO and DPJ245.DOC_DATE = DPJ240.DOC_DATE 
		              where DPJ245.COCODE = :cocode and DPJ240.EMPNO = :empno and DPJ245.DOC_DATE = :docdate and DPJ245.PROJNO= :projno and DPJ240.DAILY_NO= :reportno
                      and DPJ240.STATUS not in ('T', 'D') order by DPJ245.SERINO, DPJ245.SEQ asc");
            }
            else if (cocode.Equals("J23"))
            {
                sql = string.Format(@"select DPJ23_detail.DOC_DATE,DPJ23_detail.PROJNO, DPJ23_detail.SERINO, DPJ23_detail.SEQ, DPJ23_detail.JOB_TYPE, DPJ23_detail.WK_TYPE, DPJ23_detail.WK_HOUR, DPJ23_master.MEMO_JOB, DPJ23_master.MEMO_MATE from DPJ23_detail 
                      inner join DPJ23_master on DPJ23_detail.COCODE = DPJ23_master.COCODE and DPJ23_detail.SERINO = DPJ23_master.SERINO and DPJ23_detail.DOC_DATE = DPJ23_master.DOC_DATE 
		              where DPJ23_detail.COCODE = :cocode and DPJ23_master.EMPNO = :empno and DPJ23_detail.DOC_DATE = :docdate and DPJ23_detail.PROJNO= :projno and DPJ23_master.DAILY_NO= :reportno
                      and DPJ23_master.STATUS not in ('T', 'D') order by DPJ23_detail.SERINO, DPJ23_detail.SEQ asc");
            }
            else
            {
                sql = string.Format(@"select pjr_detail.DOC_DATE,pjr_detail.PROJNO, pjr_detail.SERINO, pjr_detail.SEQ, pjr_detail.JOB_TYPE, pjr_detail.WK_TYPE, pjr_detail.WK_HOUR, pjr_master.MEMO_JOB, pjr_master.MEMO_MATE from pjr_detail 
                      inner join pjr_master on pjr_detail.COCODE = pjr_master.COCODE and pjr_detail.SERINO = pjr_master.SERINO and pjr_detail.DOC_DATE = pjr_master.DOC_DATE 
		              where pjr_detail.COCODE = :cocode and pjr_master.EMPNO = :empno and pjr_detail.DOC_DATE = :docdate and pjr_detail.PROJNO= :projno and pjr_master.DAILY_NO= :reportno
                      and pjr_master.STATUS not in ('T', 'D') order by pjr_detail.SERINO, pjr_detail.SEQ asc");
            }
            var sqlParams = new { cocode = cocode, empno = empno, docdate = date, projno = projno, reportno = reportno };
            var result = ee.ExecuteDataTable(sql, sqlParams);
            //DataColumn dc = new DataColumn();
            //DataColumn dd = new DataColumn();
            //dc.ColumnName = "LAYER_DESC1";
            //dd.ColumnName = "LAYER_DESC2";
            //result.Columns.Add(dc);
            //result.Columns.Add(dd);
            //foreach (DataRow row in result.Rows)
            //{
            //    row["LAYER_DESC1"] = GetWorkItemName(cocode, empno, row["JOB_TYPE"].ToString(), loginUser.UserPwd);
            //    row["LAYER_DESC2"] = GetWorkTypeName(cocode, empno, row["JOB_TYPE"].ToString(), row["WK_TYPE"].ToString(), loginUser.UserPwd);
            //}
            return result;
        }
    }
    
    /// <summary>
    /// 取得接案人資料
    /// </summary>
    /// <param name="CoCode">公司別</param>
    /// <returns>接案人資料</returns>
    public DataTable GetReceivers(string CoCode)
    {
        var dataTable = new DataTable();
        var sql = string.Format(@"SELECT ReceivedDeptno, ReceivedEmpno FROM FRM036_R2 
                     WHERE ((StartDate IS NULL AND EndDate IS NULL)
		             OR (StartDate IS NULL AND GETDATE() < EndDate)
		             OR (EndDate IS NULL AND GETDATE() > StartDate)
		             OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate))
	                AND Status = 'Y' AND CoCode = @CoCode");
        var sqlParams = new { CoCode = CoCode };
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        using (var jps = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            dataTable = ee.ExecuteDataTable(sql, sqlParams);

            if (dataTable == null || dataTable.Rows.Count == 0)//特殊公司別找不到資料時，使用一般公司別的系統類別
            {
                sql = string.Format(@"SELECT ReceivedDeptno, ReceivedEmpno FROM FRM036_R2
                    WHERE ((StartDate IS NULL AND EndDate IS NULL)
		            OR (StartDate IS NULL AND GETDATE() < EndDate)
		            OR (EndDate IS NULL AND GETDATE() > StartDate)
		            OR (StartDate IS NOT NULL AND EndDate IS NOT NULL AND GETDATE() BETWEEN StartDate AND EndDate))
	                AND Status = 'Y' AND CoCode = '*'");
                dataTable = ee.ExecuteDataTable(sql);
            }

            var deptNos = new List<string>();
            var empNos = new List<string>();

            foreach (DataRow dataRow in dataTable.Rows)
            {
                var deptNo = dataRow["ReceivedDeptno"].ToString();
                var empNo = dataRow["ReceivedEmpno"].ToString();

                if (!string.IsNullOrEmpty(deptNo))
                {
                    deptNos.Add(deptNo);
                }

                if (!string.IsNullOrEmpty(empNo))
                {
                    empNos.Add(empNo);
                }
            }

            sql = string.Format(@"select empno,empnamec,deptno 
                    from dcd003$master 
                    where cocode='A' AND quitdate IS NULL 
                        AND ((deptno IN ('{0}') AND estatus IN ('1', '2')) 
                            OR (empno IN ('{1}')))  
                    order by deptno,empno ", string.Join("','", deptNos.ToArray()), string.Join("','", empNos.ToArray()));

            dataTable = jps.ExecuteDataTable(sql);
        }

        return dataTable;
    }
    /// <summary>
    /// 原表單簽核人員僅能檢視自己已簽核過的表單
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="signempno"></param>
    /// <returns></returns>
    public string CheckIsSignUsers(Form036Data formData, string signempno)
    {
        var orisupervisor = !string.IsNullOrEmpty(formData.FRM036.OriSupervisor) ? formData.FRM036.OriSupervisor.Split(';').ToList(): new List<string>(); //原本階層主管
        var leader = new List<string>(); 
        var d1docseq = new List<int>();
        //電子表單、WEB-ERP、EF才執行
        if(new List<string> { "2", "1", "4" }.Any(x => formData.FRM036.SystemId == x))
        {
            //是原本階層主管就不做任何動作
            if (orisupervisor.Exists(t => t == signempno))
            {
                d1docseq = new List<int>();
            }
            else
            {
                //任一項目回傳true，才顯示此筆明細資料，也就是下方原本遇到false加入的DocSeq，再遇到true就移除DocSeq
                foreach (var d1 in formData.FRM036_D1)
                {
                    var isinerphistory = IsInHistory(formData.FRM036.SystemId, formData.FRM036.OriSignUsersD, d1.FormDocNo, signempno,d1.DocType);
                    //傳回false代表目前簽核人不是此表單簽核人
                    if (!isinerphistory)
                    {
                        //那就把此表單對應的D1的DocSeq加到list
                        d1docseq.Add(d1.DocSeq);

                        //WEB-ERP才需多跑下面這一段
                        if (formData.FRM036.SystemId.Equals("1"))
                        {
                            var cdeptnoleader = !string.IsNullOrEmpty(CDeptNoLeadersD) ? JsonConvert.DeserializeObject<CDeptNoLeaders[]>(CDeptNoLeadersD) : JsonConvert.DeserializeObject<CDeptNoLeaders[]>(formData.FRM036.CDeptNoLeadersD);
                            foreach (var d2 in formData.FRM036_D2)
                            {
                                if (d1.DocType == d2.DocTypeD && d1.FormDocNo == d2.FormDocNoD)
                                {
                                    foreach (var item in cdeptnoleader)
                                    {
                                        if (d2.OldCDeptNo.Equals(item.CDeptNo) || d2.NewCDeptNo.Equals(item.CDeptNo))
                                            leader.Add(item.CDeptLeader);
                                    }
                                    leader = leader.Distinct().ToList();
                                    //目前簽核人不是成本中心主管，那就把此表單對應的D1的DocSeq加到list
                                    if (!leader.Contains(signempno))
                                        d1docseq.Add(d1.DocSeq);
                                    //目前簽核人是成本中心主管，把原本加入對應的D1的DocSeq移除
                                    else
                                        d1docseq.RemoveAll(x => x == d1.DocSeq);
                                }
                            }
                        }
                    }
                }
            }          
        }       
        //這些取到的D1的DocSeq傳回JS，做隱藏對應的DocSeq明細用
        var result = string.Join(";", d1docseq.Distinct().ToList().ToArray());
        return result;
    }
    /// <summary>
    /// 依deptno抓部門主管dcd002.leader
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="deptno"></param>
    /// <returns></returns>
    public string GetLeaderByDeptno(string cocode, string deptno)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sql = string.Format(@"select leader from dcd002$master where cocode=:cocode and deptno=:deptno");
            var sqlParams = new { cocode = cocode, deptno = deptno };
            var result = ee.ExecuteScalar(sql, sqlParams);
            return result != null ? result.ToString() : string.Empty;
        }
    }
    /// <summary>
    /// 判斷員工是否在表單的簽核歷程上
    /// </summary>
    /// <param name="orisignusersd"></param>
    /// <param name="docNo"></param>
    /// <param name="empno"></param>
    /// <returns></returns>
    public bool IsInHistory(string systemId,string orisignusersd, string docNo, string empno,string doctype)
    {
        var result = false;
        var orisignusers = JsonConvert.DeserializeObject<OriSignUsers[]>(orisignusersd);
        foreach (var item in orisignusers)
        {
            if (new List<string> { "2", "4" }.Any(x => systemId == x))
            {
                if (docNo.Equals(item.FormInstID) && item.EmpNo.Contains(empno))
                    result = true;
            }
            else
            {
                if (doctype.Equals(item.DocType) && docNo.Equals(item.FormInstID) && item.EmpNo.Contains(empno))
                    result = true;
            }
        }
        return result;
    }

    #region 建立日報工作計畫資料
    /// <summary>
    /// 取得新的日報工作計畫序號
    /// </summary>
    /// <returns>工作計畫序號資料</returns>
    public decimal GetPlanNo()
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.MYRPTConnString))
        {
            var sql = string.Format(@"select seq_tjp_master.nextval as next from dual");
            var result = ee.ExecuteScalar(sql);
            return result != null ? Convert.ToDecimal(result) : 0;
        }
    }
    /// <summary>
    /// 取得接案人資訊
    /// </summary>
    /// <param name="empno">接案人工號</param>
    /// <returns>接案人資訊</returns>
    public IEnumerable<EmpnoData> GetReceiveEmpNoData(string empno)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.MYRPTConnString))
        {
            var sql = string.Format(@"select cocode,deptno,empno,empnamec from dcd003$master where empno= :empno and cocode= 'A' 
		              and quitdate is null and estatus<> '3'");
            var sqlParams = new { empno = empno };
            var result = ee.Query<EmpnoData>(sql, sqlParams);
            return result;
        }
    }
    /// <summary>
    /// 組成工作計畫XML
    /// </summary>
    /// <returns>工作計畫XML</returns>
    public string GetXMLPlan()
    {
        var result = "<xml version=\"1.0\" encoding=\"BIG5\">+EOL\r\n<sopc name=\"Chinese SOP\" pubdate= \"" + DateTime.Now.ToString() + "\" ><stage name=\"需求分析\" cdata=\"\" cdate1=\"\" cdate2=\"\" cemp=\"\"/>+EOL\r\n<stage name=\"需求規格訂定\" cdata=\"\" cdate1=\"\" cdate2=\"\" cemp=\"\"/>+EOL\r\n<stage name=\"程式編修興測試\" cdata=\"\" cdate1=\"\" cdate2=\"\" cemp=\"\"/>+EOL\r\n<stage name=\"整合測試\" cdata=\"\" cdate1=\"\" cdate2=\"\" cemp=\"\"/>+EOL\r\n<stage name=\"教育訓練\" cdata=\"\" cdate1=\"\" cdate2=\"\" cemp=\"\"/>+EOL\r\n<stage name=\"資料處理\" cdata=\"\" cdate1=\"\" cdate2=\"\" cemp=\"\"/>+EOL\r\n<stage name=\"上線\" cdata=\"\" cdate1=\"\" cdate2=\"\" cemp=\"\"/>+EOL\r\n<stage name=\"結案\" cdata=\"\" cdate1=\"\" cdate2=\"\" cemp=\"\"/>+EOL\r\n</sopc>+EOL\r\n<sope title=\"English SOP\" pubdate= \" " + DateTime.Now.ToString() + "\" >+EOL \r\n</sope>+EOL\r\n</xml>+EOL\r\n";

        return result;
    }
    /// <summary>
    /// 插入工作計畫主資料表
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns> 
    public bool InsertPlan(Form036Data formData, UserInfoModel loginUser)
    {
        var receiveempno = formData.FRM036.ReceiveEmpNo;
        if (receiveempno.Contains(";"))
        {
            string[] sArray = receiveempno.Split(';');
            receiveempno = sArray[0];
        }
        var planno = GetPlanNo();
        var workid = BizTjp.getSeq_WorkID();
        var receiveempnodata = GetReceiveEmpNoData(receiveempno).FirstOrDefault();
        var cocode = receiveempnodata.cocode;
        var deptno = receiveempnodata.deptno;
        var empno = receiveempnodata.empno;
        var empnamec = receiveempnodata.empnamec;
        var plan_date2 = Convert.ToDateTime(formData.FRM036.FinishDate).ToString("yyyyMMdd");
        if (!string.IsNullOrEmpty(formData.FRM036.FinishDate) && Convert.ToDateTime(formData.FRM036.FinishDate) < DateTime.Now.AddDays(1))
        {
            plan_date2 = DateTime.Now.AddDays(1).ToString("yyyyMMdd");
        }
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.MYRPTConnString))
        {
            ee.BeginTransaction();
            var sql = string.Format(@"insert into tjp_master 
                      (planno, cocode, deptno, empno, plan_desc_c, plan_date1, plan_date2, sopno, plan_sub, xuser, xdate, xtime, plan_subj_c, pps_cocode, pps_empno, pps_deptno, pps_date, pps_time, serino, pps_empnamec, plan_sub_1, plan_sub_2, NO, PLAN_HR,WORK_SDATE, WORK_EDATE,WORK_ID, PROGRESS, REAL_EDATE, PM_COCODE, pm_empno, PM_DEPTNO, PM_EMPNAMEC) 
                      values (:planno,:cocode,:deptno,:empno, :plan_desc_c, :plan_date1, :plan_date2, :sopno, :plan_sub, :xuser, :xdate, :xtime, :plan_subj_c, :pps_cocode, :pps_empno, :pps_deptno, :pps_date, :pps_time, :serino, :pps_empnamec, :plan_sub_1, :plan_sub_2, :NO, :PLAN_HR,:WORK_SDATE, :WORK_EDATE,:WORK_ID, :PROGRESS, :REAL_EDATE, :PM_COCODE, :pm_empno, :PM_DEPTNO, :PM_EMPNAMEC)");
            var sqlParams = new
            {
                planno = planno,
                cocode = cocode,
                deptno = deptno,
                empno = empno,
                plan_desc_c = formData.FRM036.Remark,
                plan_date1 = DateTime.Now.ToString("yyyyMMdd"),
                plan_date2 = plan_date2,
                sopno = 51,
                plan_sub = GetXMLPlan(),
                xuser = "SYSTEM",
                xdate = DateTime.Now.ToString("yyyyMMdd"),
                xtime = DateTime.Now.ToString("HH:mm:ss"),
                plan_subj_c = formData.FRM036.Gist,
                pps_cocode = formData.APP_EFORM_COMMON.Cocode,
                pps_empno = formData.APP_EFORM_COMMON.ApplyEmpNo,
                pps_deptno = formData.APP_EFORM_COMMON.ApplyDeptNO,
                pps_date = "",
                pps_time = "",
                serino = formData.FRM036.FormInstID,
                pps_empnamec = formData.APP_EFORM_COMMON.ApplyEmpName,
                plan_sub_1 = "",
                plan_sub_2 = "",
                NO = 1,
                PLAN_HR = 0,
                WORK_SDATE = "",
                WORK_EDATE = "",
                WORK_ID = workid,
                PROGRESS = "0",
                REAL_EDATE = "",
                PM_COCODE = "A",
                pm_empno = empno,
                PM_DEPTNO = deptno,
                PM_EMPNAMEC = empnamec
            };
            ee.Execute(sql, sqlParams);
            ee.Commit();
        }
        InsertPlanParter(formData, loginUser, planno, workid);
        InsertPlanDetail(planno, workid);
        return true;
    }
    /// <summary>
    /// 插入工作夥伴資料表
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public bool InsertPlanParter(Form036Data formData, UserInfoModel loginUser, decimal planno, decimal workid)
    {
        var receiveempno = formData.FRM036.ReceiveEmpNo;
        string[] sArray = receiveempno.Split(';');
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.MYRPTConnString))
        {
            ee.BeginTransaction();
            var sql = string.Format(@"insert into tjp_PARTNER (COCODE_G,PLANNO,PART_COCODE,PART_EMPNO,EMPNO,XUSER,XDATE,XTIME,WORK_ID,PROGRESS,REAL_EDATE) 
                      values (:COCODE_G,:PLANNO,:PART_COCODE,:PART_EMPNO,:EMPNO,:XUSER,:XDATE,:XTIME,:WORK_ID,:PROGRESS,:REAL_EDATE) ");
            foreach (var item in sArray)
            {
                ee.Execute(sql, new
                {
                    COCODE_G = GetReceiveEmpNoData(item).FirstOrDefault().cocode,
                    PLANNO = planno,
                    PART_COCODE = "A",
                    PART_EMPNO = GetReceiveEmpNoData(item).FirstOrDefault().empno,
                    EMPNO = loginUser.UserID,
                    XUSER = loginUser.UserName,
                    XDATE = DateTime.Now.ToString("yyyyMMdd"),
                    XTIME = DateTime.Now.ToString("HH:mm:ss"),
                    WORK_ID = workid,
                    PROGRESS = "0",
                    REAL_EDATE = ""
                });
            }
            ee.Commit();
        }
        return true;
    }
    /// <summary>
    /// 取得工作項目資料
    /// </summary>
    /// <returns>工作項目資料</returns> 
    public IEnumerable<SopName> GetSopName()
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.MYRPTConnString))
        {
            var sql = string.Format(@"select NAME from tpm_sop_detail where sopno = 51");
            var result = ee.Query<SopName>(sql);
            return result;
        }
    }
    /// <summary>
    /// 插入工作計畫明細資料表
    /// </summary>
    /// <returns></returns> 
    public bool InsertPlanDetail(decimal planno, decimal workid)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.MYRPTConnString))
        {
            ee.BeginTransaction();
            var sql = string.Format(@"insert into tjp_master_detail (PLANNO,SOPNO,SOP_CODE,WORK_ID) 
                      values (:PLANNO,:SOPNO,:SOP_CODE,:WORK_ID)");
            foreach (var d1 in GetSopName())
            {
                ee.Execute(sql, new
                {
                    PLANNO = planno,
                    SOPNO = 51,
                    SOP_CODE = d1.NAME,
                    WORK_ID = workid
                });
            }
            ee.Commit();
        }
        return true;
    }
    #endregion

    #region 已註解程式
    #region 原本使用取得工作項目、工作類別中文名稱
    /// <summary>
    /// 取得工作項目中文名稱
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="empno"></param>
    /// <param name="workitemno"></param>
    /// <param name="pwd"></param>
    /// <returns></returns>
    //private string GetWorkItemName(string cocode,string empno , string workitemno, string pwd)
    //{
    //    var stopwatch = Stopwatch.StartNew();
    //    var result = string.Empty;
    //    var _commonSrv = new CommonService();
    //    var _configSrv = new ConfigService();
    //    var url = string.Format("{0}/CommonApi/EIP/{1}", _configSrv.GetSetting("PreSiteURL"), "GetWorkItemName");
    //    object postdata = new { CoCode = cocode, WorkItemNo = workitemno };
    //    try
    //    {
    //        var postapi = _commonSrv.PostAPI(empno, pwd, url, JsonConvert.SerializeObject(postdata), out result);
    //        if (postapi)
    //        {
    //            JsonTextReader jsonTextReader = new JsonTextReader(new StringReader(result));
    //            jsonTextReader.SupportMultipleContent = true;
    //            if (jsonTextReader.Read())
    //            {
    //                var data = JsonConvert.DeserializeObject<Dictionary<string, object>>(result);
    //                if (data["ResponseData"] != null)
    //                {
    //                    var responsedata = data["ResponseData"].ToString();
    //                    var resultData = JsonConvert.DeserializeObject<WorkItem[]>(responsedata);
    //                    foreach(var item in resultData)
    //                    {
    //                        result = item.LAYER_DESC1;
    //                    }
    //                }
    //            }
    //        }
    //        else
    //        {
    //            _logSrv.Log(LogLevel.Information, result);
    //        }
    //    }
    //    catch (Exception ex)
    //    {
    //        _logSrv.Log(LogLevel.Information, ex);
    //    }

    //    stopwatch.Stop();
    //    _logSrv.Log(LogLevel.Information, "GetWorkItemName所花費時間為：" + stopwatch.ElapsedMilliseconds.ToString() + "毫秒");

    //    return result;
    //}
    /// <summary>
    /// 取得工作類別中文名稱
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="empno"></param>
    /// <param name="worktypeno"></param>
    /// <param name="pwd"></param>
    /// <returns></returns>
    //private string GetWorkTypeName(string cocode, string empno,string setno, string worktypeno, string pwd)
    //{
    //    var stopwatch = Stopwatch.StartNew();
    //    var result = string.Empty;
    //    var _commonSrv = new CommonService();
    //    var _configSrv = new ConfigService();
    //    var APIName = cocode.Equals("Z") ? "GetZWorkTypeName" : "GetWorkTypeName";
    //    var url = string.Format("{0}/CommonApi/EIP/{1}", _configSrv.GetSetting("PreSiteURL"), APIName);
    //    object postdata = new { };
    //    if (cocode.Equals("Z"))
    //        postdata = new { CoCode = cocode, SetNo = setno, WorkTypeNo = worktypeno };
    //    else
    //        postdata = new { CoCode = cocode, WorkTypeNo = worktypeno };
    //    try
    //    {
    //        var postapi = _commonSrv.PostAPI(empno, pwd, url, JsonConvert.SerializeObject(postdata), out result);
    //        if (postapi)
    //        {
    //            JsonTextReader jsonTextReader = new JsonTextReader(new StringReader(result));
    //            jsonTextReader.SupportMultipleContent = true;
    //            if (jsonTextReader.Read())
    //            {
    //                var data = JsonConvert.DeserializeObject<Dictionary<string, object>>(result);
    //                if (data["ResponseData"] != null)
    //                {
    //                    var responsedata = data["ResponseData"].ToString();
    //                    var resultData = JsonConvert.DeserializeObject<WorkType[]>(responsedata);
    //                    foreach (var item in resultData)
    //                    {
    //                        result = cocode.Equals("Z") ? item.DSC : item.LAYER_DESC2;
    //                    }
    //                }
    //            }
    //        }
    //        else
    //        {
    //            _logSrv.Log(LogLevel.Information, result);
    //        }
    //    }
    //    catch (Exception ex)
    //    {
    //        _logSrv.Log(LogLevel.Information, ex);
    //    }

    //    stopwatch.Stop();
    //    _logSrv.Log(LogLevel.Information, "GetWorkTypeName所花費時間為：" + stopwatch.ElapsedMilliseconds.ToString() + "毫秒");

    //    return result;
    //}
    #endregion
    #region 取得工作資料API，已改前端
    /// <summary>
    /// 取得異動資料專案編號資訊
    /// </summary>
    /// <param name="loginUser"></param>
    /// <param name="querydate"></param>
    /// <returns></returns>
    //public DataTable GetProjects(UserInfoModel loginUser,string querydate,string type)
    //{
    //    var stopwatch = Stopwatch.StartNew();
    //    var result = string.Empty;
    //    var cocode = loginUser.CoCode;
    //    var dt = new DataTable();
    //    dt.Clear();
    //    dt.Columns.Add("PROJNO");
    //    dt.Columns.Add("DSC");
    //    dt.Columns.Add("SETNO");
    //    var _commonSrv = new CommonService();
    //    var _configSrv = new ConfigService();
    //    var APIName = cocode.Equals("Z") ? "GetZProjects" : "GetProjects";
    //    var url = string.Format("{0}/CommonApi/EIP/{1}", _configSrv.GetSetting("PreSiteURL"), APIName);
    //    object postdata = new { CoCode = cocode, EmpNo = loginUser.UserID, QueryDate = querydate };
    //    try
    //    {
    //        var postapi = _commonSrv.PostAPI(loginUser.UserID, loginUser.UserPwd, url, JsonConvert.SerializeObject(postdata), out result);
    //        if (postapi)
    //        {
    //            JsonTextReader jsonTextReader = new JsonTextReader(new StringReader(result));
    //            jsonTextReader.SupportMultipleContent = true;
    //            if (jsonTextReader.Read())
    //            {
    //                var data = JsonConvert.DeserializeObject<Dictionary<string, object>>(result);
    //                if (!data["ResponseNo"].Equals("0000"))
    //                {
    //                    _logSrv.Log(LogLevel.Information, FORM_NO + " " + APIName + "  " + data["ResponseNa"].ToString());
    //                }
    //                else
    //                {
    //                    if (data["ResponseData"] != null)
    //                    {
    //                        var responsedata = data["ResponseData"].ToString();
    //                        var resultData = JsonConvert.DeserializeObject<Projects[]>(responsedata);
    //                        foreach (var item in resultData)
    //                        {
    //                            DataRow row = dt.NewRow();
    //                            row["PROJNO"] = item.PROJNO;
    //                            row["DSC"] = item.DSC;
    //                            row["SETNO"] = cocode.Equals("Z") ? item.SETNO : "";
    //                            dt.Rows.Add(row);
    //                        }
    //                    }
    //                }

    //            }
    //        }
    //        else
    //        {
    //            _logSrv.Log(LogLevel.Information, result);
    //        }
    //    }
    //    catch (Exception ex)
    //    {
    //        _logSrv.Log(LogLevel.Information, ex);
    //    }

    //    stopwatch.Stop();
    //    _logSrv.Log(LogLevel.Information, FORM_NO + type + "_" + loginUser.UserID + "_" + querydate + " GetProjects所花費時間為：" + stopwatch.ElapsedMilliseconds.ToString() + "毫秒");
    //    return dt;
    //}
    /// <summary>
    /// 取得異動資料工作項目資訊
    /// </summary>
    /// <param name="loginUser"></param>
    /// <returns></returns>
    //public string GetWorkItems(UserInfoModel loginUser)
    //{
    //    var stopwatch = Stopwatch.StartNew();
    //    var result = string.Empty;
    //    var _commonSrv = new CommonService();
    //    var _configSrv = new ConfigService();
    //    var url = string.Format("{0}/CommonApi/EIP/{1}", _configSrv.GetSetting("PreSiteURL"), "GetWorkItems");
    //    object postdata = new { CoCode = loginUser.CoCode };
    //    try
    //    {
    //        var postapi = _commonSrv.PostAPI(loginUser.UserID, loginUser.UserPwd, url, JsonConvert.SerializeObject(postdata), out result);
    //        if (!postapi)
    //        {
    //            _logSrv.Log(LogLevel.Information, result);
    //            _commonSrv.PostAPI(loginUser.UserID, loginUser.UserPwd, url, JsonConvert.SerializeObject(postdata), out result);
    //        }
    //        JsonTextReader jsonTextReader = new JsonTextReader(new StringReader(result));
    //        jsonTextReader.SupportMultipleContent = true;
    //        if (jsonTextReader.Read())
    //        {
    //            var data = JsonConvert.DeserializeObject<Dictionary<string, object>>(result);
    //            if (!data["ResponseNo"].Equals("0000"))
    //            {
    //                _logSrv.Log(LogLevel.Information, FORM_NO + "GetWorkItems  " + data["ResponseNa"].ToString());
    //            }
    //            else
    //            {
    //                if (data["ResponseData"] != null)
    //                {
    //                    result = data["ResponseData"].ToString();
    //                }
    //            }
    //        }
    //    }
    //    catch (Exception ex)
    //    {
    //        _logSrv.Log(LogLevel.Information, ex);
    //    }

    //    stopwatch.Stop();
    //    _logSrv.Log(LogLevel.Information, FORM_NO + "GetWorkItems所花費時間為：" + stopwatch.ElapsedMilliseconds.ToString() + "毫秒");
    //    return result;
    //}
    /// <summary>
    /// 取得異動資料工作類別資訊
    /// </summary>
    /// <param name="loginUser"></param>
    /// <param name="workitemno"></param>
    /// <returns></returns>
    //public string GetWorkTypes(UserInfoModel loginUser,string workitemno,string projno)
    //{
    //    var stopwatch = Stopwatch.StartNew();
    //    workitemno = workitemno == "0" ? "" : workitemno;
    //    projno = projno == "0" ? "" : projno;
    //    var result = string.Empty;
    //    var cocode = loginUser.CoCode;
    //    var _commonSrv = new CommonService();
    //    var _configSrv = new ConfigService();
    //    var APIName = cocode.Equals("Z") ? "GetZWorkTypes" : "GetWorkTypes";
    //    var url = string.Format("{0}/CommonApi/EIP/{1}", _configSrv.GetSetting("PreSiteURL"), APIName);
    //    object postdata = new { };
    //    if (cocode.Equals("Z"))
    //        postdata = new { CoCode = cocode, projno = projno };
    //    else
    //        postdata = new { CoCode = cocode, WorkItemNo = workitemno };
    //    try
    //    {
    //        var postapi = _commonSrv.PostAPI(loginUser.UserID, loginUser.UserPwd, url, JsonConvert.SerializeObject(postdata), out result);
    //        if (!postapi)
    //        {
    //            _logSrv.Log(LogLevel.Information, result);
    //            _commonSrv.PostAPI(loginUser.UserID, loginUser.UserPwd, url, JsonConvert.SerializeObject(postdata), out result);
    //        }
    //        JsonTextReader jsonTextReader = new JsonTextReader(new StringReader(result));
    //        jsonTextReader.SupportMultipleContent = true;
    //        if (jsonTextReader.Read())
    //        {
    //            var data = JsonConvert.DeserializeObject<Dictionary<string, object>>(result);
    //            if (!data["ResponseNo"].Equals("0000"))
    //            {
    //                _logSrv.Log(LogLevel.Information, FORM_NO + APIName + "  " + data["ResponseNa"].ToString());
    //            }
    //            else
    //            {
    //                if (data["ResponseData"] != null)
    //                {
    //                    result = data["ResponseData"].ToString();
    //                }
    //            }
    //        }
    //    }
    //    catch (Exception ex)
    //    {
    //        _logSrv.Log(LogLevel.Information, ex);
    //    }

    //    stopwatch.Stop();
    //    _logSrv.Log(LogLevel.Information, FORM_NO + "GetWorkTypes所花費時間為：" + stopwatch.ElapsedMilliseconds.ToString() + "毫秒");
    //    return result;
    //}
    #endregion
    #region 日報、建越工程日誌、蘇州工程日誌異動資料API，原本後端呼叫API的做法改為前端
    ///// <summary>
    ///// 接案人確認異動資料
    ///// </summary>
    ///// <param name="formData"></param>
    ///// <param name="loginUser"></param>
    ///// <returns></returns>
    //public bool ChangeReportData(Form036Data formData, UserInfoModel loginUser)
    //{
    //    var result = false;
    //    var editResult = "";
    //    var statisticResult = "";
    //    var forminstid = "";
    //    var sourcedata1 = "";
    //    var changedata1 = "";
    //    var docdate = "";
    //    //var changecolumntypestr = "";
    //    //var changecolumntype = new List<string>();
    //    //var changecolumntypeseq=new List<int>();

    //    var root = new Root();
    //    var zroot = new ZRoot();
    //    var changeReportMergeInputs = new List<ChangeReportMergeInput>();
    //    var changeZReportMergeInputs = new List<ChangeReportMergeInput>();
    //    var postdata = "";

    //    if (formData.FRM036.SystemId.Equals("3") && new List<string> { "1", "3", "4" }.Any(x => formData.FRM036.ReportClass == x))
    //    {
    //        foreach (var d1 in formData.FRM036_D1)
    //        {
    //            var changeReportItems = new List<ChangeReportItem>();
    //            var changeReportMergeInput = new ChangeReportMergeInput();
    //            var changeZReportMergeInput = new ChangeReportMergeInput();
    //            forminstid = d1.FormInstID;
    //            //var d2docseq = 0;  //日期DocSeq初始為0
    //            //changecolumntype.Clear();
    //            //changecolumntypeseq.Clear();

    //            foreach (var d2 in formData.FRM036_D2)
    //            {
    //                var changeReportDate = new ChangeReportDate();
    //                var changeReportProject = new ChangeReportProject();
    //                var changeReportItem = new ChangeReportItem();
    //                var changeReportContent = new ChangeReportContent();
    //                var changeReportSuggest = new ChangeReportSuggest();
    //                if (d1.DocSeq == d2.ItemDocSeq)
    //                {
    //                    //changecolumntypestr = d2.ChangeColumnType;
    //                    sourcedata1 = d2.SourceData1;
    //                    changedata1 = d2.ChangeData1;

    //                    //changecolumntype.Add(d2.ChangeColumnType);  //異動欄位類別
    //                    //changecolumntypeseq.Add(d2.DocSeq);  //異動資料的DocSeq
    //                    //var index = changecolumntype.FindIndex(a => a == "1");  //取得異動欄位類別1也就是日期的index
    //                    //if (index != -1)
    //                    //    d2docseq = changecolumntypeseq[index];  //撈取日期對應index的DocSeq

    //                    //目前這列的DocSeq>日期的DocSeq或日期DocSeq不等於0撈取異動日期，否則就撈取原始日期

    //                    //EX:
    //                    //工作項目 DocSeq 54 <---撈原始日期
    //                    //日期 DocSeq 55
    //                    //工時 DocSeq 56 <---撈異動日期

    //                    //docdate = (d2docseq != 0 && d2.DocSeq > d2docseq) ? d1.NewDocDate : d1.OldDocDate;
    //                    docdate = !string.IsNullOrEmpty(d1.NewDocDate) ? d1.NewDocDate : d1.OldDocDate;

    //                    changeReportDate.DailyNo = "";
    //                    changeReportDate.ChangedDate = "";
    //                    changeReportProject.DailyNo = "";
    //                    changeReportProject.ChangedProjectNo = "";
    //                    changeReportProject.ChangedProjectName = "";
    //                    changeReportItem.DocDate = "";
    //                    changeReportItem.SeriNo = "";
    //                    changeReportItem.Seq = "";
    //                    changeReportItem.ChangedWorkItem = "";
    //                    changeReportItem.ChangedSetNo = "";
    //                    changeReportItem.ChangedWorkType = "";
    //                    changeReportItem.ChangedWorkHour = "";
    //                    changeReportContent.SeriNo = "";
    //                    changeReportContent.CoCode = "";
    //                    changeReportContent.FormInstId = "";
    //                    changeReportContent.DocSeq = "";
    //                    changeReportContent.Tablename = "";
    //                    changeReportSuggest.SeriNo = "";
    //                    changeReportSuggest.CoCode = "";
    //                    changeReportSuggest.FormInstId = "";
    //                    changeReportSuggest.DocSeq = "";
    //                    changeReportSuggest.Tablename = "";

    //                    if (formData.FRM036.CoCode.Equals("Z"))
    //                    {
    //                        switch (d2.ChangeColumnType)
    //                        {
    //                            case "1":
    //                                changeReportDate.DailyNo = d1.ReportNo;
    //                                changeReportDate.ChangedDate = d1.NewDocDate;
    //                                changeZReportMergeInput.ChangeReportDate = changeReportDate;
    //                                statisticResult = ChangeReportStatisticDate(formData.APP_EFORM_COMMON.ApplyEmpNo, sourcedata1, changedata1);
    //                                break;
    //                            case "2":
    //                                changeReportProject.DailyNo = d1.ReportNo;
    //                                changeReportProject.ChangedProjectNo = d2.NewProjectNo;
    //                                changeReportProject.ChangedProjectName = d2.ChangeData1.Substring(d2.ChangeData1.LastIndexOf("-") + 1, d2.ChangeData1.Length - d2.ChangeData1.LastIndexOf("-") - 1);
    //                                changeZReportMergeInput.ChangeReportProject = changeReportProject;
    //                                changeReportItem.DocDate = docdate;
    //                                changeReportItem.SeriNo = d2.ReportSeriNo;
    //                                changeReportItem.Seq = d2.ReportSeq;
    //                                changeReportItem.ChangedWorkItem = "";
    //                                changeReportItem.ChangedSetNo = d2.NewSetNo;
    //                                changeReportItem.ChangedWorkType = d2.NewWorkType;
    //                                changeReportItem.ChangedWorkHour = d2.ChangeData3;
    //                                changeReportItems.Add(changeReportItem);
    //                                changeZReportMergeInput.ChangeReportItems = changeReportItems;
    //                                break;
    //                            case "6":
    //                                changeReportContent.SeriNo = d2.ReportSeriNo;
    //                                changeReportContent.CoCode = formData.APP_EFORM_COMMON.Cocode;
    //                                changeReportContent.FormInstId = d1.FormInstID;
    //                                changeReportContent.DocSeq = d2.DocSeq.ToString();
    //                                changeReportContent.Tablename = "FRM036_D2";
    //                                changeZReportMergeInput.ChangeReportContent = changeReportContent;
    //                                break;
    //                            case "7":
    //                                changeReportSuggest.SeriNo = d2.ReportSeriNo;
    //                                changeReportSuggest.CoCode = formData.APP_EFORM_COMMON.Cocode;
    //                                changeReportSuggest.FormInstId = d1.FormInstID;
    //                                changeReportSuggest.DocSeq = d2.DocSeq.ToString();
    //                                changeReportSuggest.Tablename = "FRM036_D2";
    //                                changeZReportMergeInput.ChangeReportSuggest = changeReportSuggest;
    //                                break;
    //                        }
    //                        if (changeZReportMergeInput.ChangeReportDate == null)
    //                            changeZReportMergeInput.ChangeReportDate = changeReportDate;
    //                        if (changeZReportMergeInput.ChangeReportProject == null)
    //                            changeZReportMergeInput.ChangeReportProject = changeReportProject;
    //                        if (changeZReportMergeInput.ChangeReportItems == null)
    //                        {
    //                            changeReportItems.Add(changeReportItem);
    //                            changeZReportMergeInput.ChangeReportItems = changeReportItems;
    //                        }
    //                        if (changeZReportMergeInput.ChangeReportContent == null)
    //                            changeZReportMergeInput.ChangeReportContent = changeReportContent;
    //                        if (changeZReportMergeInput.ChangeReportSuggest == null)
    //                            changeZReportMergeInput.ChangeReportSuggest = changeReportSuggest;
    //                    }
    //                    else
    //                    {
    //                        switch (d2.ChangeColumnType)
    //                        {
    //                            case "1":
    //                                changeReportDate.DailyNo = d1.ReportNo;
    //                                changeReportDate.ChangedDate = d1.NewDocDate;
    //                                changeReportMergeInput.ChangeReportDate = changeReportDate;
    //                                statisticResult = ChangeReportStatisticDate(formData.APP_EFORM_COMMON.ApplyEmpNo, sourcedata1, changedata1);
    //                                break;
    //                            case "2":
    //                                changeReportProject.DailyNo = d1.ReportNo;
    //                                changeReportProject.ChangedProjectNo = d2.NewProjectNo;
    //                                changeReportProject.ChangedProjectName = d2.ChangeData1.Substring(d2.ChangeData1.LastIndexOf("-") + 1, d2.ChangeData1.Length - d2.ChangeData1.LastIndexOf("-") - 1);
    //                                changeReportMergeInput.ChangeReportProject = changeReportProject;
    //                                break;
    //                            case "3":
    //                                changeReportItem.DocDate = docdate;
    //                                changeReportItem.SeriNo = d2.ReportSeriNo;
    //                                changeReportItem.Seq = d2.ReportSeq;
    //                                changeReportItem.ChangedWorkItem = d2.NewJobType;
    //                                changeReportItem.ChangedSetNo = "";
    //                                changeReportItem.ChangedWorkType = d2.NewWorkType;
    //                                changeReportItem.ChangedWorkHour = d2.ChangeData3;
    //                                changeReportItems.Add(changeReportItem);
    //                                changeReportMergeInput.ChangeReportItems = changeReportItems;
    //                                break;
    //                            case "6":
    //                                changeReportContent.SeriNo = d2.ReportSeriNo;
    //                                changeReportContent.CoCode = formData.APP_EFORM_COMMON.Cocode;
    //                                changeReportContent.FormInstId = d1.FormInstID;
    //                                changeReportContent.DocSeq = d2.DocSeq.ToString();
    //                                changeReportContent.Tablename = "FRM036_D2";
    //                                changeReportMergeInput.ChangeReportContent = changeReportContent;
    //                                break;
    //                            case "7":
    //                                changeReportSuggest.SeriNo = d2.ReportSeriNo;
    //                                changeReportSuggest.CoCode = formData.APP_EFORM_COMMON.Cocode;
    //                                changeReportSuggest.FormInstId = d1.FormInstID;
    //                                changeReportSuggest.DocSeq = d2.DocSeq.ToString();
    //                                changeReportSuggest.Tablename = "FRM036_D2";
    //                                changeReportMergeInput.ChangeReportSuggest = changeReportSuggest;
    //                                break;
    //                        }
    //                        if (changeReportMergeInput.ChangeReportDate == null)
    //                            changeReportMergeInput.ChangeReportDate = changeReportDate;
    //                        if (changeReportMergeInput.ChangeReportProject == null)
    //                            changeReportMergeInput.ChangeReportProject = changeReportProject;
    //                        if (changeReportMergeInput.ChangeReportItems == null)
    //                        {
    //                            changeReportItems.Add(changeReportItem);
    //                            changeReportMergeInput.ChangeReportItems = changeReportItems;
    //                        }
    //                        if (changeReportMergeInput.ChangeReportContent == null)
    //                            changeReportMergeInput.ChangeReportContent = changeReportContent;
    //                        if (changeReportMergeInput.ChangeReportSuggest == null)
    //                            changeReportMergeInput.ChangeReportSuggest = changeReportSuggest;
    //                    }
    //                }
    //            }

    //            if (formData.FRM036.CoCode.Equals("Z"))
    //                changeZReportMergeInputs.Add(changeZReportMergeInput);
    //            else
    //                changeReportMergeInputs.Add(changeReportMergeInput);
    //        }

    //        if (formData.FRM036.CoCode.Equals("Z"))
    //        {
    //            zroot.changeZReportMergeInputs = changeZReportMergeInputs;
    //            postdata = JsonConvert.SerializeObject(zroot);
    //            //editResult = ChangeZReportMerge(postdata);
    //        }
    //        else
    //        {
    //            root.changeReportMergeInputs = changeReportMergeInputs;
    //            postdata = JsonConvert.SerializeObject(root);
    //            //editResult = ChangeReportMerge(postdata);
    //        }
    //    }
    //    if (!string.IsNullOrEmpty(statisticResult))
    //    {
    //        if (statisticResult.Equals("Y") && editResult.Equals("Y"))
    //            result = true;
    //    }
    //    else
    //    {
    //        if (editResult.Equals("Y"))
    //            result = true;
    //    }

    //    return result;
    //}
    //public string ChangeReportMerge(string postdata = "")
    //{
    //    var result = string.Empty;
    //    var _commonSrv = new CommonService();
    //    var _configSrv = new ConfigService();
    //    var url = string.Format("{0}/CommonApi/EIP/{1}", _configSrv.GetSetting("PreSiteURL"), "ChangeReportMerge");

    //    try
    //    {
    //        var postapi = _commonSrv.PostAPI("", "", url, postdata, out result);
    //        if (postapi)
    //        {
    //            var data = JsonConvert.DeserializeObject<RootOutPut>(result);
    //            var outputdata = data.changeReportMergeInputsOutputs;
    //            foreach(var item in outputdata)
    //            {
    //                var ChangeReportDateOutput = item.ChangeReportDateOutput;
    //                var ChangeReportProjectOutput = item.ChangeReportProjectOutput;
    //                var ChangeReportItemOutput = item.ChangeReportItemOutputs;
    //                var ChangeReportContentOutput = item.ChangeReportContentOutput;
    //                var ChangeReportSuggestOutput = item.ChangeReportSuggestOutput;
    //                if (ChangeReportDateOutput.ResponseNo != null)
    //                {
    //                    if (ChangeReportDateOutput.ResponseNo.Equals("0000"))
    //                    {
    //                        result = "Y";
    //                    }
    //                    else
    //                    {
    //                        result = string.Format(FORM_NO + @" 異動日期出錯原因：" + ChangeReportDateOutput.ResponseNa);
    //                        _logSrv.Log(LogLevel.Information, result);
    //                    }
    //                }
    //                if (ChangeReportProjectOutput.ResponseNo != null)
    //                {
    //                    if (ChangeReportProjectOutput.ResponseNo.Equals("0000"))
    //                    {
    //                        result = "Y";
    //                    }
    //                    else
    //                    {
    //                        result = string.Format(FORM_NO + @" 異動專案編號出錯原因：" + ChangeReportProjectOutput.ResponseNa);
    //                        _logSrv.Log(LogLevel.Information, result);
    //                    }
    //                }
    //                foreach(var items in ChangeReportItemOutput)
    //                {
    //                    if (items.ResponseNo != null)
    //                    {
    //                        if(items.ResponseNo.Equals("0000"))
    //                        {
    //                            result = "Y";
    //                        }
    //                        else
    //                        {
    //                            result = string.Format(FORM_NO + @" 異動工作項目出錯原因：" + items.ResponseNa);
    //                            _logSrv.Log(LogLevel.Information, result);
    //                        }
    //                    }
    //                }
    //                if (ChangeReportContentOutput.ResponseNo != null)
    //                {
    //                    if (ChangeReportContentOutput.ResponseNo.Equals("0000"))
    //                    {
    //                        result = "Y";
    //                    }
    //                    else
    //                    {
    //                        result = string.Format(FORM_NO + @" 異動工作內容說明出錯原因：" + ChangeReportContentOutput.ResponseNa);
    //                        _logSrv.Log(LogLevel.Information, result);
    //                    }
    //                }
    //                if (ChangeReportSuggestOutput.ResponseNo != null)
    //                {
    //                    if (ChangeReportSuggestOutput.ResponseNo.Equals("0000"))
    //                    {
    //                        result = "Y";
    //                    }
    //                    else
    //                    {
    //                        result = string.Format(FORM_NO + @" 異動建議或改善事項說明出錯原因：" + ChangeReportSuggestOutput.ResponseNa);
    //                        _logSrv.Log(LogLevel.Information, result);
    //                    }
    //                }
    //            }
    //        }
    //        else
    //        {
    //            _logSrv.Log(LogLevel.Information, result);
    //        }
    //    }
    //    catch (Exception ex)
    //    {
    //        _logSrv.Log(LogLevel.Information, ex);
    //    }


    //    return result;
    //}
    //public string ChangeZReportMerge(string postdata = "")
    //{
    //    var result = string.Empty;
    //    var _commonSrv = new CommonService();
    //    var _configSrv = new ConfigService();
    //    var url = string.Format("{0}/CommonApi/EIP/{1}", _configSrv.GetSetting("PreSiteURL"), "ChangeZReportMerge");

    //    try
    //    {
    //        var postapi = _commonSrv.PostAPI("", "", url, postdata, out result);
    //        if (postapi)
    //        {
    //            var data = JsonConvert.DeserializeObject<ZRootOutPut>(result);
    //            var outputdata = data.changeZReportMergeInputsOutputs;
    //            foreach (var item in outputdata)
    //            {
    //                var ChangeZReportDateOutput = item.ChangeZReportDateOutput;
    //                var ChangeZReportProjectOutput = item.ChangeZReportProjectOutput;
    //                var ChangeZReportItemOutput = item.ChangeZReportItemOutputs;
    //                var ChangeZReportContentOutput = item.ChangeZReportContentOutput;
    //                var ChangeZReportSuggestOutput = item.ChangeZReportSuggestOutput;
    //                if (ChangeZReportDateOutput.ResponseNo != null)
    //                {
    //                    if (ChangeZReportDateOutput.ResponseNo.Equals("0000"))
    //                    {
    //                        result = "Y";
    //                    }
    //                    else
    //                    {
    //                        result = string.Format(FORM_NO + @" 異動日期出錯原因：" + ChangeZReportDateOutput.ResponseNa);
    //                        _logSrv.Log(LogLevel.Information, result);
    //                    }
    //                }
    //                if (ChangeZReportProjectOutput.ResponseNo != null)
    //                {
    //                    if (ChangeZReportProjectOutput.ResponseNo.Equals("0000"))
    //                    {
    //                        foreach(var items in ChangeZReportItemOutput)
    //                        {
    //                            if (items.ResponseNo != null)
    //                            {
    //                                if (items.ResponseNo.Equals("0000"))
    //                                {
    //                                    result = "Y";
    //                                }
    //                                else
    //                                {
    //                                    result = string.Format(FORM_NO + @" 異動工作項目出錯原因：" + items.ResponseNa);
    //                                    _logSrv.Log(LogLevel.Information, result);
    //                                }
    //                            }
    //                        }
    //                    }
    //                    else
    //                    {
    //                        result = string.Format(FORM_NO + @" 異動工作項目出錯原因：" + ChangeZReportProjectOutput.ResponseNa);
    //                        _logSrv.Log(LogLevel.Information, result);
    //                    }
    //                }
    //                if (ChangeZReportContentOutput.ResponseNo != null)
    //                {
    //                    if (ChangeZReportContentOutput.ResponseNo.Equals("0000"))
    //                    {
    //                        result = "Y";
    //                    }
    //                    else
    //                    {
    //                        result = string.Format(FORM_NO + @" 異動工作內容說明出錯原因：" + ChangeZReportContentOutput.ResponseNa);
    //                        _logSrv.Log(LogLevel.Information, result);
    //                    }
    //                }
    //                if (ChangeZReportSuggestOutput.ResponseNo != null)
    //                {
    //                    if (ChangeZReportSuggestOutput.ResponseNo.Equals("0000"))
    //                    {
    //                        result = "Y";
    //                    }
    //                    else
    //                    {
    //                        result = string.Format(FORM_NO + @" 異動建議或改善事項說明出錯原因：" + ChangeZReportSuggestOutput.ResponseNa);
    //                        _logSrv.Log(LogLevel.Information, result);
    //                    }
    //                }
    //            }
    //        }
    //        else
    //        {
    //            _logSrv.Log(LogLevel.Information, result);
    //        }
    //    }
    //    catch (Exception ex)
    //    {
    //        _logSrv.Log(LogLevel.Information, ex);
    //    }


    //    return result;
    //}

    ////異動日期API
    //public string ChangeReportDate(UserInfoModel loginUser,string cocode, string reportno, string changedate)
    //{
    //    var result = string.Empty;
    //    var _commonSrv = new CommonService();
    //    var _configSrv = new ConfigService();
    //    var APIName = cocode.Equals("Z") ? "ChangeZReportDate" : "ChangeReportDate";
    //    var url = string.Format("{0}/CommonApi/EIP/{1}", _configSrv.GetSetting("PreSiteURL"), APIName);
    //    object postdata = new { DailyNo = reportno, ChangedDate = changedate };
    //    try
    //    {
    //        var postapi = _commonSrv.PostAPI(loginUser.UserID, loginUser.UserPwd, url, JsonConvert.SerializeObject(postdata), out result);
    //        if (postapi)
    //        {
    //            JsonTextReader jsonTextReader = new JsonTextReader(new StringReader(result));
    //            jsonTextReader.SupportMultipleContent = true;
    //            if (jsonTextReader.Read())
    //            {
    //                var data = JsonConvert.DeserializeObject<Dictionary<string, object>>(result);
    //                if (data["ResponseNo"].Equals("0000"))
    //                {
    //                    result = "Y";
    //                }
    //                else
    //                {
    //                    result = data["ResponseNa"].ToString();
    //                    _logSrv.Log(LogLevel.Information, result);
    //                }
    //            }
    //        }
    //        else
    //        {
    //            _logSrv.Log(LogLevel.Information, result);
    //        }
    //    }
    //    catch (Exception ex)
    //    {
    //        _logSrv.Log(LogLevel.Information, ex);
    //    }


    //    return result;
    //}
    //private string ChangeReportStatisticDate(string empno, string orgdate, string changedate)
    //{
    //    var result = string.Empty;
    //    var _commonSrv = new CommonService();
    //    var _configSrv = new ConfigService();
    //    var url = string.Format("{0}/CommonApi/EIP/{1}", _configSrv.GetSetting("PreSiteURL"), "ChangeReportStatisticDate");
    //    object postdata = new { EmpNo = empno, OrgDate = orgdate, ChangedDate = changedate };
    //    try
    //    {
    //        var postapi = _commonSrv.PostAPI("", "", url, JsonConvert.SerializeObject(postdata), out result);
    //        if (postapi)
    //        {
    //            JsonTextReader jsonTextReader = new JsonTextReader(new StringReader(result));
    //            jsonTextReader.SupportMultipleContent = true;
    //            if (jsonTextReader.Read())
    //            {
    //                var data = JsonConvert.DeserializeObject<Dictionary<string, object>>(result);
    //                if (data["ResponseNo"].Equals("0000"))
    //                {
    //                    result = "Y";
    //                }
    //                else
    //                {
    //                    result = data["ResponseNa"].ToString();
    //                    _logSrv.Log(LogLevel.Information, result);
    //                }
    //            }
    //        }
    //        else
    //        {
    //            _logSrv.Log(LogLevel.Information, result);
    //        }
    //    }
    //    catch (Exception ex)
    //    {
    //        _logSrv.Log(LogLevel.Information, ex);
    //    }


    //    return result;
    //}
    ////異動專案編號API
    //private string ChangeReportProject(UserInfoModel loginUser,string cocode, string reportno, string projno)
    //{
    //    var result = string.Empty;
    //    var _commonSrv = new CommonService();
    //    var _configSrv = new ConfigService();
    //    var APIName = cocode.Equals("Z") ? "ChangeZReportProject" : "ChangeReportProject";
    //    var url = string.Format("{0}/CommonApi/EIP/{1}", _configSrv.GetSetting("PreSiteURL"), APIName);
    //    object postdata = new { DailyNo = reportno, ChangedProjectNo = projno };
    //    try
    //    {
    //        var postapi = _commonSrv.PostAPI(loginUser.UserID, loginUser.UserPwd, url, JsonConvert.SerializeObject(postdata), out result);
    //        if (postapi)
    //        {
    //            JsonTextReader jsonTextReader = new JsonTextReader(new StringReader(result));
    //            jsonTextReader.SupportMultipleContent = true;
    //            if (jsonTextReader.Read())
    //            {
    //                var data = JsonConvert.DeserializeObject<Dictionary<string, object>>(result);
    //                if (data["ResponseNo"].Equals("0000"))
    //                {
    //                    result = "Y";
    //                }
    //                else
    //                {
    //                    result = data["ResponseNa"].ToString();
    //                    _logSrv.Log(LogLevel.Information, result);
    //                }
    //            }
    //        }
    //        else
    //        {
    //            _logSrv.Log(LogLevel.Information, result);
    //        }
    //    }
    //    catch (Exception ex)
    //    {
    //        _logSrv.Log(LogLevel.Information, ex);
    //    }


    //    return result;
    //}
    ////異動工作項目、工作類別、工時API
    //private string ChangeReportItem(UserInfoModel loginUser,string cocode, string docdate, string serino, string seq, string workitem, string worktype, string workhour,string setno)
    //{
    //    var result = string.Empty;
    //    var _commonSrv = new CommonService();
    //    var _configSrv = new ConfigService();
    //    var APIName = cocode.Equals("Z") ? "ChangeZReportItem" : "ChangeReportItem";
    //    var url = string.Format("{0}/CommonApi/EIP/{1}", _configSrv.GetSetting("PreSiteURL"), APIName);
    //    object postdata = new { };
    //    if (cocode.Equals("Z"))
    //        postdata = new { DocDate = docdate, SeriNo = serino, Seq = seq, ChangedWorkItem = workitem, ChangedSetNo = setno, ChangedWorkType = worktype, ChangedWorkHour = workhour };
    //    else
    //        postdata = new { DocDate = docdate, SeriNo = serino, Seq = seq, ChangedWorkItem = workitem, ChangedWorkType = worktype, ChangedWorkHour = workhour };
    //    try
    //    {
    //        var postapi = _commonSrv.PostAPI(loginUser.UserID, loginUser.UserPwd, url, JsonConvert.SerializeObject(postdata), out result);
    //        if (postapi)
    //        {
    //            JsonTextReader jsonTextReader = new JsonTextReader(new StringReader(result));
    //            jsonTextReader.SupportMultipleContent = true;
    //            if (jsonTextReader.Read())
    //            {
    //                var data = JsonConvert.DeserializeObject<Dictionary<string, object>>(result);
    //                if (data["ResponseNo"].Equals("0000"))
    //                {
    //                    result = "Y";
    //                }
    //                else
    //                {
    //                    result = data["ResponseNa"].ToString();
    //                    _logSrv.Log(LogLevel.Information, result);
    //                }
    //            }
    //        }
    //        else
    //        {
    //            _logSrv.Log(LogLevel.Information, result);
    //        }
    //    }
    //    catch (Exception ex)
    //    {
    //        _logSrv.Log(LogLevel.Information, ex);
    //    }


    //    return result;
    //}
    ////異動工作內容說明API
    //private string ChangeReportContent(UserInfoModel loginUser, string serino, string cocode, string forminstid, string docseq)
    //{
    //    var result = string.Empty;
    //    var _commonSrv = new CommonService();
    //    var _configSrv = new ConfigService();
    //    var APIName = cocode.Equals("Z") ? "ChangeZReportContent" : "ChangeReportContent";
    //    var url = string.Format("{0}/CommonApi/EIP/{1}", _configSrv.GetSetting("PreSiteURL"), APIName);
    //    object postdata = new { SeriNo = serino, CoCode = cocode, FormInstId = forminstid, DocSeq = docseq, Tablename="FRM036_D2" };
    //    try
    //    {
    //        var postapi = _commonSrv.PostAPI(loginUser.UserID, loginUser.UserPwd, url, JsonConvert.SerializeObject(postdata), out result);
    //        if (postapi)
    //        {
    //            JsonTextReader jsonTextReader = new JsonTextReader(new StringReader(result));
    //            jsonTextReader.SupportMultipleContent = true;
    //            if (jsonTextReader.Read())
    //            {
    //                var data = JsonConvert.DeserializeObject<Dictionary<string, object>>(result);
    //                if (data["ResponseNo"].Equals("0000"))
    //                {
    //                    result = "Y";
    //                }
    //                else
    //                {
    //                    result = data["ResponseNa"].ToString();
    //                    _logSrv.Log(LogLevel.Information, result);
    //                }
    //            }
    //        }
    //        else
    //        {
    //            _logSrv.Log(LogLevel.Information, result);
    //        }
    //    }
    //    catch (Exception ex)
    //    {
    //        _logSrv.Log(LogLevel.Information, ex);
    //    }


    //    return result;
    //}
    ////異動建議或改善事項說明API
    //private string ChangeReportSuggest(UserInfoModel loginUser, string serino, string cocode, string forminstid, string docseq)
    //{
    //    var result = string.Empty;
    //    var _commonSrv = new CommonService();
    //    var _configSrv = new ConfigService();
    //    var APIName = cocode.Equals("Z") ? "ChangeZReportSuggest" : "ChangeReportSuggest";
    //    var url = string.Format("{0}/CommonApi/EIP/{1}", _configSrv.GetSetting("PreSiteURL"), APIName);
    //    object postdata = new { SeriNo = serino, CoCode = cocode, FormInstId = forminstid, DocSeq = docseq, Tablename = "FRM036_D2" };
    //    try
    //    {
    //        var postapi = _commonSrv.PostAPI(loginUser.UserID, loginUser.UserPwd, url, JsonConvert.SerializeObject(postdata), out result);
    //        if (postapi)
    //        {
    //            JsonTextReader jsonTextReader = new JsonTextReader(new StringReader(result));
    //            jsonTextReader.SupportMultipleContent = true;
    //            if (jsonTextReader.Read())
    //            {
    //                var data = JsonConvert.DeserializeObject<Dictionary<string, object>>(result);
    //                if (data["ResponseNo"].Equals("0000"))
    //                {
    //                    result = "Y";
    //                }
    //                else
    //                {
    //                    result = data["ResponseNa"].ToString();
    //                    _logSrv.Log(LogLevel.Information, result);
    //                }
    //            }
    //        }
    //        else
    //        {
    //            _logSrv.Log(LogLevel.Information, result);
    //        }
    //    }
    //    catch (Exception ex)
    //    {
    //        _logSrv.Log(LogLevel.Information, ex);
    //    }


    //    return result;
    //}
    #endregion
    #endregion
    #endregion
}
class WorkItem
{
    public string LAYER_DESC1 { get; set; }
}
class WorkType
{
    public string LAYER_DESC2 { get; set; }
    public string DSC { get; set; }
}
class Projects
{
    public string PROJNO { get; set; }
    public string DSC { get; set; }
    public string SETNO { get; set; }
}
class WorkItems
{
    public string LAYER_NO1 { get; set; }
    public string LAYER_DESC1 { get; set; }
}
class WorkTypes
{
    public string LAYER_NO2 { get; set; }
    public string LAYER_DESC2 { get; set; }
    public string NO { get; set; }
    public string DSC { get; set; }
    public string SETNO { get; set; }
}

class OriSignUsers
{
    public string DocType { get; set; }
    public string FormInstID { get; set; }
    public string EmpNo { get; set; }
}
class CDeptNoLeaders
{
    public string CDeptNo { get; set; }
    public string CDeptLeader { get; set; }
}




public class ChangeReportDate
{
    public string DailyNo { get; set; }
    public string ChangedDate { get; set; }
}
public class ChangeReportProject
{
    public string DailyNo { get; set; }
    public string ChangedProjectNo { get; set; }
    public string ChangedProjectName { get; set; }
}
public class ChangeReportItem
{
    public string DocDate { get; set; }
    public string SeriNo { get; set; }
    public string Seq { get; set; }
    public string ChangedWorkItem { get; set; }
    public string ChangedSetNo { get; set; }
    public string ChangedWorkType { get; set; }
    public string ChangedWorkHour { get; set; }
}
public class ChangeReportContent
{
    public string SeriNo { get; set; }
    public string CoCode { get; set; }
    public string FormInstId { get; set; }
    public string DocSeq { get; set; }
    public string Tablename { get; set; }
}
public class ChangeReportSuggest
{
    public string SeriNo { get; set; }
    public string CoCode { get; set; }
    public string FormInstId { get; set; }
    public string DocSeq { get; set; }
    public string Tablename { get; set; }
}
public class ChangeReportMergeInput
{
    public ChangeReportDate ChangeReportDate { get; set; }
    public ChangeReportProject ChangeReportProject { get; set; }
    public List<ChangeReportItem> ChangeReportItems { get; set; }
    public ChangeReportContent ChangeReportContent { get; set; }
    public ChangeReportSuggest ChangeReportSuggest { get; set; }
}
public class Root
{
    public List<ChangeReportMergeInput> changeReportMergeInputs { get; set; }
}
public class ZRoot
{
    public List<ChangeReportMergeInput> changeZReportMergeInputs { get; set; }
}
public class RootOutPut 
{
    public List<ChangeReportMergeInputsOutput> changeReportMergeInputsOutputs { get; set; }
}
public class ChangeReportDateOutput
{
    public object ResponseCmd { get; set; }
    public object ResponseNo { get; set; }
    public object ResponseNa { get; set; }
    public object ResponseData { get; set; }
}
public class ChangeReportProjectOutput
{
    public object ResponseCmd { get; set; }
    public object ResponseNo { get; set; }
    public object ResponseNa { get; set; }
    public object ResponseData { get; set; }
}
public class ChangeReportItemOutput
{
    public string ResponseCmd { get; set; }
    public string ResponseNo { get; set; }
    public string ResponseNa { get; set; }
    public object ResponseData { get; set; }
}
public class ChangeReportContentOutput
{
    public object ResponseCmd { get; set; }
    public object ResponseNo { get; set; }
    public object ResponseNa { get; set; }
    public object ResponseData { get; set; }
}
public class ChangeReportSuggestOutput
{
    public object ResponseCmd { get; set; }
    public object ResponseNo { get; set; }
    public object ResponseNa { get; set; }
    public object ResponseData { get; set; }
}
public class ChangeReportMergeInputsOutput
{
    public ChangeReportDateOutput ChangeReportDateOutput { get; set; }
    public ChangeReportProjectOutput ChangeReportProjectOutput { get; set; }
    public List<ChangeReportItemOutput> ChangeReportItemOutputs { get; set; }
    public ChangeReportContentOutput ChangeReportContentOutput { get; set; }
    public ChangeReportSuggestOutput ChangeReportSuggestOutput { get; set; }
}


public class ZRootOutPut
{
    public List<ChangeZReportMergeInputsOutput> changeZReportMergeInputsOutputs { get; set; }
}
public class ChangeZReportDateOutput
{
    public string ResponseCmd { get; set; }
    public string ResponseNo { get; set; }
    public string ResponseNa { get; set; }
    public object ResponseData { get; set; }
}
public class ChangeZReportProjectOutput
{
    public string ResponseCmd { get; set; }
    public string ResponseNo { get; set; }
    public string ResponseNa { get; set; }
    public object ResponseData { get; set; }
}
public class ChangeZReportItemOutput
{
    public string ResponseCmd { get; set; }
    public string ResponseNo { get; set; }
    public string ResponseNa { get; set; }
    public object ResponseData { get; set; }
}
public class ChangeZReportContentOutput
{
    public string ResponseCmd { get; set; }
    public string ResponseNo { get; set; }
    public string ResponseNa { get; set; }
    public object ResponseData { get; set; }
}
public class ChangeZReportSuggestOutput
{
    public string ResponseCmd { get; set; }
    public string ResponseNo { get; set; }
    public string ResponseNa { get; set; }
    public object ResponseData { get; set; }
}
public class ChangeZReportMergeInputsOutput
{
    public ChangeZReportDateOutput ChangeZReportDateOutput { get; set; }
    public ChangeZReportProjectOutput ChangeZReportProjectOutput { get; set; }
    public List<ChangeZReportItemOutput> ChangeZReportItemOutputs { get; set; }
    public ChangeZReportContentOutput ChangeZReportContentOutput { get; set; }
    public ChangeZReportSuggestOutput ChangeZReportSuggestOutput { get; set; }
}