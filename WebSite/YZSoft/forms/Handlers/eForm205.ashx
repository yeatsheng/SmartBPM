<%@ WebHandler Language="C#" Class="eForm205" %>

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

public class eForm205 : YZServiceHandler
{
    private readonly IDbService _dbSrv;

    public eForm205()
    {
        _dbSrv = new DbService();
    }

    public void SetAssistListCache(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var cacheName = yzReq.GetString("cacheName", "");

        //TODO 依照傳遞過來的參數抓出對應的資料
        var dt = new System.Data.DataTable();
        dt.Columns.Add("deptname", typeof(string));
        dt.Columns.Add("empno", typeof(int));
        dt.Columns.Add("empnamec", typeof(string));
        dt.Rows.Add("Sales", 1, "John");
        dt.Rows.Add("Marketing", 2, "Jane");

        HttpContext.Current.Session[cacheName] = dt;
    }
}