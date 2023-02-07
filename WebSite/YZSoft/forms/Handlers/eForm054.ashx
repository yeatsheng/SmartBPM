<%@ WebHandler Language="C#" Class="eForm0054" %>

using System;
using System.Web;
using Topco.DAL.Services.DB;
using System.Collections.Generic;
using Newtonsoft.Json;
using Topco.DAL.Services.Encrypt;
using System.Linq;
using System.Text;
using Topco.DAL;
using Topco.Utility.Services;

public class eForm0054 : YZServiceHandler
{
    private readonly IMsgService _msgSrv;
    private readonly FRM054Service _frmSrv;
    private readonly ProcessService _processSrv;

    public eForm0054()
    {    
        _msgSrv = new MsgService();
        _frmSrv = new FRM054Service(_dbSrv);
        _processSrv = new ProcessService();
    }

    public object DoTransaction(HttpContext context)//控制流程，另一檔案FRM0054DestinationUser裡控制
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form054Data>(); //Form0054Data強行別的class去接，formData可以接到全部的資料，表、名稱、欄位
        var result = new FRM054DestinationUser(); //關卡相關
        var bpStation = GetBPstation(); //GetBPstation會告訴你當前再哪關卡
        result.BpStation = bpStation;
        switch (bpStation)
        {
            case "D":
                 result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
                break;
            case "A":                             
            case "E":
            case "C":
                break;
            case "B":             
            case "Finish":
                break;
            default:             
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);             
                break;
        }

        return result;
    }
}
