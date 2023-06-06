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
}