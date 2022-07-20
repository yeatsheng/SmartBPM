using System;
using System.Collections.Generic;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Topco.DAL.Services.DB;
using Topco.WebUserControls.AutoComplete;

public partial class YZSoft_forms_CommonUILibrary_ucUsereFormHistory : BaseUserControl
{
    private const string BindTable = "APP_EFORM_COMMON";

    protected void Page_Load(object sender, EventArgs e)
    {
        InitControl();
    }

    private void InitControl()
    {
        hidAttachFormUrl.XDataBind = hidAttachFormUrl.GetBPMBindingString(BindTable);
        atcAttachForm.XDataBindText = atcAttachForm.GetBPMBindingString(BindTable, colName: "AttachFormName");
        atcAttachForm.XDataBindValue = atcAttachForm.GetBPMBindingString(BindTable, colName: "AttachForm");
        atcAttachForm.Columns.Add(new AutoCompleteColumn { BaseFieldName = "FormInstID", Title = PageLangs.Get("DocNo", "單號"), Width = 150 });
        atcAttachForm.Columns.Add(new AutoCompleteColumn { BaseFieldName = "Folio", Title = PageLangs.Get("EForm_FormHistory_eFormInfo", "表單資訊"), Width = 250 });
        atcAttachForm.BackColor = Color.White;

        if (ReadOnly)
        {
            if (Colorable) atcAttachForm.BackColor = Color.WhiteSmoke;
            atcAttachForm.Visible = false;

            var attachInfo = GetAttachInfo().FirstOrDefault();
            if (attachInfo != null)
            {
                linkAttach.Visible = true;
                linkAttach.Text = attachInfo.AttachFormName;
                linkAttach.NavigateUrl = string.Format("../Read.aspx?pid={0}&tid={1}", attachInfo.StepID, attachInfo.TaskID);

                if (string.IsNullOrEmpty(attachInfo.ItemClient))
                {
                    linkAttach.NavigateUrl = string.Format("{0}?FormStatus=FILED&FormInstSN={1}&cocode={2}", attachInfo.ItemClient, attachInfo.FormInstID, attachInfo.Cocode);
                }

                if (attachInfo.ItemClient.Contains("/EFNET/"))
                {
                    var efUrl = _config.GetSetting("EasyFlowURL");

                }
            }

            return;
        }

        if (Colorable) atcAttachForm.BackColor = Color.LightGoldenrodYellow;
        atcAttachForm.Enabled = true;
        BindingData();
    }

    private IEnumerable<AttachInfo> GetAttachInfo()
    {
        var result = new List<AttachInfo>().AsEnumerable();
        var taskId = Request.Params.AllKeys.Contains("tid") ? Request.Params["tid"] : string.Empty;
        if (string.IsNullOrEmpty(taskId))
        {
            return result;
        }

        var sql = string.Empty;

        #region K2、BPM
        sql = @"
            with base as (
	            select * 
	            from APP_EFORM_COMMON 
	            where TaskID = @TaskID
            )
            select base.AttachFormName,att.TaskID,max(StepID) as 'StepID',att.Cocode,att.FormInstID, '' as 'ItemClient'
            from base
            inner join APP_EFORM_COMMON att on att.FormInstID = base.AttachForm
            inner join BPMDB.dbo.BPMInstProcSteps step on step.TaskID = att.TaskID
            group by base.AttachFormName,att.TaskID,att.Cocode,att.FormInstID
            union
            select base.AttachFormName,-1 as 'TaskID',-1 as 'StepID',att.CoCode,att.eFormInstID,att.ItemClient
            from base
            inner join TOPCO_EFORM.dbo.APP_EFORM_HISTORY att on att.CoCode = base.Cocode and att.eFormInstID = base.AttachForm
            group by base.AttachFormName,att.CoCode,att.eFormInstID,att.ItemClient 
        ";
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            result = ee.Query<AttachInfo>(sql, new
            {
                TaskID = taskId
            });
        }
        #endregion

        if (result.Any()) return result;



        return result;
    }

    private void BindingData()
    {
        var extraBPMSQL = string.Empty;
        var extraK2SQL = string.Empty;
        var extraEFSQL = string.Empty;
        var dt = new DataTable();

        if (AssignForms != null && AssignForms.Any())
        {
            var formatData = AssignForms.Select(x => string.Format("'{0}'", x));
            extraBPMSQL += string.Format(" and e.DocType in ({0})", string.Join(",", formatData));
            extraK2SQL += string.Format(" and DocID in ({0})", string.Join(",", formatData));
            extraEFSQL += string.Format(" and resdd001 in ({0})", string.Join(",", formatData));
        }

        var sql = string.Empty;

        try
        {
            #region BPM & K2
            sql = string.Format(@"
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
	            select BPM_BASE.Cocode,BPM_BASE.FormInstID,BPM_BASE.Folio,BPM_BASE.SDateTime,'../Read.aspx?pid=' + CONVERT(varchar,BPM_STEP.StepID) + '&tid=' + Convert(varchar,BPM_BASE.TaskID)  as ItemClient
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
                    Cocode = LoginUser.CoCode,
                    SUser = LoginUser.UserID
                });
            }
            #endregion

            #region EF
            sql = string.Format(@"
            with A as (
	            SELECT DISTINCT 
                    substring(case when resda.resda065 is null or resda.resda065 ='' then resak1.resak015 else resda.resda065 END,1,3) as cocode,
		            resdd001 DocID,
		            CASE WHEN substring(resdd001, 1, 3) = 'TEI' THEN resda031 ELSE resda031 END eFormInstFolio,
		            resdd002 eFormInstID,
		            replace(replace(replace(replace(replace(replace(resdd001,'TEI',''),'_ODMHXX1','H'),'_ODMHXX','H'),'_ODM1','J'),'_ODM','J'),'ODM','')+'.'+SUBSTRING(resdd.CREATE_DATE,3,2)+'.'+SUBSTRING(resdd002,len(resdd002)-7,8) as formatEFormInstID,
		            resdd003 flowNo,
		            resdd004 branchNo,
		            resdd005 serialNo,
		            resdd006 ApproveNo,
		            Convert(DateTime, resda015) SDateTime
	            FROM resdd AS resdd with(nolock)    
	            INNER JOIN resda AS resda ON resdd001 = resda001 AND resdd002 = resda002
	            LEFT JOIN resak AS resak1 ON resda016 = resak1.resak001
	            WHERE (resak1.resak001 = @USERID) AND (resda021 IN ('2','3','4')) {0}
            )
             SELECT 
                replace(cocode,'XX','') as CoCode,
                formatEFormInstID AS 'FormInstID' ,
                max(A.eFormInstFolio) AS 'Folio' ,
                max(SDateTime) AS 'SDateTime' ,
                '/EFNET/src/_Common/AppUtil/OEMLogin/OEMLogin.aspx?Action=EIP&FormType=Reply&formStatus=Display&Subject=&Lang=Lang01&FormId='+max(A.DocID)+'&sheetNo='+eFormInstID+'&flowNo='+max(flowNo)+'&branchNo='+max(branchNo)+'&serialNo='+max(serialNo)+'&ApproveNo='+max(ApproveNo) as ItemClient
            FROM A
            where LEN(isnull(formatEFormInstID,'')) > 0 AND A.cocode = @Cocode
            GROUP BY A.DocID,A.eFormInstID,A.formatEFormInstID,cocode
        ", extraEFSQL);
            using (var ee = _dbSrv.CreateExecutionEngine("EasyFlowConnString"))
            {
                var dtEF = ee.ExecuteDataTable(sql, new
                {
                    Cocode = LoginUser.CoCode,
                    USERID = LoginUser.UserID
                });
                dt.Merge(dtEF);
            }
            #endregion
        }
        catch (Exception ex)
        {
            _logSrv.Log(Topco.Utility.Services.LogLevel.Information, ex);
        }

        var dv = dt.DefaultView;
        dv.Sort = "SDateTime DESC";

        atcAttachForm.DataSource = dv.ToTable();
    }

    public bool Colorable { get; set; }

    public bool ReadOnly { get; set; }
    /// <summary>
    /// 指定單別
    /// </summary>
    public IEnumerable<string> AssignForms { get; set; }
}

class AttachInfo
{
    public string AttachFormName { get; set; }
    public int TaskID { get; set; }
    public int StepID { get; set; }
    public string Cocode { get; set; }
    public string FormInstID { get; set; }
    public string ItemClient { get; set; }
}