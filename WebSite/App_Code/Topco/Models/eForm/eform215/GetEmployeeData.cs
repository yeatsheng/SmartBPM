using System;
using System.Collections.Generic;
using System.Xml.Serialization;

[XmlRoot("GetEmployeeData", Namespace = "http://tempuri.org/")]
public class GetEmployeeData
{
    [XmlElement("pEmployeeCode")]
    public string pEmployeeCode { get; set; }
}
