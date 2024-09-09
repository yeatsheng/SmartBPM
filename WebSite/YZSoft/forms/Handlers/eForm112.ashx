<%@ WebHandler Language="C#" Class="eForm112" %>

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

public class eForm112 : YZServiceHandler
{
    private readonly IDbService _dbSrv;
    private readonly FRM112Service _frmSrv;
    private readonly IMsgService _msgSrv;
    private readonly ILogService _logSrv;

    public eForm112()
    {
        _dbSrv = new DbService();
        _frmSrv = new FRM112Service(_dbSrv);
        _msgSrv = new MsgService();
        _logSrv = new LogService();
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form112Data>();
        var result = new FRM112DestinationUser();
        var bpStation = GetBPstation();
        result.BpStation = bpStation;
        result.SignerID = formData.FRM112.SignerID;
        result.SignerName = formData.FRM112.SignerName;
        //result.SignDate = formData.FRM112.SignDate;


        //var StationD = !string.IsNullOrEmpty( _frmSrv.GetAllUsersInStationD(formData, LoginUser)) ?  _frmSrv.GetAllUsersInStationD(formData, LoginUser) : ""; //階層主管關卡簽核人
        //var UserD = StationD.Split(';').ToList();
        //var LastUserD = _frmSrv.GetIsReportTo(formData, LoginUser) == "1" ? UserD[UserD.Count - 1] : null; //取得階層主管關卡最後一位簽核人

        switch (bpStation)
        {
            case "A":
            case "B":
            case "Finish":
                break;
            default:
                //result.MisAdminBpRoleId = _frmSrv.GetMisAdminBpRoleId(formData);
                //result.DestinationUserH = _frmSrv.GetAllUsersInStationH(formData);
                //result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
                break;
        }

        return result;
    }



    public object GetAcEmp(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cocode = yz.GetString("CoCode");

        var uc = new UserControl();
        var ucAtcSelectEmp = uc.LoadControl("~/YZSoft/forms/CommonUILibrary/eform112/UcAtcSelectEmp.ascx");//載入對應的控件
        var ucType = ucAtcSelectEmp.GetType();//取得對應控件的型態
        var html = string.Empty;

        ucType.GetProperty("CoCode").SetValue(ucAtcSelectEmp, cocode, null);//設定控件的屬性
        ucAtcSelectEmp.DataBind();//控件綁定

        using (var myTextWriter = new StringWriter(new StringBuilder()))
        using (var myWriter = new HtmlTextWriter(myTextWriter))
        {
            ucAtcSelectEmp.RenderControl(myWriter);//輸出控件html格式
            html = myTextWriter.ToString();
        }

        return html;
    }

    public object GetAcInDept(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cocode = yz.GetString("CoCode");

        var uc = new UserControl();
        var ucAtcInDeptno = uc.LoadControl("~/YZSoft/forms/CommonUILibrary/eform112/UcAtcInDeptno.ascx");//載入對應的控件
        var ucType = ucAtcInDeptno.GetType();//取得對應控件的型態
        var html = string.Empty;

        ucType.GetProperty("CoCode").SetValue(ucAtcInDeptno, cocode, null);//設定控件的屬性
        ucAtcInDeptno.DataBind();//控件綁定

        using (var myTextWriter = new StringWriter(new StringBuilder()))
        using (var myWriter = new HtmlTextWriter(myTextWriter))
        {
            ucAtcInDeptno.RenderControl(myWriter);//輸出控件html格式
            html = myTextWriter.ToString();
        }

        return html;
    }



    //public object GetEmpData(HttpContext context)
    //{
    //    var yz = new YZRequest(context);
    //    var Cocode = yz.GetString("CoCode");
    //    var Empno = yz.GetString("EmpNo");
    //    var RespData = new RespData();

    //    var UserInfo_dt = _frmSrv.BindEmployee(Cocode,Empno);
    //    return new RespData
    //    {
    //        //success = true,
    //        //cocode = UserInfo_dt.Rows[0]["COCODE"].ToString(),
    //        //coabbv = _frmSrv.GetCocodeDataTable(UserInfo_dt.Rows[0]["COCODE"].ToString()).Rows[0]["COABBV"].ToString(),
    //        //deptno = UserInfo_dt.Rows[0]["DEPTNO"].ToString(),
    //        //deptabbv = UserInfo_dt.Rows[0]["DEPTABBV"].ToString(),
    //        //duty = UserInfo_dt.Rows[0]["DutyScript"].ToString(),
    //        //dclass=UserInfo_dt.Rows[0]["DCLASS"].ToString(),
    //        ////dclassname = PageLangs.Get("eform049_DCLASS" + UserInfo_dt.Rows[0]["DCLASS"].ToString(), _frmSrv.GetDClassNamec(Convert.ToInt32(UserInfo_dt.Rows[0]["DCLASS"].ToString())) + "職等"),
    //        //leader = UserInfo_dt.Rows[0]["LEADER"].ToString(),
    //        //leadername = !string.IsNullOrEmpty(UserInfo_dt.Rows[0]["LEADER"].ToString()) ? _frmSrv.GetEmpName(UserInfo_dt.Rows[0]["COCODE"].ToString(), UserInfo_dt.Rows[0]["LEADER"].ToString()) : "",
    //        //jobtype = UserInfo_dt.Rows[0]["Job_Type"].ToString(),
    //        //jobtypename = PageLangs.Get("eform049_JOBTYPE" + UserInfo_dt.Rows[0]["Job_Type"].ToString(), _frmSrv.GetJobTypeNamec(Convert.ToInt32(UserInfo_dt.Rows[0]["Job_Type"].ToString())))
    //    };
    //}


    public object GetEmpData(HttpContext context)
    {
        var yz = new YZRequest(context);
        var Cocode = yz.GetString("CoCode");
        var Empno = yz.GetString("EmpNo");

        var EMPNAMEC = yz.GetString("EMPNAMEC");
        var RespData = new eform112RespData();

        var UserInfo_dt = _frmSrv.BindEmployee(Cocode,Empno);
        return new eform112RespData
        {
            success = true,
            EMPNAMEC = UserInfo_dt.Rows[0]["EMPNAMEC"].ToString(),
            //coabbv = _frmSrv.GetCocodeDataTable(UserInfo_dt.Rows[0]["COCODE"].ToString()).Rows[0]["COABBV"].ToString(),
            //deptno = UserInfo_dt.Rows[0]["DEPTNO"].ToString(),
            //deptabbv = UserInfo_dt.Rows[0]["DEPTABBV"].ToString(),
            //duty = UserInfo_dt.Rows[0]["DutyScript"].ToString(),
            //dclass=UserInfo_dt.Rows[0]["DCLASS"].ToString(),
            ////dclassname = PageLangs.Get("eform049_DCLASS" + UserInfo_dt.Rows[0]["DCLASS"].ToString(), _frmSrv.GetDClassNamec(Convert.ToInt32(UserInfo_dt.Rows[0]["DCLASS"].ToString())) + "職等"),
            //leader = UserInfo_dt.Rows[0]["LEADER"].ToString(),
            //leadername = !string.IsNullOrEmpty(UserInfo_dt.Rows[0]["LEADER"].ToString()) ? _frmSrv.GetEmpName(UserInfo_dt.Rows[0]["COCODE"].ToString(), UserInfo_dt.Rows[0]["LEADER"].ToString()) : "",
            //jobtype = UserInfo_dt.Rows[0]["Job_Type"].ToString(),
            //jobtypename = PageLangs.Get("eform049_JOBTYPE" + UserInfo_dt.Rows[0]["Job_Type"].ToString(), _frmSrv.GetJobTypeNamec(Convert.ToInt32(UserInfo_dt.Rows[0]["Job_Type"].ToString())))
        };
    }
}

class eform112RespData
{
    public bool success { get; set; }
    public string cocode { get; set; }
    public string coabbv { get; set; }
    public string deptno { get; set; }
    public string deptabbv { get; set; }
    public string duty { get; set; }
    public string dclass { get; set; }
    public string dclassname { get; set; }

        public string EMPNAMEC { get; set; }
}

