using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlTypes;
using System.IO;
using System.Linq;
using System.ServiceModel.Configuration;
using System.Text.RegularExpressions;
using Topco.DAL;
using Topco.DAL.Services.DB;
using Topco.Utility.Extends;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;
using System.Net;
using System.Text;
using System.Xml;
using ZXing;
using BPM.Client.ESB;
using System.Web.Services;
using System.Web.Services.Protocols;
using System.Security.Cryptography.X509Certificates;
using System.Runtime.Remoting;
using System.Xml.Serialization;
using System.Web.UI.WebControls;
using MailKit.Net.Smtp;
using System.Web.Script.Serialization;
using BPM;
using System.IdentityModel.Tokens;
using System.Xml.Linq;
using MySqlX.XDevAPI.Common;
using Org.BouncyCastle.Asn1.Pkcs;
using System.Collections;

/// <summary>
/// WebServiceHelper 的摘要描述
/// </summary> 
public class WebServiceHelper
{
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    private readonly static ILogService logService;
    private readonly CommonService _commonSrv;
    private const string FORM_Name = "WebServiceHelper";
    public WebServiceHelper()
    {
        _procSrv = new ProcessService();
        _logSrv = new LogService();
        _commonSrv = new CommonService();
    }

    static WebServiceHelper()
    {
        logService = new LogService();
    }
    #region WebService SOAP 呼叫
    /// <summary>
    /// 呼叫 WebService 
    /// SOAP 1.1
    /// </summary>
    /// <param name="objData"></param>
    /// <returns></returns>
    public bool GetSoapXMLV11(object objData, out string soapEnvelope)
    {
        bool type = false;
        soapEnvelope = string.Empty;
        try
        {
            string soapBody = SerializeToXml(objData);
            soapEnvelope = @"<?xml version=""1.0"" encoding=""utf-8""?>
                             <soap:Envelope xmlns:xsi=""http://www.w3.org/2001/XMLSchema-instance"" 
                                              xmlns:xsd=""http://www.w3.org/2001/XMLSchema"" 
                                              xmlns:soap=""http://schemas.xmlsoap.org/soap/envelope/"">
                                 <soap:Body>
                                 @soapBody
                                 </soap:Body>
                             </soap:Envelope>";
            soapEnvelope = soapEnvelope.Replace("@soapBody", soapBody);
            type = true;
        }
        catch (Exception ex)
        {
            type = false;
            _logSrv.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}", FORM_Name, "GetSoapXMLV11", ex.ToString()));
        }
        return type;
    }
    /// <summary>
    /// 呼叫 WebService 
    /// SOAP 1.2
    /// </summary>
    /// <param name="objData"></param>
    /// <returns></returns>
    public bool GetSoapXMLV12(object objData, out string soapEnvelope)
    {
        bool type = false;
        soapEnvelope = string.Empty;
        try
        {
            string soapBody = SerializeToXml(objData);
            soapEnvelope = @"<?xml version=""1.0"" encoding=""utf-8""?>
                             <soap12:Envelope xmlns:xsi=""http://www.w3.org/2001/XMLSchema-instance"" 
                                              xmlns:xsd=""http://www.w3.org/2001/XMLSchema"" 
                                              xmlns:soap12=""http://www.w3.org/2003/05/soap-envelope"">
                                   <soap12:Body>
                                   @soapBody
                                   </soap12:Body>
                              </soap12:Envelope>";
            soapEnvelope = soapEnvelope.Replace("@soapBody", soapBody);
            type = true;
        }
        catch (Exception ex)
        {
            type = false;
            _logSrv.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}", FORM_Name, "GetSoapXMLV12", ex.ToString()));
        }

        return type;
    }

    //轉換使用者回傳的強型別為 XML
    private static string SerializeToXml(object obj)
    {
        try
        {
            var xmlSerializer = new XmlSerializer(obj.GetType());
            // 設定序列化時的命名空間
            var namespaces = new XmlSerializerNamespaces();
            namespaces.Add(string.Empty, "http://tempuri.org/");
            using (var stringWriter = new StringWriter())
            using (var xmlWriter = XmlWriter.Create(stringWriter, new XmlWriterSettings { OmitXmlDeclaration = true }))
            {
                xmlSerializer.Serialize(xmlWriter, obj, namespaces);
                return stringWriter.ToString();
            }
        }
        catch (Exception ex)
        {
            logService.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}", FORM_Name, "SerializeToXml", ex.ToString()));
            return string.Empty;
        }
    }
    #endregion


    #region WebService Response 解析
    /// <summary>
    /// WebService Response 解析轉Json
    /// SOAP 1.1 版
    /// </summary>
    /// <param name="result"></param>
    /// <param name="methodname"></param>
    /// <returns></returns>
    public bool ParseSoapToJsonV11(string result, out string json)
    {
        bool type = false;
        json = string.Empty;
        try
        {
            XmlDocument doc = new XmlDocument();
            doc.LoadXml(result);

            XmlNamespaceManager nsManager = new XmlNamespaceManager(doc.NameTable);
            nsManager.AddNamespace("soap", "http://schemas.xmlsoap.org/soap/envelope/");
            XmlNode bodyNode = doc.SelectSingleNode("//soap:Body", nsManager);

            if (bodyNode != null && bodyNode.HasChildNodes)
            {
                XmlNode responseNode = bodyNode.FirstChild;
                if (responseNode != null && responseNode.HasChildNodes)
                {
                    XmlNode resultNode = responseNode.FirstChild;
                    if (resultNode != null && resultNode.HasChildNodes)
                    {
                        //主要解析資料區塊
                        Dictionary<string, object> rootDic = new Dictionary<string, object>();
                        type = ParseNode(resultNode, rootDic);
                        if (!type) return false;
                        json = JsonConvert.SerializeObject(rootDic);
                        type = true;
                        //主要解析資料區塊 
                    }
                }
            }
        }
        catch (Exception ex)
        {
            type = false;
            _logSrv.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}", FORM_Name, "ParseSOAPToJsonV11", ex.ToString()));
        }

        return type;
    }

    /// <summary>
    /// WebService Response 解析轉Json
    /// SOAP 1.2 版
    /// </summary>
    /// <param name="result"></param>
    /// <param name="methodname"></param>
    /// <returns></returns>
    public bool ParseSoapToJsonV12(string result, out string json)
    {
        bool type = false;
        json = string.Empty;
        try
        {
            XmlDocument doc = new XmlDocument();
            doc.LoadXml(result);

            XmlNamespaceManager nsManager = new XmlNamespaceManager(doc.NameTable);
            nsManager.AddNamespace("soap", "http://www.w3.org/2003/05/soap-envelope");
            XmlNode bodyNode = doc.SelectSingleNode("//soap:Body", nsManager);

            if (bodyNode != null && bodyNode.HasChildNodes)
            {
                XmlNode responseNode = bodyNode.FirstChild;
                if (responseNode != null && responseNode.HasChildNodes)
                {
                    XmlNode resultNode = responseNode.FirstChild;
                    if (resultNode != null && resultNode.HasChildNodes)
                    {
                        //主要解析資料區塊
                        Dictionary<string, object> rootDic = new Dictionary<string, object>();
                        type = ParseNode(resultNode, rootDic);
                        if (!type) return false;
                        json = JsonConvert.SerializeObject(rootDic);
                        type = true;
                        //主要解析資料區塊 
                    }
                }
            }
        }
        catch (Exception ex)
        {
            type = false;
            _logSrv.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}", FORM_Name, "ParseSOAPToJsonV12", ex.ToString()));
        }

        return type;
    }
    #endregion

    #region XML => Dictionary
    /// <summary>
    /// 將XML資料解析為字典
    /// </summary>
    /// <param name="node"></param>
    /// <param name="dictionary"></param>
    static bool ParseNode(XmlNode node, Dictionary<string, object> dictionary)
    {
        bool checkType = true;
        try
        {
            foreach (XmlNode childNode in node.ChildNodes)
            {
                string decodedInnerText = System.Net.WebUtility.HtmlDecode(childNode.InnerText);//解決解碼<>問題
                object value;

                if (childNode.HasChildNodes && childNode.FirstChild.NodeType == XmlNodeType.Element)//判斷是否<有子資料<item>
                {
                    var childDictionary = new Dictionary<string, object>();
                    ParseNode(childNode, childDictionary);
                    value = childDictionary;
                }
                else if (IsXml(decodedInnerText))//判斷是否為XML格式，如果是則解碼後接續解析
                {
                    XmlDocument innerDoc = new XmlDocument();
                    innerDoc.LoadXml(decodedInnerText);
                    var innerDictionary = new Dictionary<string, object>();
                    ParseNode(innerDoc.DocumentElement, innerDictionary);
                    value = innerDictionary;
                }
                else//處理 "Y"
                {
                    value = decodedInnerText;
                }
                //解決相同key名稱問題
                if (dictionary.ContainsKey(childNode.Name))
                {
                    if (dictionary[childNode.Name].GetType() == typeof(ArrayList))
                    {
                        ((ArrayList)dictionary[childNode.Name]).Add(value);
                    }
                    else
                    {
                        var newList = new ArrayList { dictionary[childNode.Name], value };
                        dictionary[childNode.Name] = newList;
                    }
                }
                else
                {
                    dictionary[childNode.Name] = value;
                }
            }
        }
        catch (Exception ex)
        {
            checkType = false;
            logService.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}", FORM_Name, "ParseNode", ex.ToString()));
        }
        return checkType;
    }
    /// <summary>
    /// 判斷是否為XML資料
    /// </summary>
    /// <param name="input"></param>
    /// <returns></returns>
    static bool IsXml(string input)
    {
        try
        {
            XmlDocument xmlDoc = new XmlDocument();
            xmlDoc.LoadXml(input);
            return true;
        }
        catch
        {
            return false;
        }
    }
    #endregion




}