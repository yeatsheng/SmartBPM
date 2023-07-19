<%@ WebHandler Language="C#" Class="eFormPRG" %>


using System.Web;


public class eFormPRG : YZServiceHandler
{
    private readonly SharedService _shareSrv;

    public eFormPRG()
    {
        _shareSrv = new SharedService();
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

        var html =  _shareSrv.ConvertUserCtrlToHtml("/eformPRG/MasterView.ascx", new
        {
            CoCode = cocode,
            FormInstID = forminstid,
            DocType = docType
        });

        return html;

    }
}