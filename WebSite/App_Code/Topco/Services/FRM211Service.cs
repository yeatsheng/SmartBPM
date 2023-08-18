using BPM.Client;
using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Data;
using System.Linq;
using System.Runtime.Remoting.Messaging;
using System.Threading.Tasks;
using System.Web;
using System.Windows.Forms;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;


/// <summary>
/// FRM211Service 的摘要描述
/// </summary>
public class FRM211Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private const string FORM_ID = "211";

    public FRM211Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
    }
    public DataTable GetCheckItemsByTaskID(string taskId)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = "select distinct devicename from frm211_d1 where taskid = @taskid";
            var sqlParas = new
            {
                taskid = taskId
            };

            return ee.ExecuteDataTable(sql, sqlParas);
        }
    }
    public IEnumerable<FRM211_R2> GetReceiver(string customername, string type)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = "select Contact + ' ' + ContactMail as Contact, ContactMail from FRM211_R2 where customername = @customername and type = @type ";
            var sqlParas = new
            {
                customername = customername,
                type = type
            };
            return ee.Query<FRM211_R2>(sql, sqlParas);
        }
    }
    public bool InsertIntoMailTodo(Form211Data formData)
    {
        try
        {
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
            {
                var sql = @"merge into FRM211_D2 t 
using (select @taskid as taskid, @type as type) s on t.taskid = s.taskid and t.type = s.type 
when matched then update set t.xuser = @xuser, t.xdatetime = GETDATE() 
when not matched then insert values (@taskid, @customer, @receiver, @ccreceiver, @type, @subject, 'N', @xuser, GETDATE());";
                var sqlParas = new
                {
                    taskid = formData.APP_EFORM_COMMON.TaskID,
                    customer = formData.FRM211.Customer,
                    receiver = formData.FRM211.ReceiverEnviMail,
                    ccreceiver = "",
                    type = "0",
                    subject = "崇越科技：消防系統完工暨檢查結果報告",
                    xuser = formData.APP_EFORM_COMMON.XUser
                };
                ee.Execute(sql, sqlParas);

                sqlParas = new
                {
                    taskid = formData.APP_EFORM_COMMON.TaskID,
                    customer = formData.FRM211.Customer,
                    receiver = formData.FRM211.ReceiverProjMail,
                    ccreceiver = "",
                    type = "1",
                    subject = "崇越科技：消防系統完工暨檢查結果報告",
                    xuser = formData.APP_EFORM_COMMON.XUser
                };
                ee.Execute(sql, sqlParas);
            }
            return true;
        }
        catch (Exception ex)
        {
            return false;
        }
    }
    public string GetAllUsersInStationA(Form211Data formData)
    {
        var bpChainId = "supers-6";
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
}