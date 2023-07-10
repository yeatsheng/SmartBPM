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

public partial class YZSoft_forms_CommonUILibrary_ucUsereFormHistory028 : BaseUserControl
{
    private const string BindTable = "APP_EFORM_COMMON";

    public string EasyFlowURL
    {
        get
        {
            return _config.GetSetting("EasyFlowURL");
        }
    }

    public string EasyFlowId
    {
        get
        {
            return new SharedService().GetEasyFlowSuperHashId(LoginUser.UserID);
        }
    }

    public string OnClientSelectedValueChanged { get; set; }

    protected void Page_Load(object sender, EventArgs e)
    {
        InitControl();
    }

    private void InitControl()
    {
        hidAttachFormUrl.XDataBind = hidAttachFormUrl.GetBPMBindingString(BindTable);
        atcAttachForm028.XDataBindText = atcAttachForm028.GetBPMBindingString(BindTable, colName: "AttachFormName");
        atcAttachForm028.XDataBindValue = atcAttachForm028.GetBPMBindingString(BindTable, colName: "AttachForm");
        atcAttachForm028.Columns.Add(new AutoCompleteColumn { BaseFieldName = "FormInstID", Title = PageLangs.Get("DocNo", "單號"), Width = 150 });
        atcAttachForm028.Columns.Add(new AutoCompleteColumn { BaseFieldName = "Folio", Title = PageLangs.Get("EForm_FormHistory_eFormInfo", "表單資訊"), Width = 250 });
        atcAttachForm028.BackColor = Color.White;

        if (ReadOnly)
        {
            if (Colorable) atcAttachForm028.BackColor = Color.WhiteSmoke;
            atcAttachForm028.Visible = false;

            linkAttach.Visible = true;
            linkAttach.HiddenExpress = string.Format("javascript('setAttachLink',{0})", hidAttachFormUrl.XDataBind);
            return;
        }

        if (Colorable) atcAttachForm028.BackColor = Color.LightGoldenrodYellow;
        atcAttachForm028.Enabled = true;
        BindingData();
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
	            WHERE e.Cocode = @Cocode and e.SUser = @SUser and t.State=N'Approved' {0} AND FormInstID LIKE '%028%'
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
                SELECT CoCode, eFormInstID as 'FormInstID', CONVERT(varchar(20), SDateTime, 120) + ' ' + eFormInstFolio  AS 'Folio',SDateTime,ItemClient + '?FormStatus=FILED&FormInstSN=' + eFormInstID + '&cocode=' + CoCode as 'ItemClient'
                FROM TOPCO_EFORM.dbo.APP_EFORM_HISTORY
                WHERE eFormAction = 'START' AND eFormStatus = 'FILED' AND CoCode = @Cocode AND SUser = @SUser {1}
            AND eFormInstID LIKE '028%.%.%'
            ),
          FRM028 AS (
                SELECT FRM.*
                FROM [TOPCO_EFORM].[dbo].[FRM028] FRM
                INNER JOIN K2 ON K2.FormInstID = FRM.eFormInstID

    )

            select * from BPM
            union
            select * from K2
            union
            select * from FRM028
        ", extraBPMSQL, extraK2SQL);
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMDBConnString))
            {
                dt = ee.ExecuteDataTable(sql, new
                {
                    Cocode = LoginUser.CoCode,
                    SUser = LoginUser.UserID
                });

                if (!dt.Columns.Contains("SDateTime"))
                {
                    _logSrv.Log(Topco.Utility.Services.LogLevel.Information, string.Format("附加表單BPM & K2查無SDateTime紀錄 Cocode:{0} SUser:{1} {2}",
                        LoginUser.CoCode, LoginUser.UserID, sql));
                }
            }
            #endregion

            //K2 as (
            //    SELECT CoCode, eFormInstID as 'FormInstID', CONVERT(varchar(20), SDateTime, 120) + ' ' + eFormInstFolio  AS 'Folio',SDateTime,ItemClient + '?FormStatus=FILED&FormInstSN=' + eFormInstID + '&cocode=' + CoCode as 'ItemClient'

            //    FROM TOPCO_EFORM.dbo.APP_EFORM_HISTORY
            //    WHERE eFormAction = 'START' AND eFormStatus = 'FILED' AND CoCode = @Cocode AND SUser = @SUser { 1}
            //AND eFormInstID LIKE '028%.%.%'
            //)
            

            #region EF
            //不撈取EF出差申請
            //sql = string.Format(@"
            //    with A as (
            //     SELECT DISTINCT 
            //            replace(substring(case when resda.resda065 is null or resda.resda065 ='' then resak1.resak015 else resda.resda065 END,1,3),'XX','') as cocode,
            //      resdd001 DocID,
            //      CASE WHEN substring(resdd001, 1, 3) = 'TEI' THEN resda031 ELSE resda031 END eFormInstFolio,
            //      resdd002 eFormInstID,
            //      replace(replace(replace(replace(replace(replace(resdd001,'TEI',''),'_ODMHXX1','H'),'_ODMHXX','H'),'_ODM1','J'),'_ODM','J'),'ODM','')+'.'+SUBSTRING(resdd.CREATE_DATE,3,2)+'.'+SUBSTRING(resdd002,len(resdd002)-7,8) as formatEFormInstID,
            //      resdd003 flowNo,
            //      resdd004 branchNo,
            //      resdd005 serialNo,
            //      resdd006 ApproveNo,
            //            resak1.resak002 AS SUserName,
            //      Convert(DateTime, resda015) SDateTime
            //     FROM resdd AS resdd with(nolock)    
            //     INNER JOIN resda AS resda ON resdd001 = resda001 AND resdd002 = resda002
            //     LEFT JOIN resak AS resak1 ON resda016 = resak1.resak001
            //     WHERE (resak1.resak001 = @USERID) AND (resda021 IN ('2','3','4')) 
            //    )
            //    SELECT 
            //    cocode as CoCode,formatEFormInstID AS 'FormInstID' ,CONVERT(varchar(20), max(SDateTime), 120)+' '+max(SUserName)+'::'+max(A.eFormInstFolio) AS 'Folio' ,
            //    max(SDateTime) AS 'SDateTime','/EFNET/sso/sso_entry.aspx?Action=EIP&FormStatus=Display&ProgramId='+max(A.DocID)+'&SheetNo='+eFormInstID as 'ItemClient'
            //    FROM A
            //    where LEN(isnull(formatEFormInstID,'')) > 0 AND A.cocode = @Cocode
            //    GROUP BY A.DocID,A.eFormInstID,A.formatEFormInstID,cocode  
            //", extraEFSQL);
            //using (var ee = _dbSrv.CreateExecutionEngine("EasyFlowConnString"))
            //{
            //    var dtEF = ee.ExecuteDataTable(sql, new
            //    {
            //        Cocode = LoginUser.CoCode,
            //        USERID = LoginUser.UserID
            //    });

            //    dt.Columns["FormInstID"].MaxLength = 200;
            //    dt.Columns["ItemClient"].MaxLength = 500;
            //    dt.Merge(dtEF);

            //    if (!dt.Columns.Contains("SDateTime"))
            //    {
            //        _logSrv.Log(Topco.Utility.Services.LogLevel.Information, string.Format("附加表單EasyFlow查無SDateTime紀錄 Cocode:{0} SUser:{1} {2}",
            //            LoginUser.CoCode, LoginUser.UserID, sql));
            //    }
            //}
            #endregion
        }
        catch (Exception ex)
        {
            _logSrv.Log(Topco.Utility.Services.LogLevel.Information, ex);
        }


        var dv = dt.DefaultView;

        if (dt.Columns.Contains("SDateTime")) dv.Sort = "SDateTime DESC";

        atcAttachForm028.DataSource = dv.ToTable();

       

    }

    public bool Colorable { get; set; }

    public bool ReadOnly { get; set; }
    /// <summary>
    /// 指定單別
    /// </summary>
    public IEnumerable<string> AssignForms { get; set; }
}

class AttachInfo028
{
    public string AttachFormName { get; set; }
    public int TaskID { get; set; }
    public int StepID { get; set; }
    public string Cocode { get; set; }
    public string FormInstID { get; set; }
    public string ItemClient { get; set; }
}