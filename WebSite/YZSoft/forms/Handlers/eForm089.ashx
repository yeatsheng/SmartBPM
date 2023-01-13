<%@ WebHandler Language="C#" Class="eForm089" %>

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

public class eForm089 : YZServiceHandler
{
    private readonly IMsgService _msgSrv;
    private readonly FRM089Service _frmSrv;
    private readonly ProcessService _processSrv;

    public eForm089()
    {    
        _msgSrv = new MsgService();
        _frmSrv = new FRM089Service(_dbSrv);
        _processSrv = new ProcessService();
    }

    public object DoTransaction(HttpContext context)//控制流程，另一檔案FRM089DestinationUser裡控制
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form089Data>(); //Form089Data強行別的class去接，formData可以接到全部的資料，表、名稱、欄位
        var result = new FRM089DestinationUser(); //關卡相關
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
