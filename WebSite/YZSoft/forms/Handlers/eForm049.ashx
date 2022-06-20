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


    public object GetLeader(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cocode = yz.GetString("CoCode");
        var empno = yz.GetString("EmpNo");

        var uc = new UserControl();
        var uclblOriLeader = uc.LoadControl("~/YZSoft/forms/CommonUILibrary/eform049/UclblOriLeader.ascx");//載入對應的控件
        var ucType = uclblOriLeader.GetType();//取得對應控件的型態
        var html = string.Empty;

        ucType.GetProperty("CoCode").SetValue(uclblOriLeader, cocode, null);//設定控件的屬性
        ucType.GetProperty("EmpNo").SetValue(uclblOriLeader, empno, null);
        uclblOriLeader.DataBind();//控件綁定

        using (var myTextWriter = new StringWriter(new StringBuilder()))
        using (var myWriter = new HtmlTextWriter(myTextWriter))
        {
            uclblOriLeader.RenderControl(myWriter);//輸出控件html格式
            html = myTextWriter.ToString();
        }

        return html;
    }
}