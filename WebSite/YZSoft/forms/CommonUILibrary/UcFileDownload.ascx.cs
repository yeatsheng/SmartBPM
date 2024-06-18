using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Topco.DAL.Services.DB;
using XFormDesigner.Framework;

public partial class YZSoft_forms_CommonUILibrary_UcFileDownload : BaseUserControl
{
    public string Fileid { get; set; }
    protected void Page_Load(object sender, EventArgs e)
    {
        System.Data.DataTable dt = new System.Data.DataTable();

        var sqlParams = new { fileid = Fileid };
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            string sql = string.Format(@"declare @FileIDs varchar(200)
                                        select @FileIDs = @fileid;
                                        select *
                                        from BPMDB.dbo.YZAppAttachment
                                        where CHARINDEX(FileID,@FileIDs) > 0");
            dt = ee.ExecuteDataTable(sql, sqlParams);
        }
        rptFile.DataSource = dt;
        rptFile.DataBind();
    }
}