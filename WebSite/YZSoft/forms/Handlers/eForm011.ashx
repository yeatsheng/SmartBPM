<%@ WebHandler Language="C#" Class="eForm011" %>

using System;
using System.Web;
using System.Text;
using System.IO;
using System.Web.UI;
using System.Web.SessionState;
using System.Collections.Generic;
using System.Linq;
using Topco.DAL.Services.DB;
using Topco.Utility.Services;

public class eForm011 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly FRM011Service _frmSrv;
    private readonly IMsgService _msgSrv;
    private readonly ILogService _logSrv;

    public eForm011()
    {
        _dbSrv = new DbService();
        _frmSrv = new FRM011Service(_dbSrv);
        _msgSrv = new MsgService();
        _logSrv = new LogService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form011Data>();
        var result = new FRM011DestinationUser();

        switch (GetBPstation())
        {
            case "A":
            case "B":
            case "FINISH":
                break;
            default:
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                break;
        }

        return result;
    }

    public object GetPrintQty(HttpContext context)
    {
        var yz = new YZRequest(context);
        var CoCode = yz.GetString("CoCode");
        var data = _frmSrv.GetPrintQty(CoCode).FirstOrDefault();
        return new PrintQtyData
        {
            PrintQtyTip = PageLangs.Get(data.PrintQtyTipTitleKey, data.PrintQtyTip),
            PrintQtyTipTitleKey = data.PrintQtyTipTitleKey,
            GroupForm = data.GroupForm
        };
    }
}
class PrintQtyData
{
    public string PrintQtyTip { get; set; }
    public string PrintQtyTipTitleKey { get; set; }
    public string GroupForm { get; set; }
}