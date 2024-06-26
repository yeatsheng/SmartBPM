using System.Collections.Generic;

public class AtcProductResult
{
     
    public string q { get; set; }
    public string limit { get; set; }
    public string start { get; set; }
    public string searchFields { get; set; }
    public string cacheName { get; set; }
    public string CoCode { get; set; } 
    public string CurrentPage { get; set; } 
    public string PageSize { get; set; }
    public List<AtcProduct> AtcProduct { get; set; }

}