using BPM.Client;
using System;
using System.Collections.Generic;
using System.IO;
using System.Data;
using System.Linq;
using System.Reflection;
using System.Text;
using System.Threading.Tasks;
using System.Web;
using System.Web.UI;
using Topco.DAL.Services.DB;
using Topco.Utility.Services;
using BPM;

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
    /// 將特殊員工編號處理為正常編號0 (ex. ?0004 --> 00004)
    /// </summary>
    /// <param name="userId">員工編號</param>
    /// <returns>員工編號</returns>
    public string ToCorrectUserId(string userId)
    {
        if (string.IsNullOrEmpty(userId)) return string.Empty;

        var result = userId;
        if (result.Contains("_")) result = result.Replace('_', '0');
        if (result.Contains("^")) result = result.Replace('^', '0');
        if (result.Contains("$")) result = result.Replace('$', '0');
        if (result.Contains("?")) result = result.Replace('?', '0');
        if (result.Contains("#")) result = result.Replace('#', 'J');
        if (result.Contains("!")) result = result.Replace('!', '2');
        if (result.Contains("<")) result = result.Replace('<', '0');
        if (result.Contains(">")) result = result.Replace('>', '0');
        if (result.Contains("+")) result = result.Replace('+', '0');
        return result;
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
    /// 取得各表單附加檔案資訊
    /// </summary>
    /// <param name="query"></param>
    /// <returns></returns>
    public IEnumerable<FormFilesInfoModel> GetFormFilesInfo(FormFilesInfoQueryModel query)
    {
        var defResult = new List<FormFilesInfoModel>();
        query = query ?? new FormFilesInfoQueryModel();

        #region BPM表單抓取
        if (query.Url.StartsWith("/BPM/"))
        {
            var sql = string.Empty;
            var tid = string.Empty;
            try
            {
                var taskid = -1;
                var urlParams = query.Url.Split('?').LastOrDefault().Split('&');
                var useSQL = " select * from t ";
                tid = urlParams.FirstOrDefault(x => x.Contains("tid")).Split('=').LastOrDefault();

                if (query.FromFormId == "010")
                {
                    useSQL = @"
	                select * from t where t.rid = 1 and t.formid = '106'
                    union
                    select * from t where t.formid <> '106'
                    ";
                }

                sql = string.Format(@"
                set Transaction isolation level read uncommitted;
                with f as (
	                select c.TaskID,LEFT(REPLACE(c.FormInstID,c.Cocode+'.',''),3) as 'formid',at.*
	                from TOPCO_BPM.dbo.APP_EFORM_COMMON c
	                inner join BPMDB.dbo.YZAppAttachment at on CHARINDEX(at.FileID,c.AttachFiles) > 0
	                where c.TaskID = @taskid
                ),
                s as (
	                select s.StepID,s.NodeName,case when s.ReceiveAt = s.FinishAt then DATEADD(YEAR, -10, s.ReceiveAt) else s.ReceiveAt end as 'ReceiveAt',s.FinishAt,s.HandlerAccount
	                from BPMDB.dbo.BPMInstProcSteps s
	                where s.TaskID = @taskid and HumanStep = 1
                ), 
                t as (
	                select f.Name as 'FileName','/BPM/YZSoft.Services.REST/Attachment/Download.ashx?method=Download&fileid='+f.FileID as 'DownLoadUrl', u.DisplayName +'(' + u.Account + ')' as 'Uploader','BPM' as 'From',f.FileID as 'FileID',
		                DENSE_RANK () OVER(ORDER BY s.StepId desc) as 'rid',f.formid
	                from f
	                inner join s on f.OwnerAccount = s.HandlerAccount and f.LastUpdate >= s.ReceiveAt
	                inner join BPMDB.dbo.BPMSysUsers u on u.Account = f.OwnerAccount
	                where f.LastUpdate <= s.FinishAt or DATEDIFF(ss,s.FinishAt,f.LastUpdate) between 0 and 60
                )
                {0}
            ", useSQL);

                if (int.TryParse(tid, out taskid))
                {
                    var sqlParams = new
                    {
                        taskid = taskid
                    };
                    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
                    {
                        return ee.Query<FormFilesInfoModel>(sql, sqlParams);
                    }
                }
            }
            catch (Exception ex)
            {
                _logSrv.Log(LogLevel.Information, ex, string.Format("{0} tid={1}", sql, tid));
            }

            return defResult;
        }
        #endregion

        #region K2表單抓取
        if (query.Url.StartsWith("/eForm/"))
        {
            var sql = string.Empty;
            var cocode = string.Empty;
            var forminstid = string.Empty;

            try
            {
                var urlParams = query.Url.Split('?').LastOrDefault().Split('&');
                var useSQL = " select * from t1 ";
                cocode = urlParams.FirstOrDefault(x => x.Contains("cocode")).Split('=').LastOrDefault();
                forminstid = urlParams.FirstOrDefault(x => x.Contains("FormInstSN")).Split('=').LastOrDefault();

                if (query.FromFormId == "010")
                {
                    useSQL = @"
	                select * from t1 where LEFT(t1.eForminstid,3) = '106' and t1.rid = 1
	                union
	                select * from t1 where CHARINDEX('106',LEFT(t1.eForminstid,3)) = 0
                    ";
                }

                var sqlParams = new
                {
                    CoCode = cocode,
                    Forminstid = forminstid,
                };
                sql = string.Format(@"
                    with t1 as (
	                    select u.CoCode,u.eFormInstID,u.UploadID,u.XUser,u.XUserName,u.FileName,DENSE_RANK () OVER(ORDER BY h.XDateTime desc) as 'rid'
                        from TOPCO_EFORM.dbo.APP_EFORM_UPLOAD u
                        inner join TOPCO_EFORM.dbo.APP_EFORM_HISTORY h on u.CoCode =h.CoCode and u.eFormInstID=h.eFormInstID
                        where u.CoCode =@CoCode and u.eFormInstID=@Forminstid and u.XUser = h.XUser and ABS(DATEDIFF(ss,u.XDateTime,h.XDateTime)) between 0 and 30
                    ),
                    t2 as ({0})
                    select t2.FileName as 'FileName','/eForm/getUpload.aspx?cocode='+ t2.CoCode +'&eformInstId='+ t2.eFormInstID +'&uploadId='+ CONVERT(varchar,t2.UploadID) as 'DownLoadUrl',t2.XUserName+'('+t2.XUser+')' as 'Uploader',
                        'K2' as 'From',t2.CoCode+'^'+ t2.eFormInstID +'^'+ CONVERT(varchar,t2.UploadID) as 'FileID'
                    from t2
                ", useSQL);
                using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
                {
                    return ee.Query<FormFilesInfoModel>(sql, sqlParams);
                }
            }
            catch (Exception ex)
            {
                _logSrv.Log(LogLevel.Information, ex, string.Format("{0} CoCode={1},Forminstid={2}", sql, cocode, forminstid));
            }
            return defResult;
        }
        #endregion

        #region EF表單抓取
        if (query.Url.StartsWith("/EFNET/"))
        {
            var sql = string.Empty;
            var resde001 = string.Empty;
            var resde002 = string.Empty;

            try
            {
                var urlParams = query.Url.Split('?').LastOrDefault().Split('&');
                var useSQL = @"
                    select t1.resde001,t1.resde002,t1.resde003,t1.resde004,t1.resde006,resak.resak001,resak.resak002 ,'/EFNET/src/FRM/CommonUILibrary/ucDLFile.aspx?form='+t1.resde001+'&sheetNo='+t1.resde002+'&fileCode='+t1.resde006+'' as URL
	                from t1,resda,resak
	                where t1.resde001 = resda.resda001 and t1.resde002 = resda.resda002 and t1.CREATOR = resak.resak001 and resda.resda021 ='2' 
                ";
                resde001 = urlParams.FirstOrDefault(x => x.Contains("ProgramId")).Split('=').LastOrDefault();
                resde002 = urlParams.FirstOrDefault(x => x.Contains("SheetNo")).Split('=').LastOrDefault();

                if (query.FromFormId == "010")
                {
                    useSQL = @"
                    select t1.resde001,t1.resde002,t1.resde003,t1.resde004,t1.resde006,resak.resak001,resak.resak002
	                ,'/EFNET/src/FRM/CommonUILibrary/ucDLFile.aspx?form='+t1.resde001+'&sheetNo='+t1.resde002+'&fileCode='+t1.resde006+'' as URL
	                from t1,(select a.resde001,a.resde002,a.resde008 from (select * from t1)a,(select resde001,resde002,max(resde003)as resde003 from t1 where 1=1 group by resde001,resde002)b　where 1=1　and a.resde001 =b.resde001　and a.resde002 =b.resde002　and a.resde003 =b.resde003) T2,resda,resak
	                where t1.resde001 = T2.resde001 and t1.resde002 = T2.resde002 and t1.resde008 = T2.resde008 and t1.resde001 = resda.resda001 and t1.resde002 = resda.resda002 and t1.CREATOR = resak.resak001 and t1.resde001='ODMGA106' and resda.resda021 ='2'
	                union 
	                select t1.resde001,t1.resde002,t1.resde003,t1.resde004,t1.resde006,resak.resak001,resak.resak002 ,'/EFNET/src/FRM/CommonUILibrary/ucDLFile.aspx?form='+t1.resde001+'&sheetNo='+t1.resde002+'&fileCode='+t1.resde006+'' as URL
	                from t1,resda,resak
	                where t1.resde001 = resda.resda001 and t1.resde002 = resda.resda002 and t1.CREATOR = resak.resak001 and resda.resda021 ='2' and CHARINDEX('ODMGA106',t1.resde001) = 0
                    ";
                }

                var sqlParams = new
                {
                    resde001 = resde001,
                    resde002 = resde002
                };
                sql = string.Format(@"
                with t1 as (
	                select *
	                from [EFNETDB].[dbo].[resde]
	                where resde001 = @resde001 and resde002 = @resde002
                ),
                t2 as ({0})
                select t2.resde004 as 'FileName', t2.URL as 'DownLoadUrl',t2.resak002 + '(' + t2.resak001 + ')' as 'Uploader','EF' as 'From',t2.resde001+'^'+t2.resde002+'^'+t2.resde006 as 'FileID'
                from t2
                ", useSQL);
                using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EasyFlowConnString))
                {
                    return ee.Query<FormFilesInfoModel>(sql, sqlParams);
                }
            }
            catch (Exception ex)
            {
                _logSrv.Log(LogLevel.Information, ex, string.Format("{0} resde001={1},resde002={2}", sql, resde001, resde002));
            }
            return defResult;
        }
        #endregion

        return defResult;
    }
    public IEnumerable<AttachmentInfo> GetFormFilesInfoByFileID(string[] fileIDs)
    {
        var result = new List<AttachmentInfo>();
        if (fileIDs == null || fileIDs.Length == 0 || !fileIDs.Any(x => x.Contains("^"))) return result;

        var K2Files = GetAttachmentInfoFromK2(fileIDs.Where(x => x.StartsWith("K2")).ToArray());

        //TODO 後續要再補上EF的

        result.AddRange(K2Files);

        return result;
    }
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
    public DataTable GetFormHistoryList(string cocode, string empno, IEnumerable<string> assignForms = null)
    {
        var extraBPMSQL = string.Empty;
        var extraK2SQL = string.Empty;
        var extraEFSQL = string.Empty;
        var dt = new DataTable();

        if (assignForms != null && assignForms.Any())
        {
            var formatData = assignForms.Select(x => string.Format("'{0}'", x));
            extraBPMSQL += string.Format(" and ISNULL(e.docType,SUBSTRING(REPLACE(e.FormInstID,e.cocode+'.',''),1,3)) in ({0})", string.Join(",", formatData));
            extraK2SQL += string.Format(" and DocID in ({0})", string.Join(",", formatData));
            //extraEFSQL += string.Format(" and resdd001 in ({0})", string.Join(",", formatData));
            extraEFSQL += " and 1 <> 1 ";
        }

        var sql = string.Empty;

        try
        {
            #region BPM & K2
            sql = string.Format(@"
            set transaction isolation level snapshot;
            with BPM_BASE as (
	            SELECT e.TaskID,e.Cocode, e.FormInstID,CONVERT(varchar(20), SDateTime, 120) + ' ' + e.ApplyEmpName+':: '+ + e.Folio as Folio,SDateTime
	            FROM [TOPCO_BPM].[dbo].[APP_EFORM_COMMON] e
	            inner join BPMInstTasks t on t.TaskID = e.TaskID
	            WHERE e.Cocode = @Cocode and e.SUser = @SUser and t.State=N'Approved' {0}
            ),
            BPM_STEP as (
	            select s.TaskID,max(s.StepID) as StepID
	            from BPM_BASE
	            inner join BPMInstProcSteps s on BPM_BASE.TaskID = s.TaskID
	            group by s.TaskID
            ),
            BPM as (
	            select BPM_BASE.Cocode as 'CoCode',BPM_BASE.FormInstID,BPM_BASE.Folio,BPM_BASE.SDateTime,'/BPM/yzsoft/forms/Read.aspx?tid=' + Convert(varchar,BPM_BASE.TaskID)  as 'ItemClient'
	            from BPM_BASE
	            inner join BPM_STEP on BPM_BASE.TaskID = BPM_STEP.TaskID
            ),
            K2 as (
	            SELECT CoCode,eFormInstID as 'FormInstID', CONVERT(varchar(20), SDateTime, 120) + ' ' + eFormInstFolio  AS 'Folio',SDateTime,ItemClient + '?FormStatus=FILED&FormInstSN='+eFormInstID+'&cocode='+CoCode as 'ItemClient'
	            FROM TOPCO_EFORM.dbo.APP_EFORM_HISTORY
	            WHERE eFormAction = 'START' AND eFormStatus = 'FILED' AND CoCode = @Cocode AND SUser = @SUser {1}
            )
            select * from BPM
            union
            select * from K2
        ", extraBPMSQL, extraK2SQL);
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMDBConnString))
            {
                dt = ee.ExecuteDataTable(sql, new
                {
                    Cocode = cocode,
                    SUser = empno
                });

                if (!dt.Columns.Contains("SDateTime"))
                {
                    _logSrv.Log(LogLevel.Information, string.Format("附加表單BPM & K2查無SDateTime紀錄 Cocode:{0} SUser:{1} {2}", cocode, empno, sql));
                }
            }
            #endregion

            #region EF
            sql = string.Format(@"
                with A as (
	                SELECT DISTINCT 
                        replace(substring(case when resda.resda065 is null or resda.resda065 ='' then resak1.resak015 else resda.resda065 END,1,3),'XX','') as cocode,
		                resdd001 DocID,
		                CASE WHEN substring(resdd001, 1, 3) = 'TEI' THEN resda031 ELSE resda031 END eFormInstFolio,
		                resdd002 eFormInstID,
		                replace(replace(replace(replace(replace(replace(resdd001,'TEI',''),'_ODMHXX1','H'),'_ODMHXX','H'),'_ODM1','J'),'_ODM','J'),'ODM','')+'.'+SUBSTRING(resdd.CREATE_DATE,3,2)+'.'+SUBSTRING(resdd002,len(resdd002)-7,8) as formatEFormInstID,
		                resdd003 flowNo,
		                resdd004 branchNo,
		                resdd005 serialNo,
		                resdd006 ApproveNo,
                        resak1.resak002 AS SUserName,
		                Convert(DateTime, resda015) SDateTime
	                FROM resdd AS resdd with(nolock)    
	                INNER JOIN resda AS resda ON resdd001 = resda001 AND resdd002 = resda002
	                LEFT JOIN resak AS resak1 ON resda016 = resak1.resak001
	                WHERE (resak1.resak001 = @USERID) AND (resda021 IN ('2','3','4')) {0}
                )
                SELECT 
                cocode as CoCode,formatEFormInstID AS 'FormInstID' ,CONVERT(varchar(20), max(SDateTime), 120)+' '+max(SUserName)+'::'+max(A.eFormInstFolio) AS 'Folio' ,
                max(SDateTime) AS 'SDateTime','/EFNET/sso/sso_entry.aspx?Action=EIP&FormStatus=Display&ProgramId='+max(A.DocID)+'&SheetNo='+eFormInstID as 'ItemClient'
                FROM A
                where LEN(isnull(formatEFormInstID,'')) > 0 AND A.cocode = @Cocode
                GROUP BY A.DocID,A.eFormInstID,A.formatEFormInstID,cocode  
            ", extraEFSQL);
            using (var ee = _dbSrv.CreateExecutionEngine("EasyFlowConnString"))
            {
                var dtEF = ee.ExecuteDataTable(sql, new
                {
                    Cocode = cocode,
                    USERID = empno
                });

                dt.Columns["FormInstID"].MaxLength = 200;
                dt.Columns["ItemClient"].MaxLength = 500;
                dt.Merge(dtEF);

                if (!dt.Columns.Contains("SDateTime"))
                {
                    _logSrv.Log(LogLevel.Information, string.Format("附加表單EasyFlow查無SDateTime紀錄 Cocode:{0} SUser:{1} {2}",
                        cocode, empno, sql));
                }
            }
            #endregion

            var dv = dt.DefaultView;

            if (dt.Columns.Contains("SDateTime")) dv.Sort = "SDateTime DESC";

            return dv.ToTable();
        }
        catch (Exception ex)
        {
            _logSrv.Log(LogLevel.Information, ex);
        }

        return dt;
    }
    /// <summary>
    /// 取得K2附加檔案資料
    /// </summary>
    /// <param name="fileIDs"></param>
    /// <returns></returns>
    private IEnumerable<AttachmentInfo> GetAttachmentInfoFromK2(string[] fileIDs)
    {
        if(fileIDs == null || fileIDs.Length == 0) return Enumerable.Empty<AttachmentInfo>();

        var sqls = new List<string>();

        foreach (var fileID in fileIDs)
        {
            var items = fileID.Split('^');
            sqls.Add(string.Format("select '{0}' as 'FileID',FileName as 'Name',XUser as 'OwnerAccount',XDateTime as 'LastUpdate',RIGHT(FileName, CHARINDEX('.', REVERSE(FileName))) as 'Ext',(DATALENGTH(UploadFile) / 1024.0) as 'Size' from TOPCO_EFORM.dbo.APP_EFORM_UPLOAD where CoCode = '{1}' and eFormInstID = '{2}' and UploadID = '{3}'", 
                fileID, items[1], items[2], items[3]));
        }

        var sql = string.Join(" union ", sqls);
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
        {
            return ee.Query<AttachmentInfo>(sql);
        }
    }
}