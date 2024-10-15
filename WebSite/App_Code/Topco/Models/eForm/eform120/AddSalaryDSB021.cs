using System;
using System.Collections.Generic;
using System.Xml.Serialization;

[XmlRoot("AddSalaryDSB021", Namespace = "http://tempuri.org/")]//"AddSalaryDSB021" 需與呼叫WebService的Function相同
public class AddSalaryDSB021//需與呼叫WebService的Function相同
{
    [XmlElement("pCocode")]
    public string pCocode { get; set; }
    [XmlElement("pEmpCode")]
    public string pEmpCode { get; set; }
    [XmlElement("pYM")]
    public string pYM { get; set; }
    [XmlElement("pKeyValue")]
    public string pKeyValue { get; set; }
}