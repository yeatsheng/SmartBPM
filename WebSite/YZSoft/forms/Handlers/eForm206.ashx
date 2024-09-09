<%@ WebHandler Language="C#" Class="eForm206" %>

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

public class eForm206 : YZServiceHandler
{
    private readonly FRM206Service _frmSrv;
    private readonly IMsgService _msgSrv;

    public eForm206()
    {
        _frmSrv = new FRM206Service(_dbSrv);
        _msgSrv = new MsgService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form206Data>();
        var result = new FRM206DestinationUser();
        var bpStation = GetBPstation();
        result.BpStation = bpStation;

        switch (bpStation)
        {
            case "":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                if (formData.FRM206.NoticeImportant.Equals("1"))
                {
                    result.DestinationUserC = _frmSrv.GetAllUsersInStationC(formData);
                }
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
                break;
            case "B":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
                break;
            case "FINISH1":
                if (formData.FRM206.NoticeImportant.Equals("1"))
                {
                    result.DestinationUserC = _frmSrv.GetAllUsersInStationC(formData);
                }
                break;
            default:
                break;
        }

        return result;
    }
}