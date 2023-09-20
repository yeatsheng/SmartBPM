using BPM.Client;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Reflection;
using System.Text;
using System.Threading.Tasks;
using System.Web;
using System.Web.UI;
using Topco.DAL.Services.DB;
using Topco.Utility.Services;

/// <summary>
/// CommonService 的摘要描述
/// </summary>
public class SharedService
{
    private readonly IDbService _dbSrv;
    private readonly ILogService _logSrv;
    private readonly BPMService _bpmSrv;
    public SharedService()
    {
        _dbSrv = new DbService();
        _logSrv = new LogService();
        _bpmSrv = new BPMService(_dbSrv);
    }

    /// <summary>
    /// 將帶有?,#,!的員工編號處理為正常編號0 (ex. ?0004 --> 00004)
    /// </summary>
    /// <param name="userId">一個帶有?,#,!的員工編號</param>
    /// <returns>第一碼為0的員工編號</returns>
    public string ToCorrectUserId(string userId)
    {
        string returnValue = userId;
        // 特殊處理 遇到 user 員工編號有 ?0000 開頭就替換成 0
        if (returnValue.Contains("?")) returnValue = returnValue.Replace('?', '0');
        if (returnValue.Contains("#")) returnValue = returnValue.Replace('#', '0');
        if (returnValue.Contains("!")) returnValue = returnValue.Replace('!', '0');
        return returnValue;
    }
    /// <summary>
    /// 取得資料綁定組成字串
    /// </summary>
    /// <param name="sourceName">資料庫名稱</param>
    /// <param name="tableName">資料表</param>
    /// <param name="colName">資料表欄位</param>
    /// <returns></returns>
    public string GetBindString(string sourceName, string tableName, string colName)
    {
        return string.Format("{0}:{1}.{2}", sourceName, tableName, colName);
    }
    /// <summary>
    /// 取得轉換後EF ID
    /// </summary>
    /// <param name="userID"></param>
    /// <returns></returns>
    public string GetEasyFlowHashID(string userID)
    {
        var userid = string.Empty;
        var tOriData = Encoding.UTF8.GetBytes(userID);
        var sRet = Convert.ToBase64String(tOriData);
        var iLength = sRet.Length;
        var ran = new Random();

        if (iLength <= 0) return userid;

        for (int i = 0; i < iLength * 2; i++)
        {
            if (i % 2 == 0)
            {
                userid += sRet.Substring(i / 2, 1);
                continue;
            }

            userid += (char)(65 + (ran.Next() % 26));
        }

        return userid;
    }
    /// <summary>
    /// 取得轉換後的Super EF ID
    /// </summary>
    /// <param name="userID"></param>
    /// <returns></returns>
    public string GetEasyFlowSuperHashId(string userID)
    {
        var szPlainTextKey = string.Format("{0}@{1}#ZWlwLnRvcGNvLWdsb2JhbC5jb20=", userID, DateTime.Now.AddHours(1).ToString("yyyyMMdd"));

        using (var md5Hash = System.Security.Cryptography.MD5.Create())
        {

            var data = md5Hash.ComputeHash(Encoding.UTF8.GetBytes(szPlainTextKey));
            var sBuilder = new StringBuilder();
            for (int i = 0; i < data.Length; i++)
            {
                sBuilder.Append(data[i].ToString("x2"));
            }

            return sBuilder.ToString();
        }
    }
    /// <summary>
    /// 設定關卡補充資訊
    /// </summary>
    /// <param name="data"></param>
    /// <returns></returns>
    public bool SetExtraStepInfo(ExtraStepDataModel data)
    {
        try
        {
            var sql = @"
                INSERT INTO TOPCO_BPM.dbo.App_BPM_ExtraInstProcSteps([StepID],[TaskID],[HasReportTo])
                select @StepID as 'StepID',@TaskID as 'TaskID', @HasReportTo as 'HasReportTo'
            ";
            var sqlParams = new
            {
                TaskID = data.TaskID,
                StepID = data.StepID,
                HasReportTo = data.HasReportTo.Value
            };

            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
            {
                return ee.Execute(sql, sqlParams) > 0;
            }
        }
        catch (Exception ex)
        {
            _logSrv.Log(LogLevel.Information, ex);
        }
        return false;
    }
    /// <summary>
    /// 表單是否需要做功能檢核
    /// </summary>
    /// <param name="ee">BPM資料庫連線</param>
    /// <param name="queryModel"></param>
    /// <returns></returns>
    public bool HasCheckFormPermission(IExecutionEngine ee, PermissionQueryModel queryModel)
    {
        var result = false;
        var sql = @"
            WITH t AS (
	            SELECT CoCode,eFormID,CheckCopy,CheckPrint,CheckReadFiles,CheckReadForm
	            FROM TOPCO_EFORM.dbo.APP_EFORMSNID 
	            WHERE CoCode=@CoCode and eFormID=@FormID
            )
            SELECT 1 FROM t WHERE ISNULL(t.CheckCopy,'') = 'Y'
            UNION
            SELECT 1 FROM t WHERE ISNULL(t.CheckPrint,'') = 'Y'
            UNION
            SELECT 1 FROM t WHERE ISNULL(t.CheckReadFiles,'') = 'Y'
            UNION
            SELECT 1 FROM t WHERE ISNULL(t.CheckReadForm,'') = 'Y'
        ";
        var sqlParams = new
        {
            CoCode = queryModel.CoCode,
            FormID = queryModel.Formid
        };

        try
        {
            var data = Convert.ToString(ee.ExecuteScalar(sql, sqlParams));

            if (string.IsNullOrEmpty(data)) return false;

            return Convert.ToInt16(data) > 0;
        }
        catch (Exception ex)
        {
            _logSrv.Log(LogLevel.Information, ex, string.Format("CoCode:{0} FormID:{1}", queryModel.CoCode, queryModel.Formid));
        }
        return result;
    }
    /// <summary>
    /// 取得表單權限表
    /// </summary>
    /// <param name="ee"></param>
    /// <param name="queryModel"></param>
    /// <returns></returns>
    public PermissionModel GetFormPermission(IExecutionEngine ee, PermissionQueryModel queryModel)
    {
        var sql = @"
        with t as (
	        SELECT *
	        FROM TOPCO_EFORM.dbo.APP_EFORM_PERMS 
	        WHERE Cocode=@Cocode and eFormID=@eFormID AND GETDATE() BETWEEN StartDateTime AND StopDateTime
        ),
        d as (
	        SELECT * FROM t WHERE CoCode = @Cocode AND Deptno = @Deptno AND ISNULL(Empno, '') = ''  AND ISNULL(eFormCoCode, '') = '' AND  ISNULL(eFormInstID, '') = '' 
        ),
        e as (
	        SELECT * FROM t WHERE CoCode = @Cocode AND Empno = @Empno AND ISNULL(eFormCoCode, '') = '' AND  ISNULL(eFormInstID, '') = '' 
        ),
        f as (
	        SELECT * FROM t WHERE CoCode = @Cocode AND Empno = @Empno AND ISNULL(eFormCoCode, '') = @eFormCoCode AND  ISNULL(eFormInstID, '') = @eFormInstID 
        )
        SELECT AllowCopy,AllowPrint,AllowReadFiles,AllowReadForm FROM d
        UNION
        SELECT AllowCopy,AllowPrint,AllowReadFiles,AllowReadForm FROM e
        UNION
        SELECT AllowCopy,AllowPrint,AllowReadFiles,AllowReadForm FROM f
        ";
        var sqlParams = new
        {
            Cocode = queryModel.CoCode,
            eFormID = queryModel.Formid,
            Deptno = queryModel.Detpno,
            Empno = queryModel.Empno,
            eFormCoCode = queryModel.AssignFormCoCode,
            eFormInstID = queryModel.AssignFormInstID
        };

        try
        {
            var permissions = ee.Query<PermissionModel>(sql, sqlParams);

            if (!permissions.Any()) return new PermissionModel();

            return new PermissionModel
            {
                AllowPrint = permissions.Any(x => !string.IsNullOrEmpty(x.AllowPrint) && x.AllowPrint == "Y") ? "Y" : "N",
                AllowCopy = permissions.Any(x => !string.IsNullOrEmpty(x.AllowCopy) && x.AllowCopy == "Y") ? "Y" : "N",
                AllowReadFiles = permissions.Any(x => !string.IsNullOrEmpty(x.AllowReadFiles) && x.AllowReadFiles == "Y") ? "Y" : "N",
                AllowReadForm = permissions.Any(x => !string.IsNullOrEmpty(x.AllowReadForm) && x.AllowReadForm == "Y") ? "Y" : "N"
            };
        }
        catch (Exception ex)
        {
            _logSrv.Log(LogLevel.Information, ex, string.Format("CoCode:{0} FormID:{1} Detpno:{2} Empno:{3} eFormCoCode:{4} eFormInstID:{5}",
                queryModel.CoCode, queryModel.Formid, queryModel.Detpno, queryModel.Empno, queryModel.AssignFormCoCode, queryModel.AssignFormInstID));
        }
        return new PermissionModel();
    }
    /// <summary>
    /// 取得共用設定檔資料
    /// </summary>
    /// <param name="ee">K2 MSSQL資料庫連線</param>
    /// <param name="keyCode"></param>
    /// <param name="isFuzzy">是否模糊比對</param>
    /// <returns></returns>
    public IEnumerable<CommonSettingModel> GetCommonSettings(IExecutionEngine ee, string keyCode, bool isFuzzy = false)
    {
        var sql = "select * from TOPCO_SYS.dbo.APP_CommonSetting where 1=1 ";
        var qSql = "and KeyCode = @KeyCode ";
        var sqlParams = new
        {
            KeyCode = keyCode
        };

        if (isFuzzy) qSql = "and CHARINDEX(@KeyCode,KeyCode) > 0";

        sql += qSql;

        return ee.Query<CommonSettingModel>(sql, sqlParams);
    }
    /// <summary>
    /// 是否主要職務為稽核人員
    /// </summary>
    /// <param name="empno">工號</param>
    /// <returns></returns>
    public bool IsAudit(string empno)
    {
        var sql = @"
            with t1 as (
              select cocode,empno from groupmember where empno = :empno
              union all
              select N'A' as cocode, N''||:empno as empno from dual
            ),
            t2 as (
              select * from t1 where rownum  = 1
            )
            select count(*)
            from t2 m
            inner join dcd003$master m3 on m3.cocode = m.cocode and m3.empno = m.empno
            where m.empno = :empno and m3.deptno = '00020'
        ";
        var sqlParams = new
        {
            empno = empno
        };
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var result = Convert.ToString(ee.ExecuteScalar(sql, sqlParams));
            var count = -1;

            return int.TryParse(result, out count) && count > 0;
        }
    }
    /// <summary>
    /// 取得表單簽核歷程資訊
    /// </summary>
    /// <param name="taskid"></param>
    /// <returns></returns>
    public IEnumerable<SignHistoryModel> GetSignHistory(int taskid)
    {
        var sql = @"
            with a as (
	            select s.StepID,s.NodeName,s.RisedConsignID,s.BelongConsignID,u.DisplayName,s.FinishAt
	            ,ROW_NUMBER() OVER(PARTITION BY u.DisplayName,s.RisedConsignID,s.NodeName ORDER BY s.StepID) AS RowNumber
	            ,ISNULL(s.ConsignOwnerAccount,s.OwnerAccount) as 'OwnerAccount',case when s.ConsignOwnerAccount is null then s.AgentAccount else '' end as 'AgentAccount',HandlerAccount
	            from BPMDB.dbo.BPMInstProcSteps s
	            inner join BPMDB.dbo.BPMSysUsers u on u.Account = ISNULL(s.HandlerAccount,s.ExtRecipient)
	            where s.taskid = @taskid and HumanStep = 1
            ), t as (
	            select a.StepID,a.NodeName,a.DisplayName,a.FinishAt,case when RowNumber = 1 then a.RisedConsignID else null end as 'RisedConsignID',a.BelongConsignID,a.OwnerAccount,a.AgentAccount,a.HandlerAccount
	            from a
            )
            select t.NodeName,t.DisplayName,t1.DisplayName as 'ConSignBy',CONVERT(varchar(16),t.FinishAt,120) as 'FinishAt',case when t.RisedConsignID is null then 0 else 1 end as 'IsRisedConsign',t.StepID,t.OwnerAccount,t.AgentAccount,t.HandlerAccount
            from t
            left join t as t1 on t.BelongConsignID = t1.RisedConsignID
            order by t.StepID
        ";
        var sqlParams = new
        {
            taskid = taskid
        };

        try
        {
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
            {
                return ee.Query<SignHistoryModel>(sql, sqlParams);
            }
        }
        catch (Exception ex)
        {
            _logSrv.Log(LogLevel.Information, ex, string.Format("taskid:{0}", taskid));
        }

        return Enumerable.Empty<SignHistoryModel>();
    }
    /// <summary>
    /// 取得附加檔案相關資訊
    /// </summary>
    /// <param name="taskId"></param>
    /// <param name="對應資料表"></param>
    /// <param name="對應資料欄位"></param>
    /// <returns></returns>
    public IEnumerable<AttachFileModel> GetAttachFileInfo(int taskId, string bindTable, string bindCol)
    {
        var sql = string.Format(@"
            select a.FileID, u.DisplayName + '('+u.Account+')' as OwnerName,convert(varchar, a.LastUpdate, 111) + ' ' + convert(varchar(5), a.LastUpdate, 114) as LastUpdate
            from TOPCO_BPM.dbo.{0} c
            inner join BPMDB.dbo.YZAppAttachment a on CHARINDEX(a.FileID,c.{1}) > 0
            inner join BPMDB.dbo.BPMSysUsers u on u.Account = a.OwnerAccount
            where c. TaskID = @taskId
        ", bindTable, bindCol);
        var sqlParams = new
        {
            taskId = taskId
        };

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            return ee.Query<AttachFileModel>(sql, sqlParams);
        }
    }
    /// <summary>
    /// 將指定使用者控件轉換輸出成html格式
    /// </summary>
    /// <param name="ctrlPath"></param>
    /// <param name="ctrlProps"></param>
    /// <param name="ctrlPrefixPath"></param>
    /// <returns></returns>
    public string ConvertUserCtrlToHtml(string ctrlPath, object ctrlProps = null, string ctrlPrefixPath = "~/YZSoft/forms/CommonUILibrary")
    {
        var uc = new UserControl();
        var fullPath = ctrlPrefixPath + ctrlPath;
        var ctrl = uc.LoadControl(fullPath);//載入對應的控件
        var html = string.Empty;

        if (ctrlProps != null)
        {
            var ctrlType = ctrl.GetType();
            var props = ctrlProps.GetType().GetProperties();
            foreach (var prop in props)
            {
                var name = prop.Name;
                var value = prop.GetValue(ctrlProps, null);
                ctrlType.GetProperty(prop.Name).SetValue(ctrl, value, null);
            }
        }

        ctrl.DataBind();
        using (var myTextWriter = new StringWriter(new StringBuilder()))
        using (var myWriter = new HtmlTextWriter(myTextWriter))
        {
            ctrl.RenderControl(myWriter);//輸出控件html格式
            html = myTextWriter.ToString();
        }

        return html;
    }
    /// <summary>
    /// 針對特定表單刪除後資料同步處理
    /// </summary>
    /// <param name="taskId"></param>
    /// <exception cref="MissingMethodException"></exception>
    public void DoExtAfterFormDelete(int taskId)
    {
        var className = string.Empty;
        try
        {
            var procName = _bpmSrv.GetProcessNameByTaskId(taskId);
            className = string.Format("{0}Service", procName.Replace("eform", "FRM"));
            var type = Type.GetType(className);

            if (type == null) return;

            var methodInfo = type.GetMethod("AfterFormDelete");

            if (methodInfo == null) return;

            var methodParams = methodInfo.GetParameters();

            if (methodParams.Length == 0) throw new Exception("方法參數不符合規範");

            if (methodParams.FirstOrDefault().ParameterType != typeof(int)) throw new Exception("方法參數不符合規範");

            var instance = Activator.CreateInstance(type);
            var parameters = new List<object>();

            parameters.Add(taskId);

            methodInfo.Invoke(instance, parameters.ToArray());
        }
        catch (MissingMethodException mmex)
        {
            throw new MissingMethodException(string.Format("表單刪除後資料同步處理失敗({0})：{1}", className, mmex.Message));
        }
        catch (NotImplementedException)
        {

        }
    }
}