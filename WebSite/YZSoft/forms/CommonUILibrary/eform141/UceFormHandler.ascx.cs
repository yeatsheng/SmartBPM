using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Topco.DAL.Services.DB;

public partial class YZSoft_forms_CommonUILibrary_eform141_UceFormHandler : BaseUserControl
{
    private const string BindDB = "TOPCO_BPM";
    private const string BindTable = "FRM141";
    private readonly List<UceFormHandlerModel> RptData;

    public string CoCode { get; set; }
    public bool ChkAccess { get; set; }

    public DynamicControlVisibleType VisibleType { get; set; }

    public YZSoft_forms_CommonUILibrary_eform141_UceFormHandler()
    {
        RptData = new List<UceFormHandlerModel>();
        RptData.Add(new UceFormHandlerModel { Unit = "Leaver", Text = "所屬單位" });
        RptData.Add(new UceFormHandlerModel { Unit = "MIS", Text = "資訊單位" });
        RptData.Add(new UceFormHandlerModel { Unit = "Admin", Text = "行政單位" });
        RptData.Add(new UceFormHandlerModel { Unit = "WF", Text = "福委會" });
        RptData.Add(new UceFormHandlerModel { Unit = "HR", Text = "人事單位" });
        RptData.Add(new UceFormHandlerModel { Unit = "Finance", Text = "財會單位", NoCheckBox = true });
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        var draftID = Context.Request.QueryString["did"];
        var sql = "select * from FRM141_R1 where cocode = @cocode order by Unit,ItemID,ItemType";
        var sqlParams = new
        {
            cocode = CoCode ?? LoginUser.CoCode
        };

        IEnumerable<UcDynamicControlModel> R1s;
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            R1s = ee.Query<UcDynamicControlModel>(sql, sqlParams);
        }

        foreach (var item in RptData)
        {
            item.XDataBind = rp.GetBPMBindingString(BindDB, BindTable, item.ColName);
            item.R1s = R1s.Where(x => x.Unit == item.Unit);
        }

        rp.DataSource = RptData;
        rp.DataBind();
    }

    protected void rp_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        var childRpt = (Repeater)e.Item.FindControl("rpChild");
        childRpt.DataSource = ((UceFormHandlerModel)e.Item.DataItem).R1s;
        childRpt.DataBind();
    }
}
