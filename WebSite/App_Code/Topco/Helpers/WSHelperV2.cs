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
public class WSHelperV2
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    private readonly CommonService _commonSrv;
    private const string FORM_Name = "WebServiceHelper";
    public WSHelperV2(IDbService dbSrv)
    {
        //_dbSrv = dbSrv;
        _procSrv = new ProcessService();
        _logSrv = new LogService();
        _commonSrv = new CommonService();
    }
    public WSHelperV2()
    {
        //_dbSrv = dbSrv;
        _procSrv = new ProcessService();
        _logSrv = new LogService();
        _commonSrv = new CommonService();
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
    #endregion


    #region WebService Response 解析
    /// <summary>
    /// WebService Response 解析轉Json
    /// SOAP 1.1 版
    /// </summary>
    /// <param name="result"></param>
    /// <param name="methodname"></param>
    /// <returns></returns>
    public bool ParseSOAPToJsonV11(string result, out string json)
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
                        //主要解析資料區塊 End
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
    public bool ParseSOAPToJsonV12(string result, out string json)
    {
        bool type = false;
        json = string.Empty;
        try
        {
            result = @"<?xml version=""1.0"" encoding=""utf-8""?>
<soap:Envelope xmlns:soap=""http://www.w3.org/2003/05/soap-envelope""
    xmlns:xsi=""http://www.w3.org/2001/XMLSchema-instance""
    xmlns:xsd=""http://www.w3.org/2001/XMLSchema"">
    <soap:Body>
        <GetEmployeeDataResponse xmlns=""http://tempuri.org/"">
            <GetEmployeeDataResult>
                <string>Y</string>
                <string>&lt;Root&gt;
                    &lt;EmployeeData&gt;
                    &lt;EmployeeId&gt;7188dc3f-30c7-4130-810c-9eeeec420b7d&lt;/EmployeeId&gt;
                    &lt;EmployeeCode&gt;04930&lt;/EmployeeCode&gt;
                    &lt;EmployeeName&gt;陳藝中&lt;/EmployeeName&gt;
                    &lt;AgentId&gt;7d0613b0-a5a8-4afa-83da-ac8a153173d3&lt;/AgentId&gt;
                    &lt;AgentCode&gt;04077&lt;/AgentCode&gt;
                    &lt;AgentName&gt;林羽&lt;/AgentName&gt;
                    &lt;DepartmentCode&gt;AXX00253&lt;/DepartmentCode&gt;
                    &lt;DepartmentName&gt;專案系統部&lt;/DepartmentName&gt;
                    &lt;CorporationId&gt;86aabe22-f9a8-479c-8276-c33cb071dcd1&lt;/CorporationId&gt;
                    &lt;CorporationCode&gt;AXX&lt;/CorporationCode&gt;
                    &lt;CorporationName&gt;崇越科技&lt;/CorporationName&gt;
                    &lt;EmploymentDate&gt;2023/05/02&lt;/EmploymentDate&gt;
                    &lt;SeniorityBeginDate&gt;2023/05/02&lt;/SeniorityBeginDate&gt;
                    &lt;JobCode&gt;045&lt;/JobCode&gt;
                    &lt;JobTitle&gt;工程師&lt;/JobTitle&gt;
                    &lt;CostTypeId&gt;10302728bfe8ceb2e41cf81285ec805bae1f0&lt;/CostTypeId&gt;
                    &lt;CostTypeName&gt;2:管理費用&lt;/CostTypeName&gt;
                    &lt;adm_rank&gt;9&lt;/adm_rank&gt;
                    &lt;EmployeeStateId&gt;EmployeeState2001&lt;/EmployeeStateId&gt;
                    &lt;EmployeeStateTypeId&gt;EmployeeStateType_002&lt;/EmployeeStateTypeId&gt;
                    &lt;Email&gt;astor.chen@topco-global.com&lt;/Email&gt;
                    &lt;VerificationCodeSendMode&gt;1&lt;/VerificationCodeSendMode&gt;
                    &lt;MobilePhone&gt;0918150590&lt;/MobilePhone&gt;
                    &lt;Grade&gt;03&lt;/Grade&gt;
                    &lt;IsSend&gt;false&lt;/IsSend&gt;
                    &lt;/EmployeeData&gt;
    &lt;EmployeeData&gt;
                    &lt;EmployeeId&gt;7188dc3f-30c7-4130-810c-9eeeec420b7d&lt;/EmployeeId&gt;
                    &lt;EmployeeCode&gt;04930&lt;/EmployeeCode&gt;
                    &lt;EmployeeName&gt;陳藝中&lt;/EmployeeName&gt;
                    &lt;AgentId&gt;7d0613b0-a5a8-4afa-83da-ac8a153173d3&lt;/AgentId&gt;
                    &lt;AgentCode&gt;04077&lt;/AgentCode&gt;
                    &lt;AgentName&gt;林羽&lt;/AgentName&gt;
                    &lt;DepartmentCode&gt;AXX00253&lt;/DepartmentCode&gt;
                    &lt;DepartmentName&gt;專案系統部&lt;/DepartmentName&gt;
                    &lt;CorporationId&gt;86aabe22-f9a8-479c-8276-c33cb071dcd1&lt;/CorporationId&gt;
                    &lt;CorporationCode&gt;AXX&lt;/CorporationCode&gt;
                    &lt;CorporationName&gt;崇越科技&lt;/CorporationName&gt;
                    &lt;EmploymentDate&gt;2023/05/02&lt;/EmploymentDate&gt;
                    &lt;SeniorityBeginDate&gt;2023/05/02&lt;/SeniorityBeginDate&gt;
                    &lt;JobCode&gt;045&lt;/JobCode&gt;
                    &lt;JobTitle&gt;工程師&lt;/JobTitle&gt;
                    &lt;CostTypeId&gt;10302728bfe8ceb2e41cf81285ec805bae1f0&lt;/CostTypeId&gt;
                    &lt;CostTypeName&gt;2:管理費用&lt;/CostTypeName&gt;
                    &lt;adm_rank&gt;9&lt;/adm_rank&gt;
                    &lt;EmployeeStateId&gt;EmployeeState2001&lt;/EmployeeStateId&gt;
                    &lt;EmployeeStateTypeId&gt;EmployeeStateType_002&lt;/EmployeeStateTypeId&gt;
                    &lt;Email&gt;astor.chen@topco-global.com&lt;/Email&gt;
                    &lt;VerificationCodeSendMode&gt;1&lt;/VerificationCodeSendMode&gt;
                    &lt;MobilePhone&gt;0918150590&lt;/MobilePhone&gt;
                    &lt;Grade&gt;03&lt;/Grade&gt;
                    &lt;IsSend&gt;false&lt;/IsSend&gt;
                    &lt;/EmployeeData&gt;
                    &lt;/Root&gt;</string>
            </GetEmployeeDataResult>
        </GetEmployeeDataResponse>
    </soap:Body>
</soap:Envelope>";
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
                        //主要解析資料區塊 End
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
            LogService logService = new LogService();
            logService.Log(LogLevel.Warning, string.Format("{0}{1}{2}", FORM_Name, "：", ex.ToString()));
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