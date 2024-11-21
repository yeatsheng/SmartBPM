using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Threading.Tasks;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Topco.DAL.Services.DB;
using Topco.Utility.Extends;
using Topco.Utility.Services.Common;

public partial class YZSoft_forms_CommonUILibrary_UceSignHistory : BaseUserControl
{
    /// <summary>
    /// 退件關卡
    /// </summary>
    public string RecedeStep { get; set; }
    protected void Page_Load(object sender, EventArgs e)
    {
        SetSigns();
    }

    private void SetSigns()
    {
        var sql = @"
            set transaction isolation level snapshot;
            with s as (
                select 
		            case when s.SelAction is null then '處理中' when CHARINDEX(s.SelAction,'sysRecedeBack;sysRecedeRestart') > 0 then '退件' 
			            when s.SelAction = 'sysDirectSend' then '直送' 
			            when s.SelAction ='sysDelete' then '刪除' 
			            when CHARINDEX('sys',s.SelAction) = 0 then s.SelAction 
			            else null end as 'SelAction',
                    CONVERT(char(19),s.FinishAt,120) as 'FinishAt',s.Comments,s.RisedConsignID,s.BelongConsignID,ROW_NUMBER() OVER(ORDER BY isnull(s.FinishAt,getdate())) as 'rid',s.TaskID,s.NodeName,
                    s.AgentAccount,s.ConsignOwnerAccount,s.HandlerAccount,s.StepID,s.OwnerAccount,
		            case when LEN(isnull(s.HandlerAccount,'')) > 0 then s.HandlerAccount
			            when ISNULL(s.AgentAccount,'') = ISNULL(s.ConsignOwnerAccount,'') then ISNULL(s.ConsignOwnerAccount,s.OwnerAccount) 			
			            else ISNULL(s.ConsignOwnerAccount,s.OwnerAccount) end as 'SignAccount',
                    case when CHARINDEX(s.SelAction,'sysRecedeBack;sysRecedeRestart') > 0 then 'Y' 
			            else 'N' end as 'IsReject',s.RecedeFromStep
                from BPMDB.dbo.BPMInstProcSteps s
                where taskid=@TaskID and HumanStep = 1 and ISNULL(s.HandlerAccount,'') <> 'sa' and (s.SelAction is null or CHARINDEX('sys',s.SelAction) = 0 or CHARINDEX(s.SelAction,'sysRecedeBack;sysRecedeRestart;sysDirectSend;sysDelete') > 0)
                    and (s.HandlerAccount is null or s.HandlerAccount in (s.ExtRecipient,s.OwnerAccount,null))
            ),
             t as (
                select s.*,ow.DisplayName as 'SignName',
		            case when ISNULL(s.AgentAccount,'') <> ISNULL(s.ConsignOwnerAccount,'') and ISNULL(s.HandlerAccount,'') = ISNULL(s.AgentAccount,'') then 'Y' 
			            else 'N' end as 'IsAgent',
		            case when s.BelongConsignID is null then 'N' 
			            else 'Y' end as 'IsConSign'
                from s
                left join BPMDB.dbo.BPMSysUsers ow on ow.Account = s.SignAccount
            ),
            p as (
                select t.*, 
		            CASE WHEN DATEDIFF(SECOND, LAG(FinishAt) OVER (PARTITION BY t.SignAccount ORDER BY isnull(t.FinishAt,getdate())), FinishAt) <= 5 THEN 'Y' 
			            ELSE 'N' end as 'IsPass'
                from t
            )
            select t.SignName, 
	            case when t.IsAgent = 'Y' then ISNULL('(&代理&:&'+ori.DisplayName+'&)','') else '' end +
	            case when LEN(ISNULL(t.BelongConsignID,'')) > 0 then ISNULL('|加簽& by &'+ ct.SignName,'') else '' end as 'ExtraSignName',
                case when t.SelAction='送件' and t.rid = (select count(*) as 'total' from t) then '歸檔' 
		            when t.SelAction = '送件' and p.IsPass = 'Y' then '跳關' 
		            when t.SelAction = '送件' and t.rid > 1 and t.NodeName <> '開始' then '同意' 
		            else t.SelAction end as 'SelAction',
	            case when t.RisedConsignID is null then null 
		            else '(&加簽&)' end as 'ExtraSelAction',
                t.FinishAt,t.Comments,t.IsReject,t.rid,t.NodeName,
	            t.IsAgent,t.IsConSign,t.RecedeFromStep,t.StepID
            from t
            inner join BPMDB.dbo.BPMInstTasks tk on tk.TaskID = t.TaskID
            left join (select distinct t.SignName,t.RisedConsignID,ROW_NUMBER() OVER(PARTITION BY RisedConsignID ORDER BY t.stepid) as 'rid' from t) as ct on t.BelongConsignID = ct.RisedConsignID and ct.rid = 1
            left join BPMDB.dbo.BPMSysUsers ori on ori.Account = ISNULL(t.ConsignOwnerAccount,t.OwnerAccount)
            left join p on t.StepID = p.StepID
            where LEN(ISNULL(t.SelAction,'')) > 0 and ((tk.State = 'Deleted' and t.FinishAt is not null) or tk.State <> 'Deleted')
		";
        var sqlParams = new { TaskID = tid };

        try
        {
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
            {
                var data = ee.Query<SignHistoryVM>(sql, sqlParams);

                SignHistoryVM runningStep = data.FirstOrDefault(x => !x.FinishAt.HasValue && !string.IsNullOrEmpty(x.RecedeFromStep));
                SignHistoryVM recedeStep = null;

                if (runningStep != null)
                {
                    recedeStep = data.FirstOrDefault(x => x.StepID == runningStep.RecedeFromStep);

                    if (recedeStep != null) RecedeStep = recedeStep.NodeName;//抓取退件的關卡(指定退件人)
                }

                //抓取退件的關卡(退回申請人)
                if (string.IsNullOrEmpty(RecedeStep))
                {
                    runningStep = data.FirstOrDefault(x => !x.FinishAt.HasValue && x.NodeName == "開始");
                    if (runningStep != null && data.Any(x => x.rid == runningStep.rid - 1 && x.IsReject == "Y"))
                    {
                        var matchStep = data.FirstOrDefault(x => x.rid == runningStep.rid - 1 && x.IsReject == "Y");
                        RecedeStep = matchStep == null ? string.Empty : matchStep.NodeName;
                    }
                }

                foreach (var item in data)
                {
                    item.SelAction = PageLangs.Get(item.SelActionTitleKey, item.SelAction);

                    if (!string.IsNullOrEmpty(item.ExtraSignName))
                    {
                        var extraSignName = string.Join("&", item.ExtraSignNameTitleKey.Split('&').Select(x => PageLangs.Get(x, x)));
                        if (item.ExtraSignNameTitleKey != extraSignName) item.ExtraSignName = extraSignName;
                        item.ExtraSignName = string.Join("", item.ExtraSignName.Split('&'));
                    }

                    if (!string.IsNullOrEmpty(item.ExtraSelAction))
                    {
                        var extraSelAction = string.Join("&", item.ExtraSelActionTitleKey.Split('&').Select(x => PageLangs.Get(x, x)));
                        if (item.ExtraSelActionTitleKey != extraSelAction) item.ExtraSelAction = extraSelAction;
                        item.ExtraSelAction = string.Join("", item.ExtraSelAction.Split('&'));
                    }
                }

                if (!data.Any())
                {
                    divSignHistory.Visible = false;
                    return;
                }

                rpSigns.DataSource = data;
                rpSigns.DataBind();
            }
        }
        catch (Exception ex)
        {
            _logSrv.Log(Topco.Utility.Services.LogLevel.Warning, ex, string.Format("表單歷程資料取得失敗,sql:{0},sqlParams:{1}", sql, JsonConvert.SerializeObject(sqlParams)));
        }
    }
}