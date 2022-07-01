using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;

public partial class YZSoft_forms_CommonUILibrary_UceFormApplyInfoHR : BaseUserControl
{
    private const string BindTable = "APP_EFORM_COMMON";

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
       
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        BindingControl();
        InitControlData();
    }

    private void BindingControl()
    {
        lblApplyEmpName.XDataBind = lblApplyEmpName.GetBPMBindingString(BindTable);
        hidApplyEmpNo.XDataBind = hidApplyEmpNo.GetBPMBindingString(BindTable);
        lblApplyEmpNo.XDataBind = lblApplyEmpNo.GetBPMBindingString(BindTable);
        lblFormInstID.XDataBind = lblFormInstID.GetBPMBindingString(BindTable);
        hidApplyDeptNO.XDataBind = hidApplyDeptNO.GetBPMBindingString(BindTable);
        lblApplyDeptName.XDataBind = lblApplyDeptName.GetBPMBindingString(BindTable);
        hidApplyDate.XDataBind = hidApplyDate.GetBPMBindingString(BindTable);
        hidHireDate.XDataBind = hidHireDate.GetBPMBindingString(BindTable);
        lblTitle.XDataBind = lblTitle.GetBPMBindingString(BindTable);
        hidDclass.XDataBind = hidDclass.GetBPMBindingString(BindTable);
        hidCoCode.XDataBind = hidCoCode.GetBPMBindingString(BindTable);
        ddlPriority.XDataBind = ddlPriority.GetBPMBindingString(BindTable);
        hidTaskID.XDataBind = hidTaskID.GetBPMBindingString(BindTable);
        hidDestinationUser.XDataBind = hidDestinationUser.GetBPMBindingString(BindTable);
        hidBPstation.XDataBind = hidBPstation.GetBPMBindingString(BindTable);

        hidSUser.XDataBind = hidSUser.GetBPMBindingString(BindTable);
        hidSUserName.XDataBind = hidSUserName.GetBPMBindingString(BindTable);
        hidXUser.XDataBind = hidXUser.GetBPMBindingString(BindTable);
        hidXUserName.XDataBind = hidXUserName.GetBPMBindingString(BindTable);
    }

    private void InitControlData()
    {
        var userInfo = LoginUser;
        var applyDate = DateTime.Now;
        lblApplyEmpNo.Text = userInfo.UserID;
        lblApplyEmpName.Text = userInfo.UserName;
        hidApplyEmpNo.Text = userInfo.UserID;
        lblApplyDate.Text = applyDate.FormatString();
        hidApplyDate.Text = applyDate.ToString();
        hidApplyDeptNO.Text = userInfo.UserDeptNo;
        lblApplyDeptName.Text = userInfo.UserDeptName;
        lblHireDate.Text = userInfo.HireDate.ToDatetime().FormatString();
        lblTitle.Text = userInfo.UserDutyScript;
        lblEStatus.Text = userInfo.EstatusName;
        lblDclass.Text = userInfo.DclassName;
        hidDclass.Text = userInfo.Dclass;
        lblGrpHireDate.Text = userInfo.GHireDate;
        lblGrpWorkYears.Text = userInfo.WorkYears;
        hidCoCode.Text = userInfo.CoCode;

        hidSUser.Text = userInfo.UserID;
        hidSUserName.Text = userInfo.UserName;
        hidXUser.Text = userInfo.UserID;
        hidXUserName.Text = userInfo.UserName;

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
                lblGrpWorkYears_Title.Visible = lblGrpWorkYears.Visible = lblGrpWorkYearsRemark.Visible = false;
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

    }
}