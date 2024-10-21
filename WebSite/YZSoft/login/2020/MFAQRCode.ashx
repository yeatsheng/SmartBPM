<%@ WebHandler Language="C#" Class="MFAQRCode" %>

using System;
using System.Web;
using MFA;
using System.Drawing;
using System.IO;
using System.Drawing.Imaging;

public class MFAQRCode : IHttpHandler
{

    public void ProcessRequest(HttpContext context)
    {
        string uid = context.Request.QueryString["uid"];
        string Secret = context.Request.QueryString["Secret"];
        Bitmap bmp = Authenticator.GetMFAQRCode(uid, "SmartBPM", ref Secret);
        context.Response.Buffer = true;
        context.Response.ExpiresAbsolute = System.DateTime.Now.AddMilliseconds(0);
        context.Response.Expires = 0;
        context.Response.CacheControl = "no-cache";
        context.Response.AppendHeader("Pragma", "No-Cache");
        //將驗證碼圖片寫入內存流，並將其以 "image/Png" 格式輸出 
        MemoryStream ms = new MemoryStream();
        try
        {
            bmp.Save(ms, ImageFormat.Png);
            context.Response.ClearContent();
            context.Response.ContentType = "image/Png";
            context.Response.BinaryWrite(ms.ToArray());
        }
        finally
        {
            //顯式釋放資源 
            bmp.Dispose();
        }
    }

    public bool IsReusable
    {
        get
        {
            return false;
        }
    }

}