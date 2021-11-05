<%@ WebHandler Language = "C#" Class="Process" %>

using System;
using System.Web;
using System.Data.SqlClient;
using System.Collections.Generic;
using System.Text;
using System.IO;
using System.Data;



public class Process : IHttpHandler {
    //private 
    public void ProcessRequest(HttpContext context)
    {
        //抓取前端參數
        JsonItem rm = new JsonItem();
        //依客戶等級打折扣
        string level = context.Request.QueryString["level"];
        int num = Convert.ToInt32(context.Request.QueryString["num"]);
        double price = Convert.ToDouble(context.Request.QueryString["price"]);
        switch (level)
        {
            case "A":
                price = num * price * 0.7; break;
            case "B":
                price = num * price * 0.8; break;
            default:
                price = num * price; break;
        }
        rm.Attributes.Add("EndPrice", price);
        context.Response.Write(rm.ToString());
    }
    public bool IsReusable {
        get {
            return false;
        }
    }

}