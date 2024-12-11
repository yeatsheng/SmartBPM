<%@ WebHandler Language="C#" Class="erpPFX032" %>

using System;
using System.Web;

public class erpPFX032 : YZServiceHandler
{
    private readonly SharedService _shareSrv;
    private readonly ERPPFX032Service _frmSrv;

    public erpPFX032()
    {
        _shareSrv = new SharedService();
        _frmSrv = new ERPPFX032Service(_dbSrv, _logSrv);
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

        var html = _shareSrv.ConvertUserCtrlToHtml("/erpPFX032/MasterView.ascx", new
        {
            CoCode = cocode,
            FormInstID = forminstid,
            DocType = docType
        });

        return html;
    }
    /// <summary>
    /// 取得所有關卡簽核人員
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public object DestinationUsers(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var postData = yzReq.GetFromPostData<ERPPFX032Model>();
        var result = new ERPPFX032
        {
            DestinationUserS = _frmSrv.GetAllUsersInStationS(postData.BPM_DFX031),
        };

        return result;
    }
}