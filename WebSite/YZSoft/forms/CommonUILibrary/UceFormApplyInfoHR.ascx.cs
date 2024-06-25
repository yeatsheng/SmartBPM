using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;

public partial class YZSoft_forms_CommonUILibrary_UceFormApplyInfoHR : BaseUserControl
{
    private const string BindTable = "APP_EFORM_COMMON";
    private readonly BPMService _bpmSrv;

    public string MultipleDeptInfos { get; set; }

    public bool ReadOnly { get; set; }
    public string Width { get; set; }
    /// <summary>
    /// 顯示樣式
    /// 預設(空值): 不顯示工號、到職日期、職稱、職務類別、職等
    /// A: 顯示工號、到職日期、職稱、職務類別、職等
    /// B: 顯示工號、到職日期、職稱、職務類別
    /// C: 顯示工號、到職日期、職稱
    /// D: 顯示工號
    /// </summary>
    public string DisplayStyle { get; set; }

    public YZSoft_forms_CommonUILibrary_UceFormApplyInfoHR()
    {
        _bpmSrv = new BPMService();
    }

    /// <summary>
    /// 部門切換的JS事件
    /// </summary>
    public string OnClientDeptChange { get; set; }

    /// <summary>
    /// 指定申請人名稱
    /// </summary>
    public string ApplyEmpName { get; set; }
    /// <summary>
    /// 指定申請人工號
    /// </summary>
    public string ApplyEmpNo { get; set; }
    /// <summary>
    /// 指定申請部門名稱
    /// </summary>
    public string ApplyDeptName { get; set; }
    /// <summary>
    /// 服務公司別相關提示訊息
    /// </summary>
    public string HintByPracticeCoCodeMsg { get; set; }
    /// <summary>
    /// 是否依照服務部門顯示相關資訊
    /// </summary>
    public bool IsShowPracticeDept
    {
        get
        {
            if (!FormSetting.IsShowPracticeDept) return false;

            if (string.IsNullOrEmpty(LoginUser.UserSOPRole) || string.IsNullOrEmpty(LoginUser.Practice_Coabbv)) return false;

            return true;
        }
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        _logSrv.Log(LogLevel.Information, string.Format("開始 Page_Load:{0} {1}", ControlName, tid));
        BindingControl();
        InitControlData();
        RegisterClientScript();
        _logSrv.Log(LogLevel.Information, string.Format("結束 Page_Load:{0} {1}", ControlName, tid));
    }

    private void BindingControl()
    {
        lblApplyEmpName.XDataBind = lblApplyEmpName.GetBPMBindingString(BindTable);
        hidApplyEmpNo.XDataBind = hidApplyEmpNo.GetBPMBindingString(BindTable);
        lblApplyEmpNo.XDataBind = lblApplyEmpNo.GetBPMBindingString(BindTable);
        lblFormInstID.XDataBind = lblFormInstID.GetBPMBindingString(BindTable);
        hidApplyDeptNO.XDataBind = hidApplyDeptNO.GetBPMBindingString(BindTable);
        ddlApplyDeptNO.XDataBind = ddlApplyDeptNO.GetBPMBindingString(BindTable);
        lblApplyDeptName.XDataBind = lblApplyDeptName.GetBPMBindingString(BindTable);
        hidApplyDeptName.XDataBind = hidApplyDeptName.GetBPMBindingString(BindTable);
        hidApplyDate.XDataBind = hidApplyDate.GetBPMBindingString(BindTable);
        hidHireDate.XDataBind = hidHireDate.GetBPMBindingString(BindTable);
        lblTitle.XDataBind = lblTitle.GetBPMBindingString(BindTable);
        hidDclass.XDataBind = hidDclass.GetBPMBindingString(BindTable);
        hidCoCode.XDataBind = hidCoCode.GetBPMBindingString(BindTable);
        ddlPriority.XDataBind = ddlPriority.GetBPMBindingString(BindTable);
        hidTaskID.XDataBind = hidTaskID.GetBPMBindingString(BindTable);
        lblWorkYears.XDataBind = lblWorkYears.GetBPMBindingString(BindTable);
        hidGHireDate.XDataBind = hidGHireDate.GetBPMBindingString(BindTable);

        hidSUser.XDataBind = hidSUser.GetBPMBindingString(BindTable);
        hidSUserName.XDataBind = hidSUserName.GetBPMBindingString(BindTable);
        hidXUser.XDataBind = hidXUser.GetBPMBindingString(BindTable);
        hidXUserName.XDataBind = hidXUserName.GetBPMBindingString(BindTable);

        lblEStatusName.XDataBind = lblEStatusName.GetBPMBindingString(BindTable);
        hidEStatus.XDataBind = hidEStatus.GetBPMBindingString(BindTable);
        hidCoAbbv.XDataBind = hidCoAbbv.GetBPMBindingString(BindTable);

        hidHireDate.HiddenExpress = string.Format("javascript('setHireDate',{0})", hidHireDate.XDataBind);
        hidApplyDate.HiddenExpress = string.Format("javascript('setApplyDate',{0})", hidApplyDate.XDataBind);
        hidDclass.HiddenExpress = string.Format("javascript('setDclass',{0})", hidDclass.XDataBind);
        hidGHireDate.HiddenExpress = string.Format("javascript('setGHireDate',{0})", hidGHireDate.XDataBind);

        ddlPriority.Items.Add(new ListItem(PageLangs.Get("EForm_Priority_0", "一般"), "0"));
        ddlPriority.Items.Add(new ListItem(PageLangs.Get("EForm_Priority_1", "緊急"), "1"));
    }

    private void InitControlData()
    {
        var userInfo = LoginUser;
        var applyDate = DateTime.Now;

        if (!ReadOnly)
        {
            lblApplyEmpNo.Text = ApplyEmpNo ?? userInfo.UserID;
            lblApplyEmpName.Text = ApplyEmpName ?? userInfo.UserName;
            lblApplyDate.Text = applyDate.FormatString();
            hidApplyEmpNo.Text = userInfo.UserID;
            hidApplyDate.Text = applyDate.ToString();
            hidApplyDeptNO.Text = userInfo.UserDeptNo;
            lblApplyDeptName.Text = ApplyDeptName ?? (IsShowPracticeDept ? userInfo.Practice_Deptabbv : userInfo.UserDeptName);

            if (!string.IsNullOrEmpty(userInfo.Practice_Coabbv)) lblApplyDeptName.Text = string.Format("{0}({1})", lblApplyDeptName.Text, userInfo.Practice_Coabbv);

            hidApplyDeptName.Text = lblApplyDeptName.Text;
            lblHireDate.Text = userInfo.HireDate.FormatString();

            try
            {
                hidHireDate.Text = userInfo.HireDate.ToDatetime().ToString();
            }
            catch (Exception)
            {

            }

            lblTitle.Text = userInfo.UserDutyScript;
            lblEStatusName.Text = userInfo.EstatusName;
            hidEStatus.Text = userInfo.Estatus;
            lblDclass.Text = userInfo.DclassName;
            hidDclass.Text = userInfo.Dclass;
            lblGHireDate.Text = userInfo.GHireDate;

            try
            {
                hidGHireDate.Text = userInfo.GHireDate.ToDatetime().ToString();
            }
            catch (Exception)
            {

            }

            lblWorkYears.Text = userInfo.WorkYears;
            hidCoCode.Text = userInfo.CoCode;

            hidSUser.Text = userInfo.UserID;
            hidSUserName.Text = userInfo.UserName;
            hidXUser.Text = userInfo.UserID;
            hidXUserName.Text = userInfo.UserName;
            hidCoAbbv.Text = userInfo.CoAbbv;

            lbPriority.Visible = false;

            #region 暫時先將申請部門切換處理關閉，後續待其他狀況時再做調整跟處理
            /* 
                var deptDic = new Dictionary<string, string>();
                if (_bpmSrv.HasMultipleDept(userInfo.CoCode, userInfo.UserID, out deptDic, IsShowPracticeDept))
                {
                    divSignleDept.Visible = false;
                    divMutipleDept.Visible = true;
                    foreach (var item in deptDic)
                    {
                        ddlApplyDeptNO.Items.Add(new ListItem
                        {
                            Text = item.Value,
                            Value = item.Key,
                            Selected = item.Key == userInfo.UserDeptNo
                        });
                    }
                    hidApplyDeptName.HiddenExpress = string.Format("javascript('setApplyDeptNO',{0})", ddlApplyDeptNO.XDataBind);
                    using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
                    {
                        var deptnos = deptDic.Select(x => x.Key).ToList();
                        var userInfos = _tamSrv.GetUserProfiles(ee, userInfo.CoCode, userInfo.UserID).Where(x => deptnos.Contains(x.UserDeptNo));
                        MultipleDeptInfos = YZJsonHelper.JsonSerializer(userInfos);
                    }
                }
                */
            #endregion
        }

        switch (DisplayStyle)
        {
            case "A":
                trEmpInfo4.Visible = false;
                break;
            case "B":
                lblDclass.Visible = lblDclass_Title.Visible = false;
                trEmpInfo4.Visible = false;
                break;
            case "C":
                trEmpInfo2.Visible = trEmpInfo4.Visible = false;
                break;
            case "D":
                trEmpInfo1.Visible = trEmpInfo2.Visible = trEmpInfo4.Visible = false;
                break;
            case "E":
                lblDclass.Visible = lblDclass_Title.Visible = false;
                trEmpInfo2.Visible = false;
                break;
            case "F":
                lblGrpWorkYears_Title.Visible = lblWorkYears.Visible = lblGrpWorkYearsRemark.Visible = lblYears.Visible = false;
                lblDclass.Visible = lblDclass_Title.Visible = false;
                trEmpInfo2.Visible = false;
                break;
            default:
                lblApplyEmpNo.Visible = lblApplyEmpNo_Left.Visible = lblApplyEmpNo_Right.Visible = false;
                hidApplyEmpNo.Visible = true;
                trEmpInfo1.Visible = trEmpInfo2.Visible = trEmpInfo4.Visible = false;
                break;
        }

        ddlPriority.Enabled = !ReadOnly;

        if (ReadOnly)
        {
            hidSUser.Visible = hidSUserName.Visible = false;
        }

        HintByPracticeCoCodeMsg = string.Format(PageLangs.Get("EForm005_Msg_ConfirmServiceCoCode", "表單公司別和您的服務公司別({0})不相同，請確認您要發起的表單公司別，謝謝！"), LoginUser.Practice_Coabbv);
    }

    private void RegisterClientScript()
    {
        var js = string.Empty;
        #region init js
        js += @"<script type=""text/javascript"">";
        js += "uceFormApplyInfoHR = {};";
        js += "TOPCO.FnsReady.push(function () {";
        js += string.Format("uceFormApplyInfoHR['HintByPracticeCoCode'] = '{0}';", HintByPracticeCoCodeMsg);
        js += string.Format("uceFormApplyInfoHR.$divPriority = $('#{0}');", ddlPriority.ClientID);
        js += string.Format("uceFormApplyInfoHR.$lbPriority = $('#{0}');", lbPriority.ClientID);
        js += string.Format("uceFormApplyInfoHR.$hidApplyDate = $('#{0} input');", hidApplyDate.ClientID);
        js += string.Format("uceFormApplyInfoHR.jsonMultipleDeptInfos = '{0}';", MultipleDeptInfos);
        js += string.Format("uceFormApplyInfoHR.IsHintByPracticeCoCode = '{0}';", FormSetting.IsHintByPracticeCoCode);
        js += string.Format("uceFormApplyInfoHR.$lblGHireDate = $('#{0} span');", lblGHireDate.ClientID);
        js += string.Format("uceFormApplyInfoHR.$lblTitle = $('#{0} span');", lblTitle.ClientID);
        js += string.Format("uceFormApplyInfoHR.$lblWorkYears = $('#{0}> span');", lblWorkYears.ClientID);
        js += string.Format("uceFormApplyInfoHR.$lblDclass = $('#{0} span');", lblDclass.ClientID);
        js += string.Format("uceFormApplyInfoHR.$lblEStatusName = $('#{0} span');", lblEStatusName.ClientID);
        js += string.Format("uceFormApplyInfoHR.$hidEStatus = $('#{0} input');", hidEStatus.ClientID);
        js += string.Format("uceFormApplyInfoHR.$ddlApplyDeptNO = $('#{0} select');", ddlApplyDeptNO.ClientID);
        js += string.Format("uceFormApplyInfoHR.$hidApplyDeptName = $('#{0} input');", hidApplyDeptName.ClientID);
        js += string.Format("uceFormApplyInfoHR.$hidDclass = $('#{0} input');", hidDclass.ClientID);
        if (!string.IsNullOrEmpty(OnClientDeptChange)) js += string.Format("uceFormApplyInfoHR.OnClientDeptChange = {0};", OnClientDeptChange);
        js += "});";
        js += "</script>";
        #endregion

        if (!Page.ClientScript.IsClientScriptIncludeRegistered(this.Page.GetType(), "YZSoft_forms_CommonUILibrary_UceFormApplyInfoHR_js_init"))
            Page.ClientScript.RegisterClientScriptBlock(this.GetType(), "YZSoft_forms_CommonUILibrary_UceFormApplyInfoHR_js_init", js);

        if (!Page.ClientScript.IsClientScriptIncludeRegistered(this.Page.GetType(), "YZSoft_forms_CommonUILibrary_UceFormApplyInfoHR_js"))
            Page.ClientScript.RegisterClientScriptInclude(this.Page.GetType(), "YZSoft_forms_CommonUILibrary_UceFormApplyInfoHR_js", "../../scripts/eForm/CommonUILibrary/uceFormApplyInfoHR.min.js?20240429001");
    }
}