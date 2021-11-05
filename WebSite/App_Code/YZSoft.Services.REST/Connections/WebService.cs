using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services.Description;

namespace YZSoft.Services.REST.Connections
{
    public class WebServiceHandler : YZServiceHandler
    {
        public List<object> GetServiceDescption(HttpContext context)
        {
            YZRequest request = new YZRequest(context);
            string wsdl = request.GetString("wsdl");

            YZUrlBuilder url = new YZUrlBuilder(wsdl);
            url.QueryString["wsdl"] = null;

            List<object> rv = new List<object>();
            using (System.Net.WebClient wc = new System.Net.WebClient())
            {
                using(System.IO.Stream stream = wc.OpenRead(url.ToString()))
                {
                    ServiceDescription wsdlDescription = ServiceDescription.Read(stream);
                    foreach (Service service in wsdlDescription.Services)
                    {
                        rv.Add(new
                        {
                            name = service.Name,
                            ports = this.SeriesPorts(service.Ports)
                        });
                    }
                }
            }

            return rv;
        }

        private List<object> SeriesPorts(PortCollection ports)
        {
            List<object> rv = new List<object>();
            foreach (Port port in ports)
            {
                SoapAddressBinding address = this.FindExtendions<SoapAddressBinding>(port);

                if (address != null) {
                    rv.Add(new
                    {
                        name = port.Name,
                        soapVersion = address is Soap12AddressBinding ? 12 : 11,
                        location = address.Location
                    });
                }
            }

            return rv;
        }

        private T FindExtendions<T>(Port port) where T:class
        {
            foreach(object ext in port.Extensions)
            {
                if (ext is T)
                    return ext as T;
            }

            return null;
        }
    }
}