using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Security;
using System.Text;
using System.Threading.Tasks;
using System.Web;
using Topco.DAL;
using Topco.DAL.Services.DB;
using Topco.Utility.Services;

/// <summary>
/// BPM FlowPool GUID 模型
/// </summary>
public class BPMFlowPoolGUID
{
    public string GUID { get; set; }
}
/// <summary>
/// SAP POG (採購單) 相關服務
/// </summary>
public class SAPPOGService
{
    private const string FORM_ID = "SAPPOG";
    private readonly ILogService _logSrv;
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;


    public SAPPOGService()
    {
        _logSrv = new LogService();
        _dbSrv = new DbService();
        _procSrv = new ProcessService();
    }
    public SAPPOGService(IDbService dbSrv)
    {
        _logSrv = new LogService();
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }
    public SAPPOGService(IDbService dbSrv, ILogService logSrv)
    {
        _logSrv = logSrv;
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }

    /// <summary>
    /// 取得採購單主檔資料
    /// </summary>
    /// <param name="cocode">公司別</param>
    /// <param name="docType">文件類型</param>
    /// <param name="forminstid">表單實例ID</param>
    /// <param name="taskid">任務ID</param>
    /// <returns>採購單主檔資料</returns>
    public ZMMT0003 GetMasterData(string cocode, string docType, string forminstid, string taskid)
    {
        var sql = @"
            SELECT GUID, EBELN, ZVERSION, BSART, BATXT, 
                   CONVERT(VARCHAR, BEDAT, 120) as BEDAT, 
                   LIFNR, NAME_ORG1, BUKRS, EKORG, EKGRP, EKNAM, 
                   WAERS, ZTERM, VTEXT, ZTERM_MARK, WKURS, NETWR, ZTAX, ZNETWRIT, INCO1, INCO2_L, ZINCO_MARK, 
                   ZWELS, ZWELS_DSC, 
                   CONVERT(VARCHAR, Z_DATE, 120) as Z_DATE, 
                   ZCHANGE_DES, ZOPINION, ERNAM, CRNAM, 
                   CONVERT(VARCHAR, CRDAT, 120) as CRDAT, 
                   CRTIM
            FROM TOPCO_SAP..ZMMT0003
            WHERE GUID = @GUID AND EBELN = @forminstid
        ";

        var sqlParams = new
        {
            GUID = GetGUIDByTaskID(taskid),
            forminstid = forminstid
        };

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var result = ee.Query<ZMMT0003>(sql, sqlParams);

            if (result.Any()) return result.FirstOrDefault();
        }
        return new ZMMT0003();
    }

    /// <summary>
    /// 根據 TaskID 取得 GUID
    /// </summary>
    /// <param name="taskid">任務ID</param>
    /// <returns>GUID 字串，若未找到則返回空字串</returns>
    public string GetGUIDByTaskID(string taskid)
    {
        if (string.IsNullOrEmpty(taskid))
            return string.Empty;

        BPMFlowPoolGUID result = null;
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = "SELECT GUID FROM TOPCO_SAP..BPM_FlowPool WHERE TaskID = @TaskID";
            var sqlParams = new
            {
                TaskID = taskid
            };

            result = ee.Query<BPMFlowPoolGUID>(sql, sqlParams).FirstOrDefault();
        }

        if (result == null) return string.Empty;

        return result.GUID ?? string.Empty;
    }

    /// <summary>
    /// 取得採購單明細資料
    /// </summary>
    /// <param name="cocode">公司別</param>
    /// <param name="docType">文件類型</param>
    /// <param name="forminstid">表單實例ID</param>
    /// <param name="taskid">任務ID</param>
    /// <returns>採購單明細資料清單</returns>
    public List<ZMMT0003A> GetDetailData(string cocode, string docType, string forminstid, string taskid)
    {
        var sql = @"
            SELECT GUID, EBELN, EBELP, ZVERSION, BANFN, BNFPO, BEDNR, LOEKZ, KNTTP, TXZ01, ZSPEC, 
                   MENGE, MEINS, CONVERT(VARCHAR, EEIND, 120) as EEIND, NETPR, ZAMOUNT, PEINH, MATKL, WGBEZ, KOSTL, SAKTO, 
                   ANLN1, ANLKL, TXT50_ANGT, ZMEMO, MWSKZ, ZMWSKZ_DES, ZREQ_ID, MENGE_GR
            FROM TOPCO_SAP..ZMMT0003A
            WHERE GUID = @GUID AND EBELN = @forminstid
        ";

        var sqlParams = new
        {
            GUID = GetGUIDByTaskID(taskid),
            forminstid = forminstid
        };

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var result = ee.Query<ZMMT0003A>(sql, sqlParams);
            if (result != null)
                return result.ToList();
            return new List<ZMMT0003A>();
        }
    }

    /// <summary>
    /// 退件SAP資料異動處置
    /// </summary>
    /// <param name="model">退件資料模型</param>
    /// <returns>處理是否成功</returns>
    public bool RecedeTransaction(SAPPOG model, POGRecedeTXNModel modelPOGRecede)
    {
        try
        {
            // 取得現有的主檔資料
            var masterData = GetMasterData(model.Cocode, model.DocType, model.FormInstID, model.TaskID);

            var guid = string.Empty;
            var originalGuid = GetGUIDByTaskID(model.TaskID); // 原始GUID
            if (modelPOGRecede.IsToApply)
            {//退件回申請人處置
             
            };
            using (var ee = _dbSrv.CreateExecutionEngine("SAPConnString"))
            {
                ee.BeginTransaction();

                // 生成新的GUID用於ZMMT0020
                guid = ee.ExecuteScalar("SELECT FORMAT(SYSDATETIME(), 'yyyyMMddHHmmssfff') + RIGHT('000' + CAST(ABS(CHECKSUM(NEWID())) % 1000 AS VARCHAR), 3)").ToString();

                var _configSrv = new ConfigService();
                var paramZMMT0020 = new
                {
                    GUID = guid,
                    EBELN = model.FormInstID,
                    STATUS = "N", // 退件狀態
                    approval_date = DateTime.Now.ToString("yyyyMMdd"), // 核准日期
                    purch_agent = masterData.ERNAM ?? "", // 採購人員
                    purch_manager = "", // 採購主管
                    ceo = "", // 總經理
                    chairman = "", // 董事長
                    po_url = string.Format("{0}/BPM/yzsoft/forms/Read.aspx?tid={1}", _configSrv.GetSetting("PreSiteURL"), model.TaskID), // 採購單URL
                    O_GUID = originalGuid ?? "" // 原始GUID
                };

                // 先刪除可能存在的舊資料
                ee.Execute("DELETE FROM TOPCO_SAP..ZMMT0020 WHERE EBELN = @EBELN", new { EBELN = model.FormInstID });

                // 插入ZMMT0020資料
                ee.Execute(@"INSERT INTO TOPCO_SAP..ZMMT0020(GUID,EBELN,STATUS,approval_date,purch_agent,purch_manager,ceo,chairman,po_url,O_GUID)
                            VALUES(@GUID,@EBELN,@STATUS,@approval_date,@purch_agent,@purch_manager,@ceo,@chairman,@po_url,@O_GUID)", paramZMMT0020);

                ee.Commit();
            }

            // 記錄到BPM FlowPool
            using (var ee = _dbSrv.CreateExecutionEngine("SAPConnString"))
            {
                ee.BeginTransaction();

                // 先刪除可能存在的記錄
                ee.Execute("DELETE FROM TOPCO_SAP..BPM_FlowPool WHERE TaskID = @TaskID", new { TaskID = model.TaskID });

                // 插入新記錄
                ee.Execute("INSERT INTO TOPCO_SAP..BPM_FlowPool(TaskID, GUID) VALUES(@TaskID, @GUID)", new { TaskID = model.TaskID, GUID = guid });

                //控制檔 Control_File  
                var paramsControl_File = new
                {
                    SPEC_ID = "MM-03", // 採購單規格ID
                    GUID = guid,
                    Sender = "BPM",
                    Receiver = "SAP",
                    Table_Name = "ZMMT0020",
                    Data_Count = 1M,
                    Table_Count = 1M
                };
                ee.Execute(@"INSERT INTO TOPCO_SAP..Control_File(SPEC_ID,GUID,Sender,Receiver,Table_Name,Data_Count,Table_Count,Sender_DateTime)
                            VALUES(@SPEC_ID,@GUID,@Sender,@Receiver,@Table_Name,@Data_Count,@Table_Count,GETDATE())", paramsControl_File);

                ee.Commit();
            }
            
            return true;
        }
        catch (Exception ex)
        {
            _logSrv.Log(LogLevel.Warning, ex, string.Format("退件SAP資料異動處置失敗,{0}", Newtonsoft.Json.JsonConvert.SerializeObject(model)));
            return false;
        }
    }

    ///// <summary>
    ///// 更新SAP資料表狀態
    ///// </summary>
    ///// <param name="model">SAP POG 模型</param>
    ///// <param name="status">SAPStatus</param>
    //public void UpdateSAPStatus(SAPPOG model, string status)
    //{
    //    var taskID = !string.IsNullOrEmpty(model.TaskID) ? model.TaskID : "";
    //    var sqlParams = new
    //    {
    //        GUID = GetGUIDByTaskID(taskID),
    //        EBELN = model.FormInstID,
    //        STATUS = status
    //    };

    //    try
    //    {
    //        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
    //        {
    //            ee.Execute("UPDATE TOPCO_SAP..ZMMT0003 SET ZOPINION = @STATUS WHERE GUID = @GUID AND EBELN = @EBELN", sqlParams);
    //        }
    //    }
    //    catch (Exception ex)
    //    {
    //        _logSrv.Log(LogLevel.Warning, ex, string.Format("更新SAP狀態失敗,TaskID:{0},Status:{1}", taskID, status));
    //    }
    //}

    /// <summary>
    /// 插入SAP採購單資料到ZMMT0020
    /// </summary>
    /// <param name="model">SAP POG 模型</param>
    public void InsertSAPInbound(SAPPOG model)
    {
        // 取得現有的主檔資料
        var masterData = GetMasterData(model.Cocode, model.DocType, model.FormInstID, model.TaskID);
        
        var guid = string.Empty;
        var originalGuid = GetGUIDByTaskID(model.TaskID); // 原始GUID

        using (var ee = _dbSrv.CreateExecutionEngine("SAPConnString"))
        {
            ee.BeginTransaction();

            // 生成新的GUID用於ZMMT0020
            guid = ee.ExecuteScalar("SELECT FORMAT(SYSDATETIME(), 'yyyyMMddHHmmssfff') + RIGHT('000' + CAST(ABS(CHECKSUM(NEWID())) % 1000 AS VARCHAR), 3)").ToString();
            
            var _configSrv = new ConfigService();
            var paramZMMT0020 = new
            {
                GUID = guid,
                EBELN = model.FormInstID,
                STATUS = "A", // 狀態
                approval_date = DateTime.Now.ToString("yyyyMMdd"), // 核准日期
                purch_agent = masterData.ERNAM ?? "", // 採購人員
                purch_manager = "", // 採購主管
                ceo = "", // 總經理
                chairman = "", // 董事長
                po_url = string.Format("{0}/BPM/yzsoft/forms/Read.aspx?tid={1}", _configSrv.GetSetting("PreSiteURL"), model.TaskID), // 採購單URL
                O_GUID = originalGuid ?? "" // 原始GUID
            };
            
            // 先刪除可能存在的舊資料
            ee.Execute("DELETE FROM TOPCO_SAP..ZMMT0020 WHERE EBELN = @EBELN", new { EBELN = model.FormInstID });
            
            // 插入ZMMT0020資料
            ee.Execute(@"INSERT INTO TOPCO_SAP..ZMMT0020(GUID,EBELN,STATUS,approval_date,purch_agent,purch_manager,ceo,chairman,po_url,O_GUID)
                        VALUES(@GUID,@EBELN,@STATUS,@approval_date,@purch_agent,@purch_manager,@ceo,@chairman,@po_url,@O_GUID)", paramZMMT0020);

            ee.Commit();
        }

        // 記錄到BPM FlowPool
        using (var ee = _dbSrv.CreateExecutionEngine("SAPConnString"))
        {
            ee.BeginTransaction();

            // 先刪除可能存在的記錄
            ee.Execute("DELETE FROM TOPCO_SAP..BPM_FlowPool WHERE TaskID = @TaskID", new { TaskID = model.TaskID });
            
            // 插入新記錄
            ee.Execute("INSERT INTO TOPCO_SAP..BPM_FlowPool(TaskID, GUID) VALUES(@TaskID, @GUID)", new { TaskID = model.TaskID, GUID = guid });

            //控制檔 Control_File  
            var paramsControl_File = new
            {
                SPEC_ID = "MM-03", // 採購單規格ID
                GUID = guid,
                Sender = "BPM",
                Receiver = "SAP",
                Table_Name = "ZMMT0020",
                Data_Count = 1M,
                Table_Count = 1M
            };
            ee.Execute(@"INSERT INTO TOPCO_SAP..Control_File(SPEC_ID,GUID,Sender,Receiver,Table_Name,Data_Count,Table_Count,Sender_DateTime)
                        VALUES(@SPEC_ID,@GUID,@Sender,@Receiver,@Table_Name,@Data_Count,@Table_Count,GETDATE())", paramsControl_File);
            
            ee.Commit();
        }
    }

    /// <summary>
    /// 取得所有會簽人員資料
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="LoginUser"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns>
    public string GetAllUsersInStationB(SAPPOGData formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN);

        if (string.IsNullOrEmpty(nextUser)) return string.Empty;

        return nextUser;
    }

    /// <summary>
    /// 取得所有高階主管簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="LoginUser"></param>
    /// <param name="bpStation"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationA(SAPPOGData formData)
    {
        var nextUser = "";
        var nextUsers = "";
        var nextUsersList = new List<string>();
        var bpChainId = "supers-1";
        var chairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman");
        var masterChairman = _procSrv.GetBPRoleUser("A", "Chairman"); //崇越董事長
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董
        var originalChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman");//所屬公司董事長
        var appendUserId = "";
        var currentUser = formData.APP_EFORM_COMMON.ApplyEmpNo;
        var bpchainnextuser = "";
        var masterData = GetMasterData(formData.SAPPOG.Cocode, formData.SAPPOG.DocType, formData.SAPPOG.FormInstID, formData.SAPPOG.TaskID);
        var NETWR = masterData.NETWR;//未稅金額


        if (formData.APP_EFORM_COMMON.Cocode == "H" || formData.APP_EFORM_COMMON.Cocode == "H01" )
        {
            if (NETWR <= 80000) // 8萬(含)以下
            {
                bpChainId = "supers-1";//執行長級
            }
            else // 3萬以上
            {
                bpChainId = "supers-0";//董事長級
            }

        }
        else if(formData.APP_EFORM_COMMON.Cocode == "J15")
        {
            bpChainId = "supers-0";//董事長級
        }
        else if (formData.APP_EFORM_COMMON.Cocode == "J21")
        {
            bpChainId = "supers-3";//總經理級
        }
        else if (formData.APP_EFORM_COMMON.Cocode == "k")
        {
            if (NETWR <= 20000) 
            {
                bpChainId = "supers-4";//副總經理級
            }
            else 
            {
                bpChainId = "supers-3";//總經理級
            }
        }
        else if (formData.APP_EFORM_COMMON.Cocode == "A01")
        {
            bpChainId = "supers-6";//部經理級
        }
        else if (formData.APP_EFORM_COMMON.Cocode == "003")
        {
            bpChainId = "supers-6";
        }
        else if (formData.APP_EFORM_COMMON.Cocode == "J18")
        {
            bpChainId = "supers-6";
        }
        else
        {//預設公司
            // 根據未稅金額決定簽核層級
            if (NETWR <= 30000) // 3萬(含)以下
            {
                bpChainId = "supers-4";//副總級
            }
            else // 3萬以上
            {
                bpChainId = "supers-1";//執行長級
            }
        }

           

        //撈取原本要簽核的人
        var foodchainuser = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo, appendUserId);
        List<string> foodchainuserlist = foodchainuser.Split(';').ToList();

        var foodchainuserleader = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
        List<string> foodchainuserleaderlist = foodchainuserleader.Split(';').ToList();

       

        //將撈取的人重新排序，這作法為了確保集董在最後一個簽核
        if (foodchainuserlist.Contains(groupChairman))
        {
            foodchainuserlist.RemoveAll(x => x == groupChairman);
            foodchainuserlist.Add(groupChairman);
        }

        
        //策略長室流程，先帶入申請人和階層主管原本簽核人的第一位
        bpchainnextuser = foodchainuserlist[0];
        nextUser = _procSrv.ChangeToGChairman(formData.APP_EFORM_COMMON.Cocode, formData.APP_EFORM_COMMON.ApplyEmpNo, currentUser, bpchainnextuser, masterChairman, groupChairman);
        nextUsersList.Add(nextUser);
        for (var i = 0; i < foodchainuserlist.Count(); i++)
        {
            //原本簽核人非最後一位簽核人，假設有ABC三個簽核人，就是要跑AB、再跑BC，一個是現在簽核人currentuser，另一個是下一位簽核人bpchainnextuser
            if (!i.Equals(foodchainuserlist.Count() - 1))
            {
                currentUser = foodchainuserlist[i];
                bpchainnextuser = foodchainuserlist[i + 1];
            }
            //原本簽核人為最後一位簽核人
            else
            {
                currentUser = foodchainuserlist[i];
                bpchainnextuser = "";
            }
            //將上述的值帶入跑策略長室流程
            nextUser = _procSrv.ChangeToGChairman(formData.APP_EFORM_COMMON.Cocode, formData.APP_EFORM_COMMON.ApplyEmpNo, currentUser, bpchainnextuser, masterChairman, groupChairman);

            //跑完後有下一位簽核人就加入
            if (!string.IsNullOrEmpty(nextUser))
            {
                nextUsersList.Add(nextUser);
            }
            //若無下一位簽核人，依照下列判斷加入對應的簽核人
            else
            {

            }
        }


        //然後將簽核人list做重複過濾
        nextUsersList = nextUsersList.Distinct().ToList();
        //再將列表做重新排序，集董一定要在最後一個
        if (nextUsersList.Contains(groupChairman))
        {

            // 安永除了直屬郭董的同仁外，一律不給郭董簽核
            if (new List<string> { "J07", "J10", "J17" }.Any(x => formData.APP_EFORM_COMMON.Cocode == x))
            {
                if (foodchainuserleaderlist[0].Contains(groupChairman))
                {
                    nextUsersList.RemoveAll(x => x == groupChairman);
                    nextUsersList.Add(groupChairman);
                }
                else
                {
                    nextUsersList.RemoveAll(x => x == groupChairman);
                }
            }
            else
            {
                nextUsersList.RemoveAll(x => x == groupChairman);
                nextUsersList.Add(groupChairman);
            }
        }

        //再將過濾完的簽核人list加上分號並組成字串，就是階層主管簽核人的資料
        nextUsers = string.Join(";", nextUsersList.ToArray());


        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;


        return nextUsers;

    }
}


