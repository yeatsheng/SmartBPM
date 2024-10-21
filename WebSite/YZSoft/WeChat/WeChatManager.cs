using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Threading;
using System.Net;
using System.Text;
using System.IO;
using System.Security.Cryptography;
using System.Net.Mime;
using Newtonsoft.Json;
using Newtonsoft.Json.Linq;
using BPM;
using BPM.Client;

namespace YZSoft.Web.WeChat
{
    public class WeChatManager
    {
        private AccessTokenCollection accessTokens = new AccessTokenCollection();
        private string jsapi_ticket = null;
        private DateTime jsapi_ticket_expiredate = DateTime.MinValue;

        private ReaderWriterLock RWLocker = new ReaderWriterLock();
        private int AcquireReadTimeOut = 30 * 1000;
        private int AcquireWriteTimeOut = 30 * 1000;
        private object ModifyLockObj = new object();

        private static WeChatManager _instance = null;

        static WeChatManager()
        {
            WeChatManager._instance = new WeChatManager();
        }

        #region 公共屬性

        public static WeChatManager Instance
        {
            get
            {
                return WeChatManager._instance;
            }
        }

        #endregion

        #region 鎖支持

        private void AcquireReaderLock()
        {
            this.RWLocker.AcquireReaderLock(this.AcquireReadTimeOut);
        }

        private void AcquireWriterLock()
        {
            this.RWLocker.AcquireWriterLock(this.AcquireWriteTimeOut);
        }

        private void UpgradeToWriterLock()
        {
            this.RWLocker.UpgradeToWriterLock(this.AcquireWriteTimeOut);
        }

        private void ReleaseLock()
        {
            this.RWLocker.ReleaseLock();
        }

        private void ReleaseReaderLock()
        {
            this.RWLocker.ReleaseReaderLock();
        }

        private void ReleaseWriterLock()
        {
            this.RWLocker.ReleaseWriterLock();
        }

        #endregion

        #region 對外服務

        //https://work.weixin.qq.com/api/doc#10013
        public virtual string GetAccessToken(string cropId, string appSecret)
        {
            this.AcquireReaderLock();
            try
            {
                AccessToken accessToken = this.accessTokens.Contains(appSecret) ? this.accessTokens[appSecret] : null;

                if (accessToken == null ||
                    (accessToken.expireDate - DateTime.Now).TotalSeconds < 60)
                {
                    this.UpgradeToWriterLock();

                    WebClient webClient = new WebClient();
                    webClient.Encoding = Encoding.UTF8;
                    webClient.Headers.Add(HttpRequestHeader.ContentType, "application/json");
                    webClient.Headers.Add(HttpRequestHeader.KeepAlive, "false");

                    YZUrlBuilder uri = new YZUrlBuilder("https://qyapi.weixin.qq.com/cgi-bin/gettoken");
                    uri.QueryString["corpid"] = cropId;
                    uri.QueryString["corpsecret"] = appSecret;

                    DateTime now = DateTime.Now;
                    byte[] dataResult = webClient.DownloadData(uri.ToString());
                    string strResult = Encoding.UTF8.GetString(dataResult);

                    JObject rv = JObject.Parse(strResult);
                    if ((int)rv["errcode"] != 0)
                        throw new Exception((string)rv["errmsg"]);

                    string strAccessToken = (string)rv["access_token"];
                    double expiresin = Convert.ToDouble(rv["expires_in"]);

                    if (accessToken == null)
                    {
                        accessToken = new AccessToken();
                        accessToken.appSecret = appSecret;
                        this.accessTokens.Add(accessToken);
                    }

                    accessToken.accessToken = strAccessToken;
                    accessToken.expireDate = now + TimeSpan.FromSeconds(expiresin);
                }

                return accessToken.accessToken;
            }
            finally
            {
                this.ReleaseLock();
            }
        }

        //https://open-doc.dingtalk.com/docs/doc.htm?spm=a219a.7629140.0.0.UGqlWf&treeId=385&articleId=104966&docType=1
        public virtual string GetJSapiTicket(string accessToken)
        {
            this.AcquireReaderLock();
            try
            {
                if (String.IsNullOrEmpty(this.jsapi_ticket) ||
                    (this.jsapi_ticket_expiredate - DateTime.Now).TotalSeconds < 60)
                {
                    this.UpgradeToWriterLock();

                    WebClient webClient = new WebClient();
                    webClient.Encoding = Encoding.UTF8;
                    webClient.Headers.Add(HttpRequestHeader.ContentType, "application/json");
                    webClient.Headers.Add(HttpRequestHeader.KeepAlive, "false");

                    YZUrlBuilder uri = new YZUrlBuilder("https://qyapi.weixin.qq.com/cgi-bin/get_jsapi_ticket");
                    uri.QueryString["access_token"] = accessToken;

                    DateTime now = DateTime.Now;
                    byte[] dataResult = webClient.DownloadData(uri.ToString());
                    string strResult = Encoding.UTF8.GetString(dataResult);

                    JObject rv = JObject.Parse(strResult);
                    if ((int)rv["errcode"] != 0)
                        throw new Exception((string)rv["errmsg"]);

                    string ticket = (string)rv["ticket"];
                    double expiresin = Convert.ToDouble(rv["expires_in"]);

                    this.jsapi_ticket = ticket;
                    this.jsapi_ticket_expiredate = now + TimeSpan.FromSeconds(expiresin);
                }

                return this.jsapi_ticket;
            }
            finally
            {
                this.ReleaseLock();
            }
        }

        //https://github.com/JackWangCUMT/DDHelper/blob/master/DingTalkAuth.cs
        public virtual string GenSigurate(string noncestr, string sTimeStamp, string jsapi_ticket, string url)
        {
            //例如：
            //noncestr = Zn4zmLFKD0wzilzM
            //jsapi_ticket = mS5k98fdkdgDKxkXGEs8LORVREiweeWETE40P37wkidkfksDSKDJFD5h9nbSlYy3-Sl-HhTdfl2fzFy1AOcKIDU8l
            //timestamp = 1414588745
            //url = http://open.dingtalk.com

            //步驟1.sort()含義為對所有待簽名參數按照字段名的ASCII 碼從小到大排序（字典序）
            //注意，此處是是按照【字段名】的ASCII字典序，而不是參數值的字典序（這個細節折磨我很久了)
            //0:jsapi_ticket 1:noncestr 2:timestamp 3:url;

            //步驟2.assemble()含義為根據步驟1中獲的參數字段的順序，使用URL鍵值對的格式（即key1 = value1 & key2 = value2…）拼接成字符串
            //string assemble = "jsapi_ticket=3fOo5UfWhmvRKnRGMmm6cWwmIxDMCnniyVYL2fqcz1I4GNU4054IOlif0dZjDaXUScEjoOnJWOVrdwTCkYrwSl&noncestr=CUMT1987wlrrlw&timestamp=1461565921&url=https://jackwangcumt.github.io/home.html";
            string assemble = string.Format("jsapi_ticket={0}&noncestr={1}&timestamp={2}&url={3}", jsapi_ticket, noncestr, sTimeStamp, url);
            //步驟2.sha1()的含義為對在步驟2拼接好的字符串進行sha1加密。
            SHA1 sha;
            ASCIIEncoding enc;
            string hash = "";

            sha = new SHA1CryptoServiceProvider();
            enc = new ASCIIEncoding();
            byte[] dataToHash = enc.GetBytes(assemble);
            byte[] dataHashed = sha.ComputeHash(dataToHash);
            hash = BitConverter.ToString(dataHashed).Replace("-", "");
            hash = hash.ToLower();

            return hash;
        }

        //https://github.com/JackWangCUMT/DDHelper/blob/master/DingTalkAuth.cs
        public virtual string GetTimeStamp()
        {
            TimeSpan ts = DateTime.UtcNow - new DateTime(1970, 1, 1, 0, 0, 0, 0);
            return Convert.ToInt64(ts.TotalSeconds).ToString();
        }

        //https://work.weixin.qq.com/api/doc#10028
        public JObject GetUserInfoFromCode(string accessToken,string code)
        {
            WebClient webClient = new WebClient();
            webClient.Encoding = Encoding.UTF8;
            webClient.Headers.Add(HttpRequestHeader.ContentType, "application/json");
            webClient.Headers.Add(HttpRequestHeader.KeepAlive, "false");

            YZUrlBuilder uri = new YZUrlBuilder("https://qyapi.weixin.qq.com/cgi-bin/user/getuserinfo");
            uri.QueryString["access_token"] = accessToken;
            uri.QueryString["code"] = code;

            byte[] dataResult = webClient.DownloadData(uri.ToString());
            string strResult = Encoding.UTF8.GetString(dataResult);

            JObject rv = JObject.Parse(strResult);
            if ((int)rv["errcode"] != 0)
                throw new Exception((string)rv["errmsg"]);

            return rv;
        }

        public string TryGetUserIdFromCode(string accessToken, string code)
        {
            JObject jUserInfo = this.GetUserInfoFromCode(accessToken, code);
            string userid = Convert.ToString(jUserInfo["UserId"]);
            return userid;
        }

        #endregion

        public static AttachmentInfo DownloadTempMediaFile(string accessToken,string mediaId)
        {
            WebClient webClient = new WebClient();
            webClient.Encoding = Encoding.UTF8;
            webClient.Headers.Add(HttpRequestHeader.KeepAlive, "false");

            YZUrlBuilder uri = new YZUrlBuilder("https://qyapi.weixin.qq.com/cgi-bin/media/get");
            uri.QueryString["access_token"] = accessToken;
            uri.QueryString["media_id"] = mediaId;

            using (Stream stream = webClient.OpenRead(uri.ToString()))
            {
                StreamReader reader = new StreamReader(stream);

                ContentDisposition contentDisposition = new ContentDisposition(webClient.ResponseHeaders["Content-Disposition"]);
                AttachmentInfo attachment = new AttachmentInfo();
                attachment.Name = "";
                attachment.Ext = Path.GetExtension(contentDisposition.FileName);

                attachment = AttachmentManager.SaveAsAttachment(stream, attachment);
                return attachment;
            }
        }
    }
}