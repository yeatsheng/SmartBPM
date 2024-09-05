<%@ WebHandler Language="C#" Class="erpGLE" %>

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
using System.Web;
using System.Net;

using Topco.Utility.Services;

public class erpGLE : YZServiceHandler
{
    public object Terminal(HttpContext context)
    {
        var resp = string.Empty;
        var result = new D365RespModel();
        var req = new YZRequest(context);
        var data = req.GetFromPostData<UpdateGeneralLedgerEntryStatusModel>();
        var url = string.Format("http://10.129.1.159:5294/shunkawa/GeneralLedgerEntries/UpdateGeneralLedgerEntryStatus?Document_No_={0}&Status={1}", data.docNo, data.status);
        var request = (HttpWebRequest)WebRequest.Create(url);
        request.Method = "GET";
        request.ContentType = "application/json";

        try
        {
            using (var response = (HttpWebResponse)request.GetResponse())
            using (var reader = new StreamReader(response.GetResponseStream()))
            {
                resp = reader.ReadToEnd();
                if (response.StatusCode == HttpStatusCode.OK) result.isSuccess = true;
            }
        }
        catch (Exception ex)
        {
            _logSrv.Log(LogLevel.Information, ex, string.Format("後端 Get API失敗：{0}", request.RequestUri.AbsoluteUri));
        }

        if (!result.isSuccess)
        {
            result.errorMsg = string.Format("D365狀況更新失敗:{0}", url);
            _logSrv.Log(LogLevel.Warning, result.errorMsg);
            return result;
        }

        result = JsonConvert.DeserializeObject<D365RespModel>(resp);
        if (!result.isSuccess)
        {
            result.errorMsg = string.Format("D365狀況更新失敗，接收到的訊息:{0}，網址:{1}", result.errorMsg, url);
            _logSrv.Log(LogLevel.Warning, result.errorMsg);
            return result;
        }

        return result;
    }
}

class UpdateGeneralLedgerEntryStatusModel
{
    public string docNo { get; set; }
    public string status { get; set; }
}

class D365RespModel
{
    public bool isSuccess { get; set; }
    public string errorMsg { get; set; }
}
