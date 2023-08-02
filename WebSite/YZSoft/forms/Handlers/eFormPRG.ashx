<%@ WebHandler Language="C#" Class="eFormPRG" %>


using System.Web;


public class eFormPRG : YZServiceHandler
{
    private readonly SharedService _shareSrv;
    private readonly FRMPRGService _frmSrv;

    public eFormPRG()
    {
        _shareSrv = new SharedService();
        _frmSrv = new FRMPRGService(_dbSrv, _logSrv);
    }
    /// <summary>
    /// 回應ERP資訊預覽頁面
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public object View(HttpContext context)
    {
        var request = new YZRequest(context);
        var cocode = request.GetString("cocode", string.Empty);
        var forminstid = request.GetString("forminstid", string.Empty);
        var docType = request.GetString("docType", string.Empty);

        var html = _shareSrv.ConvertUserCtrlToHtml("/eformPRG/MasterView.ascx", new
        {
            CoCode = cocode,
            FormInstID = forminstid,
            DocType = docType
        });

        return html;
    }
    /// <summary>
    /// 退件erp資料異動處置
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public object RecedeTXN(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var postData = yzReq.GetFromPostData<PRGRecedeTXNModel>();

        return new Result
        {
            success = _frmSrv.RecedeTransaction(postData)
        };
    }
}