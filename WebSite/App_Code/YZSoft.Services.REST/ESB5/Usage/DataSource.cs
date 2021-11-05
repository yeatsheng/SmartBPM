using System;
using System.Web;
using System.Collections.Generic;
using System.Text;
using System.Web.Configuration;
using Newtonsoft.Json;
using Newtonsoft.Json.Linq;
using BPM;
using BPM.Client;
using BPM.Client.Security;
using BPM.Client.Data.Common;
using BPM.Data.Common;
using YZSoft.ESB.Model;
using YZSoft.ESB;
using YZSoft.ESB.Visit;
using System.Data;

namespace YZSoft.Services.REST.ESB5.Usage
{
    public class DataSourceHandler : YZServiceHandler
    {
        public virtual BPMObjectNameCollection GetObjects(HttpContext context)
        {
            YZRequest request = new YZRequest(context);

            BPMObjectNameCollection rv = new BPMObjectNameCollection();
            SourceInfoCollection list = SourceInfoManager.GetSourceList();
            foreach (var item in list.ToArray())
            {
                rv.Add(string.Format("{0}:{1}", item.sourceType.ToString(), item.sourceName));
            }
            return rv;
        }
    }
}