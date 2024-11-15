using BPM;
using BPM.Client;
using Newtonsoft.Json;
using System;
using System.Collections;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Linq;
using System.Runtime.Remoting.Metadata.W3cXsd2001;
using System.Threading.Tasks;
using System.Web;
using System.Web.Caching;
using System.Web.Security;
using System.Xml;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;
using YZSoft.Web.DAL;

/// <summary>
/// BPMService 的摘要描述
/// </summary>
public class BPMService
{
    private readonly IBPMClientService _bpmClientSrv;
    private readonly IDbService _dbSrv;
    private readonly ILogService _logSrv;

    public BPMService()
    {
        _bpmClientSrv = new BPMClientService();
        _dbSrv = new DbService();
        _logSrv = new LogService();
    }

    public BPMService(IDbService dbSrv)
    {
        _bpmClientSrv = new BPMClientService();
        _dbSrv = dbSrv;
        _logSrv = new LogService();
    }

    /// <summary>
    /// 是否在同一間公司有身處不同部門
    /// </summary>
    /// <param name="cocode">公司別</param>
    /// <param name="empno">工號</param>
    /// <param name="options">不同公司別資料</param>
    /// <returns></returns>
    public bool HasMultipleDept(string cocode, string empno, out Dictionary<string, string> options, bool isShowPracticeDept = true)
    {
        var dic = new Dictionary<string, string>();
        try
        {
            var sql = @"
                select m3.cocode,m3.deptno as UserDeptNo,m2.deptabbv as UserDeptName,m1.coabbv,m3.practice_cocode,m3.practice_deptno,pm2.deptabbv as Practice_Deptabbv,pm1.coabbv as Practice_Coabbv
                from dcd003$master m3
                left join dcd001$master m1 on m1.cocode = m3.cocode
                left join dcd002$master m2 on m2.cocode = m3.cocode and m2.deptno = m3.deptno
                left join dcd001$master pm1 on pm1.cocode = m3.practice_cocode
                left join dcd002$master pm2 on pm2.cocode = m3.practice_cocode and pm2.deptno = m3.practice_deptno
                where m3.cocode =:cocode and m3.empno like '_'||:empno and m3.quitdate is null
            ";
            var sqlParams = new
            {
                cocode = cocode,
                empno = empno.Substring(1)
            };
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
            {
                var data = ee.Query<UserInfoModel>(sql, sqlParams);

                foreach (var item in data)
                {
                    var key = item.UserDeptNo;
                    var value = item.UserDeptName;

                    if (isShowPracticeDept && !string.IsNullOrEmpty(item.Practice_Deptno))
                    {
                        value = string.Format("{0} / {1}", item.UserDeptName, item.Practice_Deptabbv);

                        //不同公司別的服務部門才要特別顯示公司名稱
                        if (item.CoCode != item.Practice_Cocode) value += string.Format("({0})", item.Practice_Coabbv);
                    }

                    if (dic.ContainsKey(key)) continue;

                    dic.Add(key, value);
                }
            }
        }
        catch (Exception ex)
        {
            _logSrv.Log(LogLevel.Information, ex, string.Format("HasMultipleDept: cocode={0},empno={1} ", cocode, empno));
        }

        options = dic;
        return dic.Count > 1;
    }

    /// <summary>
    /// 取得BPM部門資訊
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="empno"></param>
    /// <returns></returns>
    public OU GetOU(string cocode, string empno)
    {
        using (var conn = _bpmClientSrv.GetConnection())
        {
            return GetOU(conn, cocode, empno);
        }
    }
    /// <summary>
    /// 取得BPM部門資訊
    /// </summary>
    /// <param name="conn"></param>
    /// <param name="cocode"></param>
    /// <param name="empno"></param>
    /// <returns></returns>
    public OU GetOU(BPMConnection conn, string cocode, string empno)
    {
        try
        {
            var member = GetMember(conn, cocode, empno);
            if (member == null) return new OU();

            return member.GetParentOU(conn);
        }
        catch (Exception ex)
        {
            _logSrv.Log(LogLevel.Information, ex);
        }

        return new OU();
    }
    /// <summary>
    /// 取得BPM人員資訊
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="empno"></param>
    /// <returns></returns>
    public Member GetMember(string cocode, string empno)
    {
        using (var conn = _bpmClientSrv.GetConnection())
        {
            return GetMember(conn, cocode, empno);
        }
    }
    /// <summary>
    /// 取得BPM人員資訊
    /// </summary>
    /// <param name="conn"></param>
    /// <param name="cocode"></param>
    /// <param name="empno"></param>
    /// <returns></returns>
    public Member GetMember(BPMConnection conn, string cocode, string empno)
    {
        try
        {
            var members = OrgSvr.SearchMember(conn, empno);
            foreach (Member member in members)
            {
                var ou = member.GetParentOU(conn);

                if (ou == null) continue;

                if (ou.Code.StartsWith(cocode)) return member;
            }
        }
        catch (Exception ex)
        {
            _logSrv.Log(LogLevel.Information, ex);
        }

        return new Member();
    }
    /// <summary>
    /// 取得BPM部門代號
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="empno"></param>
    /// <returns></returns>
    public string GetDeptno(string cocode, string empno)
    {
        var ou = GetOU(cocode, empno);

        if (ou == null || string.IsNullOrEmpty(ou.Code)) return string.Empty;

        return ou.Code.Split('-').LastOrDefault();
    }
    /// <summary>
    /// 取得BPM腳色人員資料
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="roleId"></param>
    /// <returns></returns>
    public MemberCollection GetBPRoleUser(string cocode, string roleId)
    {
        using (var conn = _bpmClientSrv.GetConnection())
        {
            return GetBPRoleUser(conn, cocode, roleId);
        }
    }
    /// <summary>
    /// 取得BPM腳色人員資料
    /// </summary>
    /// <param name="conn"></param>
    /// <param name="cocode"></param>
    /// <param name="roleId"></param>
    /// <returns></returns>
    public MemberCollection GetBPRoleUser(BPMConnection conn, string cocode, string roleId)
    {
        var result = new MemberCollection();
        try
        {
            var code = string.Format("{0}-00000", cocode);
            var company = OU.TryGetOUFromCode(conn, code);
            var roleFullName = string.Format("{0}/{1}", company.FullName, roleId);
            var members = Role.GetMembers(conn, roleFullName);

            foreach (Member member in members)
            {
                if (member.FullName.Contains(company.FullName)) result.Add(member);
            }
        }
        catch (Exception ex)
        {
            _logSrv.Log(LogLevel.Information, ex);
        }
        return result;
    }
    /// <summary>
    /// 取得BPM暫存XML資料格式
    /// </summary>
    /// <param name="did"></param>
    /// <returns></returns>
    public string GetXMLDraftFormData(string did)
    {
        if (string.IsNullOrEmpty(did)) return string.Empty;

        var xmlDraftFormData = string.Empty;
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMDBConnString))
        {
            var sql = "select FormData from BPMInstDrafts where DraftID = @did";
            var sqlParams = new { did = did };

            xmlDraftFormData = ee.ExecuteScalar<string>(sql, sqlParams);
        }

        if (string.IsNullOrEmpty(xmlDraftFormData)) return string.Empty;

        return xmlDraftFormData;
    }
    /// <summary>
    /// BPM XML字串轉換成JSON格式
    /// </summary>
    /// <typeparam name="T"></typeparam>
    /// <param name="xml"></param>
    /// <returns></returns>
    public string ConvertXmlToJson<T>(string xml)
    {
        if (string.IsNullOrEmpty(xml)) return string.Empty;

        var doc = new XmlDocument();
        doc.LoadXml(xml);

        var pops = typeof(T).GetProperties();
        for (int i = 0; i < pops.Length; i++)
        {
            if (!pops[i].PropertyType.Name.Contains("List")) continue;

            var popName = pops[i].Name;
            var listTag = doc.GetElementsByTagName(popName);

            //當XML格式資料為List格式且只有一筆資料時，則強制將其JSON格式轉換成Array格式
            if (listTag.Count == 1)
            {
                var attribute = doc.CreateAttribute("json", "Array", "http://james.newtonking.com/projects/json");
                attribute.InnerText = "true";
                var node = listTag.Item(0) as XmlElement;
                node.Attributes.Append(attribute);
            }
        }

        #region 莫名其妙的BPM，bool的欄位有時候會給true/false，有時候給0/1
        XmlNode nodeIsCosignByAdd = null;
        if (doc.SelectNodes("FormData/APP_EFORM_COMMON/IsCosignByAdd").Count > 0) nodeIsCosignByAdd = doc.SelectNodes("FormData/APP_EFORM_COMMON/IsCosignByAdd")[0];
        if (nodeIsCosignByAdd != null && !string.IsNullOrEmpty(nodeIsCosignByAdd.InnerText))
        {
            var IsCosignByAdd = false;
            bool.TryParse(nodeIsCosignByAdd.InnerText, out IsCosignByAdd);
            nodeIsCosignByAdd.InnerText = Convert.ToString(IsCosignByAdd).ToLower();
        }
        #endregion

        var json = JsonConvert.SerializeXmlNode(doc);
        if (json.Contains("FormData"))
        {
            //去掉最外層節點
            json = json.Replace("{\"FormData\":", "");
            json = json.Substring(0, json.Length - 1);
        }

        return json;
    }
    /// <summary>
    /// 取得表單Json格式資料
    /// </summary>
    /// <typeparam name="T"></typeparam>
    /// <param name="ee"></param>
    /// <param name="tid"></param>
    /// <returns></returns>
    public string GetJsonFormData<T>(string tid)
    {
        if (string.IsNullOrEmpty(tid)) return string.Empty;

        _logSrv.Log(LogLevel.Information, string.Format("開始 GetJsonFormData:{0}", tid));
        var json = string.Empty;
        var props = typeof(T).GetProperties();
        var sql = "select * from {0} where TaskID = @TaskID";
        var sqlParams = new { TaskID = tid };

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            for (int i = 0; i < props.Length; i++)
            {
                var prop = props[i];
                var propName = prop.Name;
                var propTypeName = prop.PropertyType.Name;
                var qSql = string.Format(sql, propName);
                _logSrv.Log(LogLevel.Information, string.Format("開始抓取資訊 GetJsonFormData:{0} {1}", tid, propName));
                var data = ee.Query<dynamic>(qSql, sqlParams);
                _logSrv.Log(LogLevel.Information, string.Format("結束抓取資訊 GetJsonFormData:{0} {1}", tid, propName));
                var singleJson = JsonConvert.SerializeObject(data.FirstOrDefault());

                if (propTypeName.Contains("List")) singleJson = JsonConvert.SerializeObject(data);

                json += propName + ":" + singleJson + ",";
            }
        }

        json = "{" + json + "}";
        _logSrv.Log(LogLevel.Information, string.Format("結束 GetJsonFormData:{0}", tid));
        return json;
    }
    /// <summary>
    /// 取得表單節點名稱
    /// </summary>
    /// <param name="tid"></param>
    /// <param name="pid"></param>
    /// <returns></returns>
    public string GetNodeName(string tid, string pid)
    {
        var taskId = -1;
        var stepId = -1;

        if (!int.TryParse(tid, out taskId) || !int.TryParse(pid, out stepId)) return string.Empty;

        using (var conn = _bpmClientSrv.GetConnection())
        {
            var step = BPMTask.GetAllSteps(conn, taskId).FirstOrDefault(x => x.StepID == stepId);
            if (step == null) return string.Empty;

            return step.NodeName;
        }
    }
    /// <summary>
    /// 設定BPM語系
    /// </summary>
    /// <param name="lang"></param>
    public void SetLangPersistent(string lang)
    {
        var lcid = 1028;
        switch (lang)
        {
            case "zh_CN":
                lcid = 2052;
                break;
            case "en_US":
                lcid = 1033;
                break;
            case "ja_JP":
                lcid = 1041;
                break;
        }
        YZAuthHelper.SetLangPersistent(lcid);
    }
    /// <summary>
    /// 公開指定表單給特定對象
    /// </summary>
    /// <param name="conn"></param>
    /// <param name="taskId"></param>
    /// <param name="account"></param>
    /// <returns></returns>
    public User TaskPublic(BPMConnection conn, int taskId, string account)
    {
        return BPMTask.Public(conn, taskId, account);
    }
    /// <summary>
    /// 取得流程名稱
    /// </summary>
    /// <param name="taskId"></param>
    /// <returns></returns>
    public string GetProcessName(int taskId)
    {
        if (taskId < 0) return string.Empty;

        try
        {
            var cache = HttpRuntime.Cache;
            var cacheKey = string.Format("ProcessName_{0}", taskId);

            if (cache.Get(cacheKey) == null)
            {
                using (var conn = _bpmClientSrv.GetConnection())
                {
                    var task = new BPMTask();
                    task.Open(conn, taskId);

                    cache.Insert(cacheKey, task.ProcessName, null, DateTime.Now.AddMinutes(3), Cache.NoSlidingExpiration);
                }
            }

            return Convert.ToString(cache.Get(cacheKey));
        }
        catch (Exception ex)
        {
            _logSrv.Log(LogLevel.Information, ex, "taskid:" + taskId);
        }
        return string.Empty;
    }
    /// <summary>
    /// 將剛發出的流程回朔至指定流程
    /// </summary>
    /// <param name="taskid">流程編號</param>
    /// <param name="stepid">當前關卡編號</param>
    /// <returns></returns>
    public bool StepRollBack(int? taskid, int? stepid)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMDBConnString))
        {
            try
            {
                if (stepid == null || !stepid.HasValue)
                {
                    ee.Execute("update BPMDB.dbo.BPMInstTasks set State = 'Aborted' where TaskID =@TaskID", new { TaskID = taskid.Value });
                    return true;
                }

                var sqlParams = new
                {
                    taskid = taskid.Value,
                    stepid = stepid.Value
                };

                ee.BeginTransaction();

                //刪除後續流程資料(非同關卡)
                ee.Execute(@"
                    delete t
                    FROM BPMInstProcSteps t
                    INNER JOIN BPMInstProcSteps s on t.TaskID = s.TaskID and s.StepID = @stepid and s.HumanStep = 1
                    where t.TaskID = @taskid and t.ReceiveAt >= s.FinishAt and t.BelongConsignID is null
                ", sqlParams);
                //刪除後續加簽資料
                ee.Execute(@"
                    delete BPMDB.dbo.BPMInstProcSteps 
                    where TaskID = @taskid and BelongConsignID in (select RisedConsignID from BPMDB.dbo.BPMInstProcSteps where StepID=@stepid and TaskID = @taskid and StepID=@stepid and RisedConsignID is not null)
                ", sqlParams);
                //回朔原關卡資訊
                ee.Execute(@"
                    update BPMDB.dbo.BPMInstProcSteps  set FinishAt=null,SelAction=null,HandlerAccount=null
                    where TaskID = @taskid and StepID = @stepid
                ", sqlParams);
                //回朔歸檔任務資訊
                ee.Execute(@"
                    update BPMDB.dbo.BPMInstTasks  set State = 'Running', FinishAt = null
                    where TaskID = @taskid and State = 'Approved' 
                ", sqlParams);

                ee.Commit();
                return true;
            }
            catch (Exception ex)
            {
                ee.Rollback();
                _logSrv.Log(LogLevel.Warning, ex, string.Format("回朔流程失敗,TaskID:{0},StepID:{1}", taskid, stepid));
                return false;
            }
        }
    }
    /// <summary>
    /// 取消表單刪除
    /// </summary>
    /// <param name="taskId">流程編號</param>
    /// <returns></returns>
    public bool CancelDelete(int taskId)
    {
        var stepId = -1;
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMDBConnString))
        {
            try
            {
                var data = ee.ExecuteScalar("select max(StepID) from BPMDB.dbo.BPMInstProcSteps where TaskID = @TaskId group by TaskID", new { TaskId = taskId });

                if (!int.TryParse(Convert.ToString(data), out stepId)) return false;

                var sqlParams = new { StepId = stepId };

                ee.BeginTransaction();

                ee.Execute(@"
                    update t set t.State = s.Memo,t.OptUser = null,t.OptAt = null,t.OptMemo=null
                    from BPMDB.dbo.BPMInstProcSteps s
                    inner join BPMDB.dbo.BPMInstTasks t on s.TaskID = t.TaskID
                    where s.StepID = @StepId and s.SelAction = 'sysDelete'
                ", sqlParams);

                ee.Execute("delete BPMDB.dbo.BPMInstProcSteps where StepID = @StepId  and SelAction = 'sysDelete'", sqlParams);

                ee.Commit();

                return true;
            }
            catch (Exception ex)
            {
                ee.Rollback();
                _logSrv.Log(LogLevel.Warning, ex, string.Format("取消表單刪除失敗,TaskID:{0},StepID:{1}", taskId, stepId));
            }
            return false;
        }
    }
    /// <summary>
    /// 取得流程號碼
    /// </summary>
    /// <param name="taskId"></param>
    /// <returns></returns>
    public string GetProcessNameByTaskId(int taskId)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMDBConnString))
        {
            var data = ee.ExecuteScalar("select ProcessName from BPMDB.dbo.BPMInstTasks where TaskID =@TaskID", new { TaskID = taskId });
            return Convert.ToString(data);
        }
    }
    /// <summary>
    /// 取得流程關卡資訊
    /// </summary>
    /// <param name="taskId">流程編號</param>
    /// <param name="stepId">流程節點編號</param>
    /// <returns></returns>
    public BPMInstProcSteps GetProcStep(int taskId, int stepId)
    {
        var sql = "select ProcessName,ProcessVersion,NodeName,OwnerAccount,AgentAccount,ConsignOwnerAccount from BPMDB.dbo.BPMInstProcSteps where TaskID=@TaskID and StepID=@StepID";
        var sqlParams = new
        {
            TaskID = taskId,
            StepId = stepId,
        };

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMDBConnString))
        {
            var result = ee.Query<BPMInstProcSteps>(sql, sqlParams);
            return result.FirstOrDefault();
        }
    }
    /// <summary>
    /// 刪除暫存表單
    /// </summary>
    /// <param name="dfaftid"></param>
    /// <returns></returns>
    public bool DeleteDraft(string dfaftid)
    {
        try
        {
            using (var conn = _bpmClientSrv.GetConnection())
            {
                _bpmClientSrv.DeleteDraft(conn, dfaftid);
            }
            return true;
        }
        catch (Exception ex)
        {
            _logSrv.Log(logLevel: LogLevel.Warning, message: string.Format("暫存表單刪除失敗：{0}", dfaftid));
        }
        return false;
    }
    /// <summary>
    /// 透過表單附件編號取得寄信夾檔
    /// </summary>
    /// <param name="fileIds"></param>
    /// <returns></returns>
    //public List<System.Net.Mail.Attachment> FileIdToMailAttachments(string fileIds)
    //{
    //    return FileIdToMailAttachments(fileIds: fileIds.Split(';').ToList());
    //}


    /// <summary>
    /// 透過表單附件編號取得寄信夾檔
    /// </summary>
    /// <param name="fileIds"></param>
    /// <returns></returns>
    /// <exception cref="Exception"></exception>
    public List<System.Net.Mail.Attachment> FileIdToMailAttachments(string[] fileIds, string[] fileNames)
    {
        var result = new List<System.Net.Mail.Attachment>();

        for (int i = 0; i < fileIds.Length; i++)
        {
            string fileId = fileIds[i];
            string fileName = fileNames.Length > i ? fileNames[i] : string.Empty; // 取得對應的檔名

            AttachmentInfo attachment;
            using (IYZDbProvider provider = YZDbProviderManager.DefaultProvider)
            using (IDbConnection cn = provider.OpenConnection())
            {
                attachment = AttachmentManager.GetAttachmentInfo(provider, cn, fileId);
            }

            var filePath = AttachmentInfo.FileIDToPath(fileId, AttachmentManager.AttachmentRootPath);

            if (!System.IO.File.Exists(filePath))
            {
                _logSrv.Log(LogLevel.Warning, string.Format("找不到對應檔案:fileId={0},filePath={1}", fileId, filePath));
                throw new Exception("夾帶寄信附件失敗");
            }

            var fileinfo = new FileInfo(filePath);
            var att = new System.Net.Mail.Attachment(fileinfo.FullName);
            att.Name = !string.IsNullOrEmpty(fileName) ? fileName : fileinfo.Name; // 使用提供的檔名
            result.Add(att);
        }

        return result;
    }

    //public List<System.Net.Mail.Attachment> FileIdToMailAttachments(List<string> fileIds)
    //{
    //    var result = new List<System.Net.Mail.Attachment>();

    //    foreach (var fileId in fileIds)
    //    {
    //        AttachmentInfo attachment;
    //        using (IYZDbProvider provider = YZDbProviderManager.DefaultProvider)
    //        using (IDbConnection cn = provider.OpenConnection())
    //        {
    //            attachment = AttachmentManager.GetAttachmentInfo(provider, cn, fileId);
    //        }

    //        var filePath = AttachmentInfo.FileIDToPath(fileId, AttachmentManager.AttachmentRootPath);

    //        if (!System.IO.File.Exists(filePath))
    //        {
    //            _logSrv.Log(LogLevel.Warning, string.Format("找不到對應檔案:fileId={0},filePath={1}", fileId, filePath));
    //            throw new Exception("夾帶寄信附件失敗");
    //        }

    //        var fileinfo = new FileInfo(filePath);
    //        var att = new System.Net.Mail.Attachment(fileinfo.FullName);
    //        att.Name = fileinfo.Name;
    //        result.Add(att);
    //    }

    //    return result;
    //}


}