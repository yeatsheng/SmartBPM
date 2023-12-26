using System.Collections.Generic;
<%@ WebHandler Language="C#" Class="eForm208" %>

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

public class eForm208 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly FRM208Service _frmSrv;
    private readonly IMsgService _msgSrv;
    private readonly ILogService _logSrv;
    private readonly ProcessService _procSrv;

    public eForm208()
    {
        _dbSrv = new DbService();
        _frmSrv = new FRM208Service(_dbSrv);
        _procSrv = new ProcessService();
        _msgSrv = new MsgService();
        _logSrv = new LogService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form208Data>();
        var result = new FRM208DestinationUser();
        var bpStation = GetBPstation();
        switch (bpStation)
        {
            case "":
                result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                result.DestinationUserG = _frmSrv.GetAllUsersInStationB(formData);//取得方式同B-品保主管，將取得人員值存入主表的
                result.DestinationUserH = _frmSrv.GetAllUsersInStationH(formData);
                result.DestinationUserJ = _frmSrv.GetAllUsersInStationJ(formData);
                result.DestinationUserK = _frmSrv.GetAllUsersInStationH(formData);//取得方式同H-分案權責階層主管，將取得人員值存入主表的
                result.DestinationUserFINISH = _frmSrv.GetAllUsersInStationB(formData);//取得方式同B-品保主管，將取得人員值存入主表的
                break;
            case "A":
                result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                result.DestinationUserG = _frmSrv.GetAllUsersInStationB(formData);//取得方式同B-品保主管，將取得人員值存入主表的
                result.DestinationUserH = _frmSrv.GetAllUsersInStationH(formData);
                result.DestinationUserJ = _frmSrv.GetAllUsersInStationJ(formData);
                result.DestinationUserK = _frmSrv.GetAllUsersInStationH(formData);//取得方式同H-分案權責階層主管，將取得人員值存入主表的
                result.DestinationUserFINISH = _frmSrv.GetAllUsersInStationB(formData);//取得方式同B-品保主管，將取得人員值存入主表的
                break;
            case "B":
                result.DestinationUserG = _frmSrv.GetAllUsersInStationB(formData);//取得方式同B-品保主管，將取得人員值存入主表的
                result.DestinationUserH = _frmSrv.GetAllUsersInStationH(formData);
                result.DestinationUserJ = _frmSrv.GetAllUsersInStationJ(formData);
                result.DestinationUserK = _frmSrv.GetAllUsersInStationH(formData);//取得方式同H-分案權責階層主管，將取得人員值存入主表的
                result.DestinationUserFINISH = _frmSrv.GetAllUsersInStationB(formData);//取得方式同B-品保主管，將取得人員值存入主表的
                break;
            case "C":
                result.DestinationUserG = _frmSrv.GetAllUsersInStationB(formData);//取得方式同B-品保主管，將取得人員值存入主表的
                result.DestinationUserH = _frmSrv.GetAllUsersInStationH(formData);
                result.DestinationUserJ = _frmSrv.GetAllUsersInStationJ(formData);
                result.DestinationUserK = _frmSrv.GetAllUsersInStationH(formData);//取得方式同H-分案權責階層主管，將取得人員值存入主表的
                result.DestinationUserFINISH = _frmSrv.GetAllUsersInStationB(formData);//取得方式同B-品保主管，將取得人員值存入主表的
                break;
            case "D":
                result.DestinationUserG = _frmSrv.GetAllUsersInStationB(formData);//取得方式同B-品保主管，將取得人員值存入主表的
                result.DestinationUserH = _frmSrv.GetAllUsersInStationH(formData);
                result.DestinationUserJ = _frmSrv.GetAllUsersInStationJ(formData);
                result.DestinationUserK = _frmSrv.GetAllUsersInStationH(formData);//取得方式同H-分案權責階層主管，將取得人員值存入主表的
                result.DestinationUserFINISH = _frmSrv.GetAllUsersInStationB(formData);//取得方式同B-品保主管，將取得人員值存入主表的
                break;
            case "E":
                result.DestinationUserF = _frmSrv.GetAllUsersInStationF(formData);
                result.DestinationUserG = _frmSrv.GetAllUsersInStationB(formData);//取得方式同B-品保主管，將取得人員值存入主表的
                result.DestinationUserH = _frmSrv.GetAllUsersInStationH(formData);
                result.DestinationUserJ = _frmSrv.GetAllUsersInStationJ(formData);
                result.DestinationUserK = _frmSrv.GetAllUsersInStationH(formData);//取得方式同H-分案權責階層主管，將取得人員值存入主表的
                result.DestinationUserFINISH = _frmSrv.GetAllUsersInStationB(formData);//取得方式同B-品保主管，將取得人員值存入主表的
                break;
            case "F":
                result.DestinationUserG = _frmSrv.GetAllUsersInStationB(formData);//取得方式同B-品保主管，將取得人員值存入主表的
                result.DestinationUserH = _frmSrv.GetAllUsersInStationH(formData);
                result.DestinationUserJ = _frmSrv.GetAllUsersInStationJ(formData);
                result.DestinationUserK = _frmSrv.GetAllUsersInStationH(formData);//取得方式同H-分案權責階層主管，將取得人員值存入主表的
                result.DestinationUserFINISH = _frmSrv.GetAllUsersInStationB(formData);//取得方式同B-品保主管，將取得人員值存入主表的
                break;
            case "G":
                result.DestinationUserH = _frmSrv.GetAllUsersInStationH(formData);
                result.DestinationUserJ = _frmSrv.GetAllUsersInStationJ(formData);
                result.DestinationUserK = _frmSrv.GetAllUsersInStationH(formData);//取得方式同H-分案權責階層主管，將取得人員值存入主表的
                result.DestinationUserFINISH = _frmSrv.GetAllUsersInStationB(formData);//取得方式同B-品保主管，將取得人員值存入主表的
                break;
            case "H":
                result.DestinationUserJ = _frmSrv.GetAllUsersInStationJ(formData);
                result.DestinationUserK = _frmSrv.GetAllUsersInStationH(formData);//取得方式同H-分案權責階層主管，將取得人員值存入主表的
                result.DestinationUserFINISH = _frmSrv.GetAllUsersInStationB(formData);//取得方式同B-品保主管，將取得人員值存入主表的
                break;
            case "I":
                result.DestinationUserJ = _frmSrv.GetAllUsersInStationJ(formData);
                result.DestinationUserK = _frmSrv.GetAllUsersInStationH(formData);//取得方式同H-分案權責階層主管，將取得人員值存入主表的
                result.DestinationUserFINISH = _frmSrv.GetAllUsersInStationB(formData);//取得方式同B-品保主管，將取得人員值存入主表的
                break;
            case "J":
                result.DestinationUserK = _frmSrv.GetAllUsersInStationH(formData);//取得方式同H-分案權責階層主管，將取得人員值存入主表的
                result.DestinationUserFINISH = _frmSrv.GetAllUsersInStationB(formData);//取得方式同B-品保主管，將取得人員值存入主表的
                break;
            case "K":
                result.DestinationUserFINISH = _frmSrv.GetAllUsersInStationB(formData);//取得方式同B-品保主管，將取得人員值存入主表的
                break;
            case "L":
                result.DestinationUserFINISH = _frmSrv.GetAllUsersInStationB(formData);//取得方式同B-品保主管，將取得人員值存入主表的
                break;
            case "FINISH":
                break;
        }

        return result;
    }

    #region UI Data



    /// <summary>
    ///取得J07品質保證暨管理部(01640)的所有同仁SQL語法
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetQAInfo(HttpContext context)
    {
        DataTable dt = new DataTable();
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form208Data>();
        dt = _frmSrv.GetQAData(formData.FRM208.supervisor);
        return dt;
    }
    /// <summary>
    ///取得全集團同仁(不包含集董及工號Z開頭)SQL語法
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetB2BNameInfo(HttpContext context)
    {
        DataTable dt = new DataTable();
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form208Data>();
        dt = _frmSrv.GetGlobalUsersData();
        return dt;
    }


    #endregion



}
