using System;
using System.Collections.Generic;
using System.Xml.Serialization;

[XmlRoot("AddSalaryVarItem", Namespace = "http://tempuri.org/")]
public class AddSalaryVarItem
{
    //[XmlElement("pCocode")]
    public string pCocode { get; set; }
    //[XmlElement("pEmpCode")]
    public string pEmpCode { get; set; }
    //[XmlElement("pYM")]
    public string pYM { get; set; }
    //[XmlElement("pDoc_type")]
    public string pDoc_type { get; set; }
    //[XmlElement("pDpc_no")]
    public string pDpc_no { get; set; }
    //[XmlElement("pKeyValue")]
    public string pKeyValue { get; set; }
}