<%@ WebHandler Language="C#" Class="Shared" %>

using System;
using System.Web;
using System.Linq;
using System.Collections.Generic;
using Newtonsoft.Json;
using Newtonsoft.Json.Linq;

public class Shared : YZServiceHandler
{
    private readonly SharedService _sharedSrv;
    private readonly ProcessService _procSrv;

    public Shared()
    {
        _sharedSrv = new SharedService();
        _procSrv = new ProcessService();
    }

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
    /// <summary>
    /// 取得會簽人員資訊
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public object GetCoSigns(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var data = yzReq.GetFromPostData<CoSignPostModel>();
        var result = new SelectCoSignService().GetCoSigns(data.formCocode, data.userids);

        return result;
    }
    /// <summary>
    /// 刪除表單
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public object DeleteForm(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var data = yzReq.GetFromPostData<HandleFormModel>();

        using (var conn = _bpmClientSrv.GetConnection())
        {
            if (data.taskid.HasValue)
            {
                _bpmClientSrv.HandleTask(conn, data.taskid.Value, Topco.Utility.Services.TaskAction.Delete);
            }

            if (!string.IsNullOrEmpty(data.dfaftid))
            {
                _bpmClientSrv.DeleteDraft(conn, data.dfaftid);
            }
        }
        return null;
    }
    /// <summary>
    /// 設定關卡補充資訊
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public object SetExtraStepInfo(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var data = yzReq.GetFromPostData<ExtraStepDataModel>();

        _sharedSrv.SetExtraStepInfo(data);

        return null;
    }

    public object OrderEmp(HttpContext context)
    {
        try
        {
            var yzReq = new YZRequest(context);
            var data = yzReq.GetFromPostData<OrderEmpModel>();
            var consignData = data.empnos.Split(';').Select(x => new APP_EFORM_COSIGN
            {
                CosignUser = x
            });

            data.empnos = _procSrv.GetBPCoSignAllUsers(consignData);
            return data;
        }
        catch (Exception ex)
        {
            var errMsg = string.Empty;
            _logSrv.Log(Topco.Utility.Services.LogLevel.Information, ex, errMsg);
            throw ex;
        }
    }

}

class CoSignPostModel
{
    public string formCocode { get; set; }
    public List<string> userids { get; set; }
}

class HandleFormModel
{
    public int? taskid { get; set; }
    public string dfaftid { get; set; }
}

class OrderEmpModel
{
    public string empnos { get; set; }
}