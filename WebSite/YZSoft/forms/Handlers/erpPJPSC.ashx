<%@ WebHandler Language="C#" Class="erpPJPSC" %>

using System;
using System.Web;

public class erpPJPSC : YZServiceHandler
{
    private readonly SharedService _shareSrv;
    private readonly ERPPJPSCService _frmSrv;

    public erpPJPSC()
    {
        _shareSrv = new SharedService();
        _frmSrv = new ERPPJPSCService(_dbSrv, _logSrv);
    }
    /// <summary>
    /// 回應WebGUI預覽頁
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public object View(HttpContext context)
    {
        var request = new YZRequest(context);
        var cocode = request.GetString("cocode", string.Empty);
        var forminstid = request.GetString("forminstid", string.Empty);
        var docType = request.GetString("docType", string.Empty);

        var html = _shareSrv.ConvertUserCtrlToHtml("/erpPJPSC/MasterView.ascx", new
        {
            CoCode = cocode,
            FormInstID = forminstid,
            DocType = docType
        });

        return html;
    }
    /// <summary>
    /// 表單送件前資料取得
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<ERPPJPSCData>();
        var bpStation = GetBPstation();
        var masterData = _frmSrv.GetMasterData(formData.ERPPJPSC.Cocode, formData.ERPPJPSC.DocType, formData.ERPPJPSC.FormInstID);
        var result = formData.ERPPJPSC;

        switch (bpStation)
        {
            case "S":
                result.DestinationUserP = _frmSrv.GetAllUsersInStationP(masterData);
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(masterData);
                break;
            default:
                break;
        }
        return result;
    }
    /// <summary>
    /// 退件erp資料異動處置
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public object RecedeHandle(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var postData = yzReq.GetFromPostData<ERPPJPSC>();

        _frmSrv.UpdateDPJCHKStatus(postData, ERPStatus.Reject);
        return null;
    }
    /// <summary>
    /// 歸檔資料處理
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public object FinishHandle(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var postData = yzReq.GetFromPostData<ERPPJPSC>();

        _frmSrv.UpdateDPJCHKStatus(postData, ERPStatus.Finish);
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
        var postData = yzReq.GetFromPostData<ERPPJPSCModel>();
        var result = new ERPPJPSC
        {
            DestinationUserA = _frmSrv.GetAllUsersInStationA(postData.DPJ021_CHK),
            DestinationUserP = _frmSrv.GetAllUsersInStationP(postData.DPJ021_CHK),
            DestinationUserS = _frmSrv.GetAllUsersInStationS(postData.DPJ021_CHK),
            DestinationUserB = _frmSrv.GetAllUsersInStationB(postData.DPJ021_CHK)
        };

        return result;
    }
}