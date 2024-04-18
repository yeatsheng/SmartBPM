<%@ WebHandler Language="C#" Class="eForm163" %>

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

public class eForm163 : YZServiceHandler
{
    private readonly FRM163Service _frmSrv;
    private readonly IMsgService _msgSrv;

    public eForm163()
    {
        _frmSrv = new FRM163Service(_dbSrv);
        _msgSrv = new MsgService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form163Data>();
        var result = new FRM163DestinationUser();
        var bpStation = GetBPstation();
        result.BpStation = bpStation;
        switch (bpStation)
        {
            case "":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.DestinationUserH = _frmSrv.GetAllUsersInStationH(formData);
                if (formData.APP_EFORM_COMMON.FormInstID.Equals(string.Empty))//退件重送不再寫入
                {
                    //智財編號 select
                    result.IPR_ID=formData.FRM163.IPR_ID= DateTime.Now.ToString("yyyy") + _frmSrv.GetPatentNumber(formData.APP_EFORM_COMMON.Cocode).ToString().PadLeft(4, '0');
                    //智財編號 update +新增智財權平台資料
                    if (_frmSrv.UpdatePatentNumber(formData).Equals(string.Empty)){
    
                            result = null;
                    }  
                }
                break;
            case "C":
                result.DestinationUserH = _frmSrv.GetAllUsersInStationH(formData);
                break;
            case "FINISH":
                result.DestinationFinish = _frmSrv.SetDataStationFinish(formData);
                break;
            default:
                break;
        }
        return result;
    }
     public object DoTransactionTemp(HttpContext context)
     {
     var yzReq = new YZRequest(context);
     var formData = yzReq.GetFromPostData<Form163Data>();
     var result = new FRM163DestinationUser();
    result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
    result.DestinationUserH = _frmSrv.GetAllUsersInStationH(formData);
     return result;
 }
}

