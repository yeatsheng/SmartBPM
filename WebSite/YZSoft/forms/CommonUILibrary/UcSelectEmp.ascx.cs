using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Topco.DAL.Services.DB;
using Topco.Utility.Services;
using Topco.WebUserControls.AutoComplete;

public partial class YZSoft_forms_CommonUILibrary_UcSelectEmp : System.Web.UI.UserControl
{
    private readonly BaseUserControl BaseUC;
    public string CoCode { get; set; }
    public bool IsShowQuitEmp { get; set; }
    public bool IsShowVirtualEmp { get; set; }
    public string ValueField { get; set; }
    public string TextField { get; set; }
    public string SearchField { get; set; }
    public string XDataBindText { get; set; }
    public string XDataBindValue { get; set; }
    public bool AutoPostBack { get; set; }
    public string OnClientSelectedValueChanged { get; set; }
    public event EventHandler SelectedValueChanged
    {
        add
        {
            atcEmp.SelectedValueChanged += value;
        }
        remove
        {
            atcEmp.SelectedValueChanged -= value;
        }
    }
    public string Value { get { return atcEmp.Value; } }
    public string Text { get { return atcEmp.Text; } }
    public string SelectedDeptabbv { get { return Convert.ToString(atcEmp.SelectedRow["deptabbv"]); } }
    public string SelectedDeptNo { get { return Convert.ToString(atcEmp.SelectedRow["deptno"]); } }
    public string SelectedDutyscript { get { return Convert.ToString(atcEmp.SelectedRow["dutyscript"]); } }
    public string SelectedDclass { get { return Convert.ToString(atcEmp.SelectedRow["Dclass"]); } }
    public string SelectedHiredate { get { return Convert.ToString(atcEmp.SelectedRow["hiredate"]); } }
    public string SelectedCoCode { get { return Convert.ToString(atcEmp.SelectedRow["cocode"]); } }

    public YZSoft_forms_CommonUILibrary_UcSelectEmp()
    {
        BaseUC = new BaseUserControl(Context);
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        atcEmp.AutoPostBack = AutoPostBack;
        atcEmp.XDataBindText = XDataBindText;
        atcEmp.XDataBindValue = XDataBindValue;
        atcEmp.TextField = TextField ?? "empnamec";
        atcEmp.ValueField = ValueField ?? "empno";
        atcEmp.SearchField = SearchField ?? "empno,empnamec,deptabbv";
        atcEmp.OnClientSelectedValueChanged = OnClientSelectedValueChanged ?? string.Empty;
        atcEmp.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empno", Title = BaseUC.PageLangs.Get("empno", "員工編號"), Width = 150 });
        atcEmp.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empnamec", Title = BaseUC.PageLangs.Get("empnamec", "員工姓名"), Width = 150 });
        atcEmp.Columns.Add(new AutoCompleteColumn { BaseFieldName = "deptabbv", Title = BaseUC.PageLangs.Get("deptabbv", "部門名稱"), Width = 150 });
        
        var vitrualFilter = IsShowVirtualEmp ? string.Empty : "and a.estatus<>'3'";
        var quitFilter = IsShowQuitEmp ? string.Empty : "and quitdate is null";
        var sql = string.Format(@"
            with m3 as (
            select cocode, empno,deptno, empnamec,empnamee,quitdate,dclass,DUTYSCRIPT,hiredate
            from dcd003$master  a
            where  a.cocode=:cocode and (a.empno not like '?%' and a.empno ! = '*' and a.empno not like '#%' and a.empno not like '@%')
            {0} {1}
            )
            select distinct a.cocode, a.empno, a.empnamec,a.empnamee, b.g_deptno, b.deptno, b.deptabbv,quitdate,dclass,DUTYSCRIPT, TO_CHAR(TO_DATE(hiredate,'yyyymmdd'),'yyyy/mm/dd') hiredate
            from m3  a
            inner join dcd002$master b on a.cocode=b.cocode and a.deptno = b.deptno
            order by cocode,empno
        ", vitrualFilter, quitFilter);
        var sqlParams = new
        {
            cocode = CoCode ?? BaseUC.LoginUser.CoCode
        };

        using (var _ee = BaseUC._dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            atcEmp.DataSource = _ee.ExecuteDataTable(sql, sqlParams);
        }
    }
}