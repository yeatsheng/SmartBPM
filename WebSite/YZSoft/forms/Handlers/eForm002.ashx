<%@ WebHandler Language="C#" Class="eForm002" %>

using System;
using System.Web;
using Topco.DAL.Services.DB;
using System.Collections.Generic;
using Newtonsoft.Json;
using Topco.DAL.Services.Encrypt;
using System.Linq;
using System.Text;
using Topco.DAL;
using System.IO;
using System.Web.UI;
using System.Web.SessionState;
using Topco.Utility.Services;
using System.Data;


public class eForm002 : YZServiceHandler
{

    private readonly FRM002Service _frmSrv;

    public eForm002()
    {
        _frmSrv = new FRM002Service(_dbSrv);
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form002Data>();
        var result = new FRM002DestinationUser();
        var bpStation = GetBPstation();
        result.BpStation = bpStation;
        //result.SignerID = formData.FRM112.SignerID;
        //result.SignerName = formData.FRM112.SignerName;
        //result.SignDate = formData.FRM112.SignDate;


        //var StationD = !string.IsNullOrEmpty( _frmSrv.GetAllUsersInStationD(formData, LoginUser)) ?  _frmSrv.GetAllUsersInStationD(formData, LoginUser) : ""; //階層主管關卡簽核人
        //var UserD = StationD.Split(';').ToList();
        //var LastUserD = _frmSrv.GetIsReportTo(formData, LoginUser) == "1" ? UserD[UserD.Count - 1] : null; //取得階層主管關卡最後一位簽核人
        switch (bpStation)
        {

            case "":
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
                result.DestinationUserH = _frmSrv.GetAllUsersInStationH(formData);
                result.DestinationUserC = _frmSrv.GetAllUsersInStationC(formData);
                break;
            case "H":
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
                result.DestinationUserC = _frmSrv.GetAllUsersInStationC(formData);
                break;

            default:
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                result.DestinationUserG = _frmSrv.GetAllUsersInStationG(formData);
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
                result.DestinationUserH = _frmSrv.GetAllUsersInStationH(formData);
                result.DestinationUserC = _frmSrv.GetAllUsersInStationC(formData);
                break;
        }


        return result;
    }

    public object GetworkingAgeBeginDate(HttpContext context)
    {
        var yz = new YZRequest(context);
        var ApplyEmpNo = yz.GetString("ApplyEmpNo");
        var workingAgeBeginDate = _frmSrv.GetEmployType(ApplyEmpNo);
        //"2/9/2015 12:00:00 AM"

        return new
        {
            success = true,
            workDate = workingAgeBeginDate // 回傳取得的 workDate 值
        };
    }
    public object GetLeader(HttpContext context)
    {
        var yz = new YZRequest(context);
        var ApplyEmpNo = yz.GetString("ApplyEmpNo");
        var cocode = yz.GetString("cocode");
        var loginEmpNo = yz.GetString("loginEmpNo");

        bool isLeaderMatch = _frmSrv.IsLeaderMatch(ApplyEmpNo, cocode, loginEmpNo);

        return new
        {
            success = true,
            IsLeader = isLeaderMatch // 直接回傳 true 或 false
        };
    }
    public object FinishHandle(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form002Data>();
        var result = new FRM002DestinationUser();
        result.DestinationFinish=_frmSrv.SetDataStationFinish(formData);

        return result;
    }
    public string SetDataStationFinish(Form002Data formData)
    {
        string[] allUsers = null;
        string currentUser = YZAuthHelper.LoginUserAccount;

        if (formData != null)
        {
            // 從 service.cs 撈出 DestinationUserG 清單
            string userList = _frmSrv.GetAllUsersInStationG(formData);

            if (!string.IsNullOrEmpty(userList))
            {
                allUsers = userList.Split(new[] { ';' }, StringSplitOptions.RemoveEmptyEntries);
            }
        }

        if (allUsers != null && allUsers.Length > 0 && !string.IsNullOrEmpty(currentUser))
        {
            string lastUser = allUsers[allUsers.Length - 1];
            if (lastUser == currentUser)
            {
                return "Y"; // 是最後一位簽核人
            }
        }

        return ""; // 不是最後一位或資料不完整
    }



}
