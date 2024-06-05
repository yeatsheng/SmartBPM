using BPM.Client;
using Newtonsoft.Json;
using NPOI.SS.Formula.Atp;
using NPOI.SS.Formula.Functions;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Caching;
using System.Web.UI.Design.WebControls;
using System.Windows.Forms;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;
using Topco.Utility.Services.Models;

/// <summary>
/// FRM057Service 的摘要描述
/// </summary>
public class FRM057Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly CommonService _commonSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private const string FORM_ID = "057";
    public FRM057Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
        _commonSrv = new CommonService();
        _bpmClientSrv = new BPMClientService();
    }
    public IExecutionEngine GetExecutionEngineByCococde(string cocode)
    {
        //因T跟Z以外的考核資料都放在A公司TPDB
        if (cocode != "T" && cocode != "Z" )
        {
            cocode = "A";
        }
        return _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, cocode);
    }
    public IEnumerable<UserInfoModel> GetDirectLeaderInfo(string cocode, string empno)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            TAMService _tamSrv = new TAMService();
            return _tamSrv.GetUserProfiles(ee, cocode, empno);
        }
    }
    public bool GetPreviewAuthByEmpno(string year, string helf, string empno)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMDBConnString))
        {
            var sql = @"select * from topco.dbo.evaluation_undertaker where empno = @empno and status = 'Y'";
            var sqlParas = new
            {
                year = year,
                helf = helf,
                empno = empno
            };

            return ee.ExecuteDataTable(sql, sqlParas).Rows.Count > 0;
        }
    }
    public DataTable GetScoringItems(string year, string helf, string formRole)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sql = @"select * from FRM057_R2 where obj_year = @obj_year and obj_ver = @obj_ver and form_role = @form_role";
            var sqlParas = new
            {
                obj_year = year,
                obj_ver = helf,
                form_role = formRole
            };

            var dt = ee.ExecuteDataTable(sql, sqlParas);
            if (dt.Rows.Count == 0)
            {
                sql = @"select * from FRM057_R2 where obj_year = '*' and obj_ver = '*' and form_role = @form_role";
                dt = ee.ExecuteDataTable(sql, sqlParas);
            }
            return dt;
        }
    }
}