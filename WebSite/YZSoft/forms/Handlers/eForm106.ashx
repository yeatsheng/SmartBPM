<%@ WebHandler Language="C#" Class="eForm106" %>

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

public class eForm106 : YZServiceHandler
{
    private readonly IMsgService _msgSrv;
    private readonly FRM106Service _frmSrv;
    private readonly ProcessService _processSrv;

    public eForm106()
    {
        _msgSrv = new MsgService();
        _frmSrv = new FRM106Service(_dbSrv);
        _processSrv = new ProcessService();
    }
    //054
    public object DoTransaction(HttpContext context)//控制流程，另一檔案FRM106DestinationUser裡控制
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form106Data>(); //Form106Data強行別的class去接，formData可以接到全部的資料，表、名稱、欄位
        var result = new FRM106DestinationUser(); //關卡相關
        var bpStation = GetBPstation(); //GetBPstation會告訴你當前再哪關卡
        result.BpStation = bpStation;
        switch (bpStation)
        {
            //case "A":
            //     result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
            //         break;
            // case "Finish":
            //     break;
            // default:             
            //     //result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
            //     result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);             
            //     break;
        }

        return result;
    }
}
