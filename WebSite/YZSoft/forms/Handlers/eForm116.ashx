<%@ WebHandler Language="C#" Class="eForm116" %>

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
using System.Data;

public class eForm116 : YZServiceHandler
{
    private readonly FRM116Service _frmSrv;
    private readonly IMsgService _msgSrv;

    public eForm116()
    {
        _frmSrv = new FRM116Service(_dbSrv);
        _msgSrv = new MsgService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form116Data>();
        var result = new FRM116DestinationUser();
        var bpStation = GetBPstation();
        result.BpStation = bpStation;

        switch (bpStation)
        {
            case "":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.DestinationUserC = _frmSrv.GetAllUsersInStationC(formData);
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
                //result.DestinationUserFINISH= result.DestinationUserA;
                result.DestinationUserFINISH= _frmSrv.GetAllUsersInStationFinish(formData);
                break;
            case "B":
                result.DestinationUserC = _frmSrv.GetAllUsersInStationC(formData);
                break;
            case "C":
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
                break;
            case "D":
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD_Plus(formData);
                //result.DestinationUserFINISH= _frmSrv.GetAllUsersInStationA(formData);
                result.DestinationUserFINISH= _frmSrv.GetAllUsersInStationFinish(formData);
                break;
            case "E":
                //result.DestinationUserFINISH= _frmSrv.GetAllUsersInStationA(formData);
                result.DestinationUserFINISH= _frmSrv.GetAllUsersInStationFinish(formData);
                break;
            default:
                break;

        }

        return result;
    }

    public object Assets(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        System.Data.DataTable dt1 = new System.Data.DataTable();
        System.Data.DataTable dt2 = new System.Data.DataTable();
        System.Data.DataTable dt3 = new System.Data.DataTable();

        dt1 = _frmSrv.GetAssets(yzReq.GetString("EMPNAMEC").ToString(),yzReq.GetString("EMPNO").ToString());
        dt2 = _frmSrv.GetLeader(yzReq.GetString("COCODE").ToString(),yzReq.GetString("EMPNO").ToString());
        dt3.Columns.Add("LeaveDate", typeof(string));
        dt3.Rows.Add(_frmSrv.GetLeaveDate(yzReq.GetString("COCODE").ToString(),yzReq.GetString("EMPNO").ToString()));

        dt1.TableName = "Assets";
        dt2.TableName = "Leader";
        dt3.TableName = "LeaveDate";
        System.Data.DataSet dataSet = new System.Data.DataSet();
        dataSet.Tables.Add(dt1);
        dataSet.Tables.Add(dt2);
        dataSet.Tables.Add(dt3);
        return dataSet;
    }


    public object GetQuitUserLeaderValue(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cocode = yz.GetString("cocode");
        var QuitUser = yz.GetString("QuitUser");


        // 呼叫 GetFRM023R1 方法以獲取資料表
        //DataTable dt = _frmSrv.GetLeaderValue(cocode, QuitUser);
        DataTable dt = _frmSrv.GetLeader(cocode, QuitUser);


        if (dt != null && dt.Rows.Count > 0)
        {
            // 創建一個物件以包含查詢結果
            var resultList = new List<object>();

            foreach (DataRow row in dt.Rows)
            {
                resultList.Add(new
                {
                    empno = row["empno"].ToString(),
                    empnamec = row["empnamec"].ToString()
                });
            }

            // 返回結果作為 JSON 格式
            return new { Status = "Success", Data = resultList };
        }
        else
        {
            // 若無資料則回傳空的結果
            return new { Status = "NoData", Message = "No matching records found." };
        }
    }

}