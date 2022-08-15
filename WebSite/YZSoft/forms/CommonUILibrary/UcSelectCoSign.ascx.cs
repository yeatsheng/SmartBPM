using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Topco.DAL.Services.DB;

public partial class YZSoft_forms_CommonUILibrary_UcSelectCoSign : BaseUserControl
{
    public bool ReadOnly { get; set; }
    public string TitleName { get; set; }
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.ClientScript.IsClientScriptIncludeRegistered(this.Page.GetType(), "SelectCoSign")) // 嵌入js
        {
            Page.ClientScript.RegisterClientScriptInclude(this.Page.GetType(), "SelectCoSign", "../../scripts/eForm/CommonUILibrary/SelectCoSign.min.js?20220613");
        }

        TitleName = TitleName ?? PageLangs.Get("EForm_CoSign", "會簽人員");
        txtFilter.Attributes.Add("placeholder", PageLangs.Get("ucselectcosign_placeholder", "請輸入查詢的員工資料"));

        if (ReadOnly)
        {
            macCoSign.ReadOnly = ReadOnly;
            //btnShowModal.Visible = false;
            pHint.Visible = false;
            macCoSign.Visible = false;
            macCoSign.Width = Unit.Parse(Convert.ToString(macCoSign.Width.Value + 20));
            return;
        }

        macCoSign.DataSource = GetCoSigns(LoginUser.CoCode);
        macCoSign.OnClientValueChanged = "onChange";

        lbSource.DataSource = GetSelectFilterData(LoginUser.CoCode);
        lbSource.DataBind();
    }

    private DataTable GetCoSigns(string cocode)
    {
        var settings = GetSettingData(cocode);
        var excludeEmpnos = settings.Select(x => string.Format("'{0}'", x.EmpNoExclude)).ToList();
        var includeEmpnos = settings.Select(x => string.Format("'{0}'", x.EmpNoInclude)).ToList();
        var excludeSQL = excludeEmpnos.Any() ? string.Format("where empno not in ({0})", string.Join(",", excludeEmpnos)) : "where 1=1";
        var includeSQL = includeEmpnos.Any() ? string.Format("where empno in ({0})", string.Join(",", includeEmpnos)) : "where 1<>1";
        var sql = string.Format(@"
            select *
            from (
                with base as (
                    select distinct empno,empnamec,empnamee
                    from dcd003$master a
                    inner join dcd001$master b on a.cocode=b.cocode
                    where a.cocode not in ('C') and b.eip_active='Y' and a.quitdate is null and a.estatus in ('1','2')
                )
                select * from base e {0}
                union 
                select * from base c {1}
            ) t
            order by empno
        ", excludeSQL, includeSQL);

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            return ee.ExecuteDataTable(sql);
        }
    }

    private DataTable GetSelectFilterData(string cocode)
    {
        var sql = @"
            select A.deptno||' '||B.deptabbv||' '||A.empno||' '||A.empnamec empdata, A.empno, A.empnamec,A.cocode,A.deptno
            from dcd003$master A,dcd002$master B
            where A.cocode=B.cocode and A.deptno=B.deptno and A.quitdate is null and A.estatus in ('1','2')
            and A.cocode=:cocode
            order by cocode,deptno,empno
        ";
        var sqlParams = new
        {
            cocode = cocode
        };

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            return ee.ExecuteDataTable(sql, sqlParams);
        }
    }

    private IEnumerable<CoSignSettingModel> GetSettingData(string cocode)
    {
        var sql = @"
            select EmpNoExclude,EmpNoInclude 
            from APP_COSIGN
            where (StartDateTime is null or StartDateTime <= convert(datetime,convert(varchar,GETDATE(),112)))
             and (StopDateTime is null or StopDateTime >= convert(datetime,convert(varchar,GETDATE(),112)))
             and ISNULL(cocode,@cocode) = @cocode
        ";
        var sqlParams = new { cocode = cocode };

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.SYSDBConnString))
        {
            return ee.Query<CoSignSettingModel>(sql, sqlParams);
        }
    }
}