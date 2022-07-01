<%@ WebHandler Language="C#" Class="eForm049" %>

using System;
using System.Web;
using System.Text;
using System.IO;
using System.Web.UI;
using System.Web.SessionState;

public class eForm049 : YZServiceHandler
{
    private readonly FRM049Service _srv;

    public eForm049()
    {
        _srv = new FRM049Service(_dbSrv);
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form049Data>();
        var result = new APP_EFORM_COMMON();
        var bpStation = string.Empty;

        switch (formData.APP_EFORM_COMMON.BPstation)
        {
            case "A":
                result.DestinationUser = _srv.GetNextUserFromStationA(formData, LoginUser, out bpStation);
                result.BPstation = bpStation;
                break;
            default:
                result.DestinationUser = _srv.GetNextUserFromApply(formData, LoginUser, out bpStation);
                result.BPstation = bpStation;
                break;
        }

        return result;
    }

    public object GetAcEmp(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cocode = yz.GetString("CoCode");

        var uc = new UserControl();
        var ucAtcSelectEmp = uc.LoadControl("~/YZSoft/forms/CommonUILibrary/eform049/UcAtcSelectEmp.ascx");//載入對應的控件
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
        var ucAtcInDeptno = uc.LoadControl("~/YZSoft/forms/CommonUILibrary/eform049/UcAtcInDeptno.ascx");//載入對應的控件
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

    public object GetAcInLeader(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cocode = yz.GetString("CoCode");

        var uc = new UserControl();
        var ucAtcInDeptno = uc.LoadControl("~/YZSoft/forms/CommonUILibrary/eform049/UcAtcInLeader.ascx");//載入對應的控件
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

    public object GetEmpData(HttpContext context)
    {
        var yz = new YZRequest(context);
        var Cocode = yz.GetString("CoCode");
        var Empno = yz.GetString("EmpNo");
        var RespData = new RespData();

        var UserInfo_dt = _srv.BindEmployee(Cocode,Empno);
        return new RespData
        {
            success = true,
            cocode = UserInfo_dt.Rows[0]["COCODE"].ToString(),
            coabbv = _srv.GetCocodeDataTable(UserInfo_dt.Rows[0]["COCODE"].ToString()).Rows[0]["COABBV"].ToString(),
            deptno = UserInfo_dt.Rows[0]["DEPTNO"].ToString(),
            deptabbv = UserInfo_dt.Rows[0]["DEPTABBV"].ToString(),
            duty = UserInfo_dt.Rows[0]["DutyScript"].ToString(),
            dclass=UserInfo_dt.Rows[0]["DCLASS"].ToString(),
            dclassname = PageLangs.Get("eform049_DCLASS" + UserInfo_dt.Rows[0]["DCLASS"].ToString(), _srv.GetDClassNamec(Convert.ToInt32(UserInfo_dt.Rows[0]["DCLASS"].ToString())) + "職等"),
            leader = UserInfo_dt.Rows[0]["LEADER"].ToString(),
            leadername = !string.IsNullOrEmpty(UserInfo_dt.Rows[0]["LEADER"].ToString()) ? _srv.GetEmpName(UserInfo_dt.Rows[0]["COCODE"].ToString(), UserInfo_dt.Rows[0]["LEADER"].ToString()) : "",
            jobtype = UserInfo_dt.Rows[0]["Job_Type"].ToString(),
            jobtypename = PageLangs.Get("eform049_JOBTYPE" + UserInfo_dt.Rows[0]["Job_Type"].ToString(), _srv.GetJobTypeNamec(Convert.ToInt32(UserInfo_dt.Rows[0]["Job_Type"].ToString())))
        };
    }
    public object GetLeader(HttpContext context)
    {
        var yz = new YZRequest(context);
        var Cocode = yz.GetString("CoCode");
        var Deptno = yz.GetString("DeptNo");
        var RespData = new RespData();

        var dt = _srv.GetDeptnoDataTable(Cocode,Deptno);
        return new RespData
        {
            success = true,
            leadername = dt.Rows[0]["EMPNAMEC"].ToString()
        };
    }
}

class RespData
{
    public bool success { get; set; }
    public string cocode { get; set; }
    public string coabbv { get; set; }
    public string deptno { get; set; }
    public string deptabbv { get; set; }
    public string duty { get; set; }
    public string dclass { get; set; }
    public string dclassname { get; set; }
    public string leader { get; set; }
    public string leadername { get; set; }
    public string jobtype { get; set; }
    public string jobtypename { get; set; }
}

class FormData : BaseFormData
{
    public FRM049 FRM049 { get; set; }
}