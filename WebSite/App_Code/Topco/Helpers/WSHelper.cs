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
/// FRM215Service 的摘要描述
/// </summary>TPDBConnString
public class WSHelper
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    private readonly CommonService _commonSrv;
    private const string FORM_ID = "215";
    private const string FORM_Name = "FRM215";
    public WSHelper(IDbService dbSrv)
    {
        //_dbSrv = dbSrv;
        _procSrv = new ProcessService();
        _logSrv = new LogService();
        _commonSrv = new CommonService();
    }
    public WSHelper()
    {
        //_dbSrv = dbSrv;
        _procSrv = new ProcessService();
        _logSrv = new LogService();
        _commonSrv = new CommonService();
    }
    #region WebService SOAP 呼叫
    public string GetSoapData(object objData)
    {
        string soapBody = SerializeToXml(objData);

        var soapEnvelope = @"<?xml version=""1.0"" encoding=""utf-8""?>
                                <soap12:Envelope xmlns:xsi=""http://www.w3.org/2001/XMLSchema-instance"" 
                                               xmlns:xsd=""http://www.w3.org/2001/XMLSchema"" 
                                               xmlns:soap12=""http://www.w3.org/2003/05/soap-envelope"">
                                    <soap12:Body>
                                    @soapBody
                                    </soap12:Body>
                                </soap12:Envelope>";

        soapEnvelope = soapEnvelope.Replace("@soapBody", soapBody);
        return soapEnvelope;
    }

    #endregion


    #region WebService SOAP 解析
    //public string GetSoapToJSON(string result)
    //{
    //    string json = "";

    //    XmlSerializer serializer = new XmlSerializer(typeof(Envelope));
    //    Envelope envelope;

    //    using (StringReader reader = new StringReader(result))
    //    {
    //        envelope = (Envelope)serializer.Deserialize(reader);
    //    }

    //    string status = envelope.Body.GetEmployeeDataResponse.GetEmployeeDataResult.Strings[0];
    //    string employeeDataXml = envelope.Body.GetEmployeeDataResponse.GetEmployeeDataResult.Strings[1];

    //    XmlSerializer rootSerializer = new XmlSerializer(typeof(Root));
    //    Root root;
    //    XmlDocument rootXml = new XmlDocument();
    //    rootXml.LoadXml(employeeDataXml);
    //    XmlNode rootNode = rootXml.DocumentElement;
    //    if (rootNode != null && rootNode.HasChildNodes)
    //    {
    //        Dictionary<string, string> dicData = new Dictionary<string, string>();
    //        XmlNode dataNode = rootNode.FirstChild;
    //        string dataNodeName = dataNode.Name;
    //        foreach (XmlNode item in dataNode.ChildNodes)
    //        {
    //            dicData[item.Name] = item.InnerText;
    //        }
    //        var resultObject = new Dictionary<string, object>
    //            {
    //                { "Status", status },
    //                { "dicData", dicData }
    //            };
    //        JavaScriptSerializer jsonSerializer = new JavaScriptSerializer();
    //        json = jsonSerializer.Serialize(resultObject);
    //    }



    //    return json;
    //}
    #endregion
    /// <summary>
    /// OK
    /// </summary>
    /// <param name="result"></param>
    /// <returns></returns>
    public string GetSoapToJsonV1(string result)
    {
        //result = @"
        //<?xml version=""1.0"" encoding=""utf-8""?>
        //<soap:Envelope xmlns:soap=""http://www.w3.org/2003/05/soap-envelope""
        //  xmlns:xsi=""http://www.w3.org/2001/XMLSchema-instance"" xmlns:xsd=""http://www.w3.org/2001/XMLSchema"">
        //  <soap:Body>
        //    <GetEmployeeDataResponse xmlns=""http://tempuri.org/"">
        //      <GetEmployeeDataResult>
        //      </GetEmployeeDataResult>
        //    </GetEmployeeDataResponse>
        //  </soap:Body>
        //</soap:Envelope>";
        string json = string.Empty;
        XmlDocument doc = new XmlDocument();
        doc.LoadXml(result);

        XmlNamespaceManager nsManager = new XmlNamespaceManager(doc.NameTable);
        nsManager.AddNamespace("soap", "http://www.w3.org/2003/05/soap-envelope");
        XmlNode bodyNode = doc.SelectSingleNode("//soap:Body", nsManager);
        //nsManager.AddNamespace("temp", "http://tempuri.org/");

        if (bodyNode != null && bodyNode.HasChildNodes)
        {
            XmlNode responseNode = bodyNode.FirstChild;
            if (responseNode != null && responseNode.HasChildNodes)
            {
                XmlNode resultNode = responseNode.FirstChild;



                if (resultNode != null && resultNode.HasChildNodes)
                {
                    //DataResult
                    if (resultNode != null && resultNode.ChildNodes.Count >= 2)
                    {

                        string status = resultNode.ChildNodes[0].InnerText;//處理狀態
                        string detailXml = resultNode.ChildNodes[1].InnerText;//明細資料

                        //明細資料處理
                        XmlDocument docDetail = new XmlDocument();
                        docDetail.LoadXml(detailXml);

                        XmlNode rootNode = docDetail.DocumentElement;
                        if (rootNode != null && rootNode.HasChildNodes)
                        {
                            XmlNode detailNode = rootNode.FirstChild;
                            if (detailNode != null && detailNode.HasChildNodes)
                            {
                                string dataNodeName = detailNode.Name;

                                Dictionary<string, string> dicKeyValues = new Dictionary<string, string>();

                                foreach (XmlNode item in detailNode.ChildNodes)
                                {
                                    dicKeyValues[item.Name] = item.InnerText;
                                }
                                var resultObject = new Dictionary<string, object>
                                {
                                    { "Status", status },
                                    {dataNodeName,dicKeyValues}
                                };
                                json = JsonConvert.SerializeObject(resultObject);
                            }
                        }

                    }
                }



            }
        }

        return json;
    }


    public string GetSoapToJsonV2(string result)
    {
        string json = string.Empty;
        XmlDocument doc = new XmlDocument();
        doc.LoadXml(result);

        XmlNamespaceManager nsManager = new XmlNamespaceManager(doc.NameTable);
        nsManager.AddNamespace("soap", "http://www.w3.org/2003/05/soap-envelope");
        XmlNode bodyNode = doc.SelectSingleNode("//soap:Body", nsManager);
        //nsManager.AddNamespace("temp", "http://tempuri.org/");

        if (bodyNode != null && bodyNode.HasChildNodes)
        {
            XmlNode responseNode = bodyNode.FirstChild;
            if (responseNode != null && responseNode.HasChildNodes)
            {
                //主要解析資料區塊
                XmlNodeList resultNode = responseNode.ChildNodes;
                if (resultNode != null && resultNode.Count > 0)
                {
                    Dictionary<string, object> rootDic = new Dictionary<string, object>();

                    //XmlDocument docDic = new XmlDocument();
                    //docDic.LoadXml(responseNode.InnerText);
                    //XmlDocument docDic = new XmlDocument();
                    //docDic.LoadXml(doc.DocumentElement.LastChild.ToString());

                    getKeyValueList(doc.DocumentElement, rootDic);

                    //foreach (XmlNode item in resultNode)
                    //{
                    //    XmlNode xmlNode = item.FirstChild;

                    //}
                    json = JsonConvert.SerializeObject(rootDic);
                    #region bak
                    ////DataResult
                    //if (resultNode != null && resultNode.ChildNodes.Count >= 2)
                    //{

                    //    string status = resultNode.ChildNodes[0].InnerText;//處理狀態
                    //    string detailXml = resultNode.ChildNodes[1].InnerText;//明細資料

                    //    //明細資料處理
                    //    XmlDocument docDetail = new XmlDocument();
                    //    docDetail.LoadXml(detailXml);

                    //    XmlNode rootNode = docDetail.DocumentElement;
                    //    if (rootNode != null && rootNode.HasChildNodes)
                    //    {
                    //        XmlNode detailNode = rootNode.FirstChild;
                    //        if (detailNode != null && detailNode.HasChildNodes)
                    //        {
                    //            string dataNodeName = detailNode.Name;

                    //            Dictionary<string, string> dicKeyValues = new Dictionary<string, string>();

                    //            foreach (XmlNode item in detailNode.ChildNodes)
                    //            {
                    //                dicKeyValues[item.Name] = item.InnerText;
                    //            }
                    //            var resultObject = new Dictionary<string, object>
                    //            {
                    //                { "Status", status },
                    //                {dataNodeName,dicKeyValues}
                    //            };
                    //            json = JsonConvert.SerializeObject(resultObject);
                    //        }
                    //    }

                    //}
                    #endregion

                }
                //主要解析資料區塊 End



            }
        }

        return json;
    }

    public string GetSoapToJsonV3(string result)
    {
        string json = string.Empty;
        XmlDocument doc = new XmlDocument();
        doc.LoadXml(result);

        XmlNamespaceManager nsManager = new XmlNamespaceManager(doc.NameTable);
        nsManager.AddNamespace("soap", "http://www.w3.org/2003/05/soap-envelope");
        XmlNode bodyNode = doc.SelectSingleNode("//soap:Body", nsManager);
        //nsManager.AddNamespace("temp", "http://tempuri.org/");

        //XmlNode bodyNode = doc.FirstChild;
        if (bodyNode != null && bodyNode.HasChildNodes)
        {
            XmlNode responseNode = bodyNode.FirstChild;
            if (responseNode != null && responseNode.HasChildNodes)
            {
                //主要解析資料區塊
                Dictionary<string, object> rootDic = new Dictionary<string, object>();
                ParseNode(responseNode, rootDic);
                json = JsonConvert.SerializeObject(responseNode.InnerText);
                json = JsonConvert.SerializeObject(rootDic);
                //主要解析資料區塊 End
            }
        }

        return json;
    }

    //soap 1.2
    public string GetSoapToJsonV4(string result, string methodname)
    {
        string json = string.Empty;
        XmlDocument doc = new XmlDocument();
        doc.LoadXml(result);

        XmlNamespaceManager nsManager = new XmlNamespaceManager(doc.NameTable);
        nsManager.AddNamespace("soap", "http://schemas.xmlsoap.org/soap/envelope/");//soap 1.1
        nsManager.AddNamespace("soap", "http://www.w3.org/2003/05/soap-envelope");//soap 1.2
        XmlNode bodyNode = doc.SelectSingleNode("//soap:Body", nsManager);
        //nsManager.AddNamespace("temp", "http://tempuri.org/");

        if (bodyNode != null && bodyNode.HasChildNodes)
        {
            XmlNode responseNode = bodyNode.FirstChild;
            if (responseNode != null && responseNode.HasChildNodes)
            {
                //主要解析資料區塊
                Dictionary<string, object> rootDic = new Dictionary<string, object>();
                ParseNode(responseNode, rootDic);
                json = JsonConvert.SerializeObject(responseNode.InnerText);
                json = JsonConvert.SerializeObject(rootDic);
                //主要解析資料區塊 End
            }
        }

        return json;
    }

    //解析SOAP 接收資料有多筆
    public void getKeyValueList(XmlNode xml, Dictionary<string, object> resultDic)
    {

        foreach (XmlNode node in xml.ChildNodes)
        {
            if (node.HasChildNodes && node.FirstChild.NodeType == XmlNodeType.Element)
            {
                Dictionary<string, object> dicChild = new Dictionary<string, object>();
                getKeyValueList(node, dicChild);
                resultDic[node.Name] = dicChild;
            }
            else if (node.HasChildNodes && node.FirstChild.NodeType == XmlNodeType.Text)
            {
                string decodedInnerText = System.Net.WebUtility.HtmlDecode(node.InnerText);
                if (IsXml(decodedInnerText))
                {
                    XmlDocument innerDoc = new XmlDocument();
                    innerDoc.LoadXml(decodedInnerText);
                    var innerDictionary = new Dictionary<string, object>();
                    ParseNode(innerDoc.DocumentElement, innerDictionary);
                    resultDic[node.Name] = innerDictionary;
                }
                else
                {
                    resultDic[node.Name] = decodedInnerText;
                }
            }
            else
            {
                resultDic[node.Name] = node.InnerText; ;
            }
        }

    }
    //解析SOAP 接收資料-確認可以使用
    static void ParseNode(XmlNode node, Dictionary<string, object> dictionary)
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

    private static string SerializeToXml(object obj)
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


    //[XmlRoot("GetEmployeeData", Namespace = "http://tempuri.org/")]
    //public class GetEmployeeData
    //{
    //    [XmlElement("pEmployeeCode")]
    //    public string pEmployeeCode { get; set; }
    //}



    #region      testv1

    //[XmlRoot(ElementName = "Envelope", Namespace = "http://www.w3.org/2003/05/soap-envelope")]
    //public class Envelope
    //{
    //    [XmlElement(ElementName = "Body")]
    //    public Body Body { get; set; }
    //}

    //public class Body
    //{
    //    [XmlElement(ElementName = "GetEmployeeDataResponse", Namespace = "http://tempuri.org/")]
    //    public GetEmployeeDataResponse GetEmployeeDataResponse { get; set; }
    //}

    //public class GetEmployeeDataResponse
    //{
    //    [XmlElement(ElementName = "GetEmployeeDataResult")]
    //    public GetEmployeeDataResult GetEmployeeDataResult { get; set; }
    //}

    //public class GetEmployeeDataResult
    //{
    //    [XmlElement(ElementName = "string")]
    //    public string[] Strings { get; set; }
    //}

    //public class Root
    //{
    //    [XmlElement(ElementName = "EmployeeData")]
    //    public EmployeeData EmployeeData { get; set; }
    //}

    //public class EmployeeData
    //{
    //    //[XmlElement(ElementName = "EmployeeId")]
    //    public string EmployeeId { get; set; }
    //    public string EmployeeCode { get; set; }
    //    public string AgentId { get; set; }
    //    public string AgentCode { get; set; }
    //    public string AgentName { get; set; }
    //}




    #endregion























}