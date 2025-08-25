<%@ WebHandler Language="C#" Class="sapPOG" %>

using System.Web;

public class sapPOG : YZServiceHandler
{
    private readonly SharedService _shareSrv;
    private readonly SAPPOGService _frmSrv;

    public sapPOG()
    {
        _shareSrv = new SharedService();
        _frmSrv = new SAPPOGService(_dbSrv, _logSrv);
    }

    /// <summary>
    /// 退件erp資料異動處置
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public object RecedeTXN(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var postData = yzReq.GetFromPostData<POGRecedeTXNModel>();
        var formData = yzReq.GetFromPostData<SAPPOG>();

        return new Result
        {
            success = _frmSrv.RecedeTransaction(formData,postData)
        };
    }

    /// <summary>
    /// 歸檔資料處理
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public object FinishHandle(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var postData = yzReq.GetFromPostData<SAPPOG>();

        _frmSrv.InsertSAPInbound(postData);

        return null;
    }

    /// <summary>
    /// 表單送件前資料取得
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<SAPPOGData>();
        var bpStation = context.Request.QueryString["bpStation"];
        var result = formData.SAPPOG;

        switch (bpStation)
        {
            case "S":
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                //result.DestinationUserB = "03052";
                break;
            case "B": //會簽人員
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                //result.DestinationUserB = "03052";
                break;
            case "D": //資產中心
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                break;
            case "A": //階層主管
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                break;
            default:
                //   result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                //   result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                break;
        }

        return result;
    }

    /// <summary>
    /// 回應SAP POG資訊預覽頁面
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public object View(HttpContext context)
    {
        var request = new YZRequest(context);
        var cocode = request.GetString("cocode", string.Empty);
        var forminstid = request.GetString("forminstid", string.Empty);
        var docType = request.GetString("docType", string.Empty);

        var html = _shareSrv.ConvertUserCtrlToHtml("/sapPOG/MasterView.ascx", new
        {
            CoCode = cocode,
            FormInstID = forminstid,
            DocType = docType
        });

        return html;
    }
}