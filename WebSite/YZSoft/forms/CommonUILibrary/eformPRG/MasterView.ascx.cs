using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class YZSoft_forms_CommonUILibrary_eformPRG_MasterView : BaseUserControl
{
    public string PurchasingReason { get; set; }
    public string RequisitionInformation { get; set; }
    public string CoCode { get; set; }
    public string FormInstID { get; set; }
    public string DocType { get; set; }

    public YZSoft_forms_CommonUILibrary_eformPRG_MasterView(HttpContext context = null) : base(context)
    {

    }

    protected void Page_Load(object sender, EventArgs e)
    {

    }

    public override void DataBind()
    {
        setCtlTitle();
        BindMasterData();
    }

    private void setCtlTitle()
    {
        PurchasingReason = PageLangs.Get("PurchasingReason", "請購事由");
        RequisitionInformation = PageLangs.Get("RequisitionInfo", "請購單資訊");
    }

    private void BindMasterData()
    {
        var masterData = new DPU151();
        var sql = " select * from dpu151 where cocode=:cocode and req_serino =:forminstid and doc_type =:docType ";
        var sqlParams = new
        {
            cocode = CoCode,
            formInstID = FormInstID,
            docType = DocType,
        };

        using (var ee = _dbSrv.CreateExecutionEngine(Topco.DAL.Services.DB.ConnStringEnum.TPDBConnString, CoCode))
        {
            var result = ee.Query<DPU151>(sql, sqlParams);

            if (result.Any()) masterData = result.FirstOrDefault();
        }

        lbPaymt3.Text = !string.IsNullOrEmpty(masterData.PAYMT3) ? masterData.PAYMT3 : PageLangs.Get("None", "無"); ;
    }
}