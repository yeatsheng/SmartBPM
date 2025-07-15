<%@ WebHandler Language="C#" Class="erpPRG" %>


using System.Web;


public class erpPRG : YZServiceHandler
{
    private readonly SharedService _shareSrv;
    private readonly ERPPRGService _frmSrv;

    public erpPRG()
    {
        _shareSrv = new SharedService();
        _frmSrv = new ERPPRGService(_dbSrv, _logSrv);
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
    /// <summary>
    /// 歸檔資料處理
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public object FinishHandle(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var postData = yzReq.GetFromPostData<ERPPRG>();
        _frmSrv.UpdateDPUStatus(postData, ERPStatus.Finish);
        _frmSrv.InsertSAPInbound(yzReq.GetString("tid"), postData);
        return null;
    }
    /// <summary>
    /// 取得所有關卡簽核人員
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public object DestinationUsers(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var postData = yzReq.GetFromPostData<PRGPostModel>();
        var result = new ERPPRG
        {
            DestinationUserA = _frmSrv.GetAllUsersInStationA(postData.DPU151),
            DestinationUserC = _frmSrv.GetAllUsersInStationC(postData.DPU151),
            DestinationUserM = _frmSrv.GetAllUsersInStationM(postData.DPU151),
            DestinationUserP = _frmSrv.GetAllUsersInStationP(postData.DPU151),
            DestinationUserR = _frmSrv.GetAllUsersInStationR(postData.DPU151),
            DestinationUserS = _frmSrv.GetAllUsersInStationS(postData.DPU151),
        };

        return result;
    }
    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<ERPPRGData>();
        var bpStation = GetBPstation();
        var masterData = _frmSrv.GetMasterData(formData.ERPPRG.Cocode, formData.ERPPRG.DocType, formData.ERPPRG.FormInstID);
        var result = formData.ERPPRG;

        switch (bpStation)
        {
            case "R":
            case "B":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(masterData);
                break;
            case "A":
                result.DestinationUserS = _frmSrv.GetAllUsersInStationS(masterData);
                result.DestinationUserM = _frmSrv.GetAllUsersInStationM(masterData);
                break;
            case "M":
                result.DestinationUserS = _frmSrv.GetAllUsersInStationS(masterData);
                break;
            case "S":
                result.DestinationUserC = _frmSrv.GetAllUsersInStationC(masterData);
                result.DestinationUserP = _frmSrv.GetAllUsersInStationP(masterData);
                break;
            case "C":
                result.DestinationUserP = _frmSrv.GetAllUsersInStationP(masterData);
                break;
            case "P": //採購主管
            case "E": //採購人員
                    if (bpStation == "E") formData.ERPPRG.DestinationUserE = LoginUser.UserID;
                _frmSrv.UpdateDPUSignEmpno(formData.ERPPRG);
                break;
            default:
                break;
        }

        return result;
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

        var html = _shareSrv.ConvertUserCtrlToHtml("/erpPRG/MasterView.ascx", new
        {
            CoCode = cocode,
            FormInstID = forminstid,
            DocType = docType
        });

        return html;
    }
}