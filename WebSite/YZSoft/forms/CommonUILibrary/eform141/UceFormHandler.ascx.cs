using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Topco.DAL.Services.DB;
using XFormDesigner.Framework.Web.UI;

public partial class YZSoft_forms_CommonUILibrary_eform141_UceFormHandler : System.Web.UI.UserControl
{
    private const string BindDB = "TOPCO_BPM";
    private const string BindTable = "FRM141";
    private readonly List<UceFormHandlerModel> RptData;
    public readonly IDbService _dbSrv;

    public Dictionary<string, string> PageLangs { get; set; }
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

        _dbSrv = new DbService();
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        
    }

    public void Bind(string cocode = "", string empno = "")
    {
        IEnumerable<UcDynamicControlModel> d1Source;
        //if (!string.IsNullOrEmpty(cocode) && !string.IsNullOrEmpty(empno))
        //{
            var sql = "select * from FRM141_R1 where cocode = @cocode order by Unit,ItemID,ItemType";
            var sqlParams = new
            {
                cocode = cocode
            };
            
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
            {
                d1Source = ee.Query<UcDynamicControlModel>(sql, sqlParams);
            }
        //}

        var draftID = Context.Request.QueryString["did"];


        foreach (var item in RptData)
        {
            item.XDataBind = rp.GetBPMBindingString(BindDB, BindTable, item.ColName);
            item.D1Source = d1Source.Where(x => x.Unit == item.Unit);
        }

        rp.DataSource = RptData;
        rp.DataBind();
    }

    protected void rp_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        var childRpt = e.Item.FindControl("rpChild") as Repeater;
        childRpt.DataSource = (e.Item.DataItem as UceFormHandlerModel).D1Source;
        childRpt.DataBind();
    }

    protected void rpChild_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        var dyCtl = e.Item.FindControl("dyCtl") as YZSoft_forms_CommonUILibrary_eform141_UcDynamicControls;
        dyCtl.Model = e.Item.DataItem as UcDynamicControlModel;
        dyCtl.Bind();
    }
}
