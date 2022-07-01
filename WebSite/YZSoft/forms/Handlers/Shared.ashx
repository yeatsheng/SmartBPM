<%@ WebHandler Language="C#" Class="Shared" %>

using System;
using System.Web;
using System.Linq;
using Newtonsoft.Json;

public class Shared : YZServiceHandler
{
    /// <summary>
    /// 取得簽核腳色
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public object getBPRoleUser(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var cocode = yzReq.GetString("cocode", "A");
        var roleid = yzReq.GetString("roleid");
        var members = _bpmSrv.GetBPRoleUser(cocode, roleid);
        var data = members.Select(m => new
        {
            userId = m.UserAccount,
            userName = m.UserDisplayName
        });

        return JsonConvert.SerializeObject(data);
    }
}