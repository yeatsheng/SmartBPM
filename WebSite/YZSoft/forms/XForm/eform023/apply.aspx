<%@ Page Language="C#" Inherits="BaseForm" %>

<%@ Register Assembly="XFormDesigner.Framework" Namespace="XFormDesigner.Framework.Web.UI" TagPrefix="aspxform" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormHeader.ascx" TagName="uceFormHeader" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApplyInfoHR.ascx" TagName="uceFormApplyInfoHR" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcFlowMetro.ascx" TagName="ucFlowMetro" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApply.ascx" TagName="uceFormApply" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/Loading.ascx" TagName="loading" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcSelectCoSign.ascx" TagName="ucSelectCoSign" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcUsereFormHistory.ascx" TagName="ucUsereFormHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormFileUpload.ascx" TagName="uceFormFileUpload" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormComment.ascx" TagName="uceFormComment" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceSignHistory.ascx" TagName="uceSignHistory" TagPrefix="uc3" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UCApproveType.ascx" TagName="ucApproveType" TagPrefix="uc3" %>

<script runat="server">
    //private string cocode;
    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM023";
        var srv = new FRM023Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform023_FormName", "印章制廢申請表");
        var bpStation = GetBPstation();
        var Cocode = LoginUser.CoCode;
        hidCocode.Value = Cocode;



        //ddlApplySeal.XDataBind = ddlApplySeal.GetBPMBindingString(masterTable);
        //ddlApplySealType.XDataBind = ddlApplySealType.GetBPMBindingString(masterTable);
        //hidApplySealName.XDataBind = hidApplySealName.GetBPMBindingString(masterTable);

        ddlApplySeal.XDataBind = ddlApplySeal.GetBPMBindingString(masterTable);
        hidApplySealName.XDataBind = hidApplySealName.GetBPMBindingString(masterTable);
        ddlApplyScript.XDataBind = ddlApplyScript.GetBPMBindingString(masterTable);
        hidApplyScriptName.XDataBind = hidApplyScriptName.GetBPMBindingString(masterTable);

        ddlSealDepartment.XDataBind = ddlSealDepartment.GetBPMBindingString(masterTable);
        hidSealDepartmentName.XDataBind = hidSealDepartmentName.GetBPMBindingString(masterTable);
        ddlOldSealUsage.XDataBind = ddlOldSealUsage.GetBPMBindingString(masterTable);
        hidOldSealUsageName.XDataBind = hidOldSealUsageName.GetBPMBindingString(masterTable);
        ddlOldSealType.XDataBind = ddlOldSealType.GetBPMBindingString(masterTable);
        hidOldSealTypeName.XDataBind = hidOldSealTypeName.GetBPMBindingString(masterTable);


        txtDescription.XDataBind = txtDescription.GetBPMBindingString(masterTable);
        txtApplyReason.XDataBind = txtApplyReason.GetBPMBindingString(masterTable);
        txtSealContent.XDataBind = txtSealContent.GetBPMBindingString(masterTable);
        txtDescription.XDataBind = txtDescription.GetBPMBindingString(masterTable);

        lblOldAsno_Ex.XDataBind = lblOldAsno_Ex.GetBPMBindingString(masterTable);
        lblOldAsDesc_Ex.XDataBind = lblOldAsDesc_Ex.GetBPMBindingString(masterTable);
        lblOldMemo_Ex.XDataBind = lblOldMemo_Ex.GetBPMBindingString(masterTable);
        lblOldKeepUser_Ex.XDataBind = lblOldKeepUser_Ex.GetBPMBindingString(masterTable);
        hidOldKeeper.XDataBind = hidOldKeeper.GetBPMBindingString(masterTable);
        lblOldErpEmpno_Ex.XDataBind = lblOldErpEmpno_Ex.GetBPMBindingString(masterTable);
        hidOldErpEmpno.XDataBind = hidOldErpEmpno.GetBPMBindingString(masterTable);
        if (Request["did"] != null)//草稿
        {


        }

        if (Request["tid"] != null) //退件
        {
            var formData = GetFormData<Form023Data>();
            hidCocodeformData.Value = formData.FRM023.CoCode;

        }

        //hidApplyScriptName.HiddenExpress = string.Format("javascript('ApplyScriptValueChange',{0})", hidApplyScriptName.XDataBind);


        hidOldSealUsageName.HiddenExpress = string.Format("javascript('OldSealUsageValueChange',{0})", ddlOldSealUsage.XDataBind);
        hidOldSealTypeName.HiddenExpress = string.Format("javascript('ddlOldSealTypeValueChange',{0})", ddlOldSealType.XDataBind);
        hidSealDepartmentName.HiddenExpress = string.Format("javascript('SealDepartmentValueChange',{0})", ddlSealDepartment.XDataBind);//承辦刻印單位

        if (LoginUser.CoCode == "Z" || LoginUser.CoCode =="T")
        {
            //hidApplySealName.HiddenExpress = string.Format("javascript('ApplySealFORTZValueChange',{0})", ddlApplySealType.XDataBind);
            hidApplyScriptName.HiddenExpress = string.Format("javascript('ApplyScriptFORTZValueChange',{0})", ddlApplyScript.XDataBind);

        }
        else if (LoginUser.CoCode == "M") {
            //hidApplySealName.HiddenExpress = string.Format("javascript('ApplySealFORMValueChange',{0})", ddlApplySealType.XDataBind);
            hidApplyScriptName.HiddenExpress = string.Format("javascript('ApplyScriptFORMValueChange',{0})", ddlApplyScript.XDataBind);
        }
        else
        {
            hidApplySealName.HiddenExpress = string.Format("javascript('ApplySealValueChange',{0})", ddlApplySeal.XDataBind);
            hidApplyScriptName.HiddenExpress = string.Format("javascript('ApplyScriptValueChange',{0})", ddlApplyScript.XDataBind);
        }



        atcKeeper.XDataBindText = atcKeeper.GetBPMBindingString(tableName: masterTable, colName: "KeeperName");
        atcKeeper.XDataBindValue = atcKeeper.GetBPMBindingString(tableName: masterTable, colName: "KeeperID");
        //atcKeeper.Columns.Add(new AutoCompleteColumn { BaseFieldName = "deptno", Title = PageLangs.Get("eform217_deptno", "部門簡稱") });
        atcKeeper.Columns.Add(new AutoCompleteColumn { BaseFieldName = "deptabbv", Title = PageLangs.Get("eform217_deptabbv", "部門中文") });
        atcKeeper.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empno", Title = PageLangs.Get("eform217_empno", "工號") });
        atcKeeper.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empnamec", Title = PageLangs.Get("eform217_empnamec", "中文姓名") });

        atcOldKeeper.XDataBindText = atcOldKeeper.GetBPMBindingString(tableName: masterTable, colName: "OldKeeperName");
        atcOldKeeper.XDataBindValue = atcOldKeeper.GetBPMBindingString(tableName: masterTable, colName: "OldKeeperID");
        atcOldKeeper.Columns.Add(new AutoCompleteColumn { BaseFieldName = "asno", Title = PageLangs.Get("eform023_asno", "資產編號") });
        atcOldKeeper.Columns.Add(new AutoCompleteColumn { BaseFieldName = "memo", Title = PageLangs.Get("eform023_memo", "印鑑內容") });




        //var getVal = srv.GetR1TYPE(LoginUser.CoCode);
        //ddlApplySeal.Items.Add(new ListItem("", ""));

        //ddlApplySeal.DataSource = getVal;
        //ddlApplySeal.DataTextField = "SealName";
        //ddlApplySeal.DataValueField = "SealNo";
        //ddlApplySeal.DataBind();

        //if (getVal == null || !getVal.Any())
        //{
        //    throw new Exception("getVal 返回為空，請檢查 GetR1TYPE 是否正確執行");
        //}


        //foreach (var item in getVal)
        //{

        //    // 選項文字
        //    var optionText = item.ApplySeal ?? string.Empty;
        //    // 選項值
        //    var optionValue = item.ApplySealName ?? string.Empty;

        //    // 創建選項並設置屬性
        //    var listItem = new ListItem(optionText, optionValue);

        //    // 增加 SealType 屬性
        //    if (!string.IsNullOrEmpty(item.SealType))
        //    {
        //        listItem.Attributes.Add("sealtype", item.SealType); // 只保留 sealtype
        //    }

        //    // 將選項加入到下拉清單
        //    ddlApplySeal.Items.Add(listItem);

        //    //var listitem = new ListItem
        //    //{
        //    //    Text = item.ApplySeal ?? string.Empty,
        //    //    Value = item.ApplySealName ?? string.Empty
        //    //};
        //    //if (!string.IsNullOrEmpty(item.SealType))
        //    //{
        //    //    // 添加 SealType 作為 data-* 屬性
        //    //    listitem.Attributes.Add("data-sealtype", item.SealType);
        //    //}
        //    ////ddlApplySeal.Items.Add(listitem);

        //    ////ListItem listitem = new ListItem(item.ApplySeal, item.ApplySealName);
        //    //var SealType = !string.IsNullOrEmpty(item.SealType) ? item.SealType : "";
        //    //var SealNo = !string.IsNullOrEmpty(item.SealNo) ? item.SealNo : "";
        //    //listitem.Attributes.Add("SealType", PageLangs.Get(SealNo, SealType));
        //    ////listitem.Attributes.Add("tiptitlekey", tiptitlekey);
        //    //listitem.Attributes.Add("SealType", item.SealType);
        //    //listitem.Attributes.Add("SealNo", item.SealNo);
        //    //ddlApplySeal.Items.Add(listitem);
        //}

        // 獲取資料來源
        var getVal = srv.GetR1TYPE(LoginUser.CoCode);
        if (getVal == null || !getVal.Any())
        {
            throw new Exception("getVal 返回為空，請檢查 GetR1TYPE 是否正確執行");
        }

        //// 清空下拉清單
        //ddlApplySeal.Items.Clear();

        //// 新增一個空白選項
        //ddlApplySeal.Items.Add(new ListItem("", ""));

        // 動態生成選項
        foreach (var item in getVal)
        {
            // 選項文字與值
            var optionText = item.SealName ?? string.Empty; // 綁定顯示文字
            var optionValue = item.SealNo ?? string.Empty;  // 綁定值

            // 創建選項並設置屬性
            var listItem = new ListItem(optionText, optionValue);

            // 增加 SealType 屬性（如有必要）
            if (!string.IsNullOrEmpty(item.SealType))
            {
                listItem.Attributes.Add("sealtype", item.SealType);
            }

            // 將選項加入到下拉清單
            ddlApplySeal.Items.Add(listItem);
        }
        //類別選單多語化
        //foreach (ListItem listItem in ddlApplySeal.Items)
        //{
        //    if (!string.IsNullOrEmpty(listItem.Attributes["titlekey"]))
        //        listItem.Text = PageLangs.Get(listItem.Attributes["titlekey"], listItem.Text);
        //}


        //atcOldKeeper.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empno", Title = PageLangs.Get("eform217_empno", "工號") });
        //atcOldKeeper.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empnamec", Title = PageLangs.Get("eform217_empnamec", "中文姓名") });
        InitializeLang();
        Bind(srv);
    }
    private void Bind(FRM023Service srv)
    {
        //ddlApplySealType.DataSource = srv.GetR1TYPE(LoginUser.CoCode);
        //ddlApplySealType.DataBind();


        //var applytype = srv.GetApplyType(LoginUser.CoCode);
        //ddlApplyType.Items.Add(new ListItem("", ""));
        //foreach (var item in applytype)
        //{
        //    ListItem listitem = new ListItem(item.ApplyTypeName, item.ApplyType);
        //    var applytypetip = !string.IsNullOrEmpty(item.ApplyTypeTip) ? item.ApplyTypeTip : "";
        //    var tiptitlekey = !string.IsNullOrEmpty(item.TipTitleKey) ? item.TipTitleKey : "";
        //    listitem.Attributes.Add("applytypetip", PageLangs.Get(tiptitlekey, applytypetip));
        //    listitem.Attributes.Add("tiptitlekey", tiptitlekey);
        //    listitem.Attributes.Add("titlekey", item.TitleKey);
        //    ddlApplyType.Items.Add(listitem);
        //}

        ////類別選單多語化
        //foreach (ListItem listItem in ddlApplyType.Items)
        //{
        //    if (!string.IsNullOrEmpty(listItem.Attributes["titlekey"]))
        //        listItem.Text = PageLangs.Get(listItem.Attributes["titlekey"], listItem.Text);
        //}

        //承辦刻印單位
        ddlSealDepartment.DataSource = srv.GetR12YPE();
        ddlSealDepartment.DataBind();


        if (LoginUser.CoCode == "Z" || LoginUser.CoCode =="T")
        {
            // 預設顯示"蘇州"
            ddlSealDepartment.Items.Clear();
            ddlSealDepartment.Items.Add(new ListItem("蘇州", "蘇州"));
            ddlSealDepartment.SelectedValue = "蘇州";

            // 同步隱藏欄位值
            ddlSealDepartment.Text = "5";//hidSealDepartment.Text = "蘇州"; //改存數字避免撈取R2表時轉換錯誤，R2表沒有TZM公司資料
            //ddlSealDepartment.Enabled = false;
        }
        else if (LoginUser.CoCode == "M") {
            ddlSealDepartment.Items.Clear();
            ddlSealDepartment.Items.Add(new ListItem("敏盛", "敏盛"));
            ddlSealDepartment.SelectedValue = "敏盛";
            ddlSealDepartment.Text = "6";//hidSealDepartment.Text = "敏盛"; //改存數字避免撈取R2表時轉換錯誤，R2表沒有TZM公司資料
            //ddlSealDepartment.Enabled = false;
        }
        else
        {
            //承辦刻印單位
            ddlSealDepartment.Items.Insert(0, new ListItem(string.Empty, string.Empty));
            ddlSealDepartment.SelectedIndex = 0;
        }



        //管制類別
        ddlOldSealType.DataSource = srv.GetOldSealTypeFromR1(LoginUser.CoCode);
        ddlOldSealType.DataBind();

        atcKeeper.DataSource = srv.GetKeeper();
        atcKeeper.DataBind();

        //atcOldKeeper.DataSource = srv.GetOldKeeperChange(LoginUser.CoCode, string.Empty,string.Empty);

        //atcOldKeeper.DataSource = srv.GetOldKeeper(LoginUser.CoCode); //"A", "(管制)登錄印鑑(小)","CFO"
        //atcOldKeeper.DataBind();
        //ddlRequiredTypeId.Items.Insert(0, new ListItem("", ""));//下拉選單起始空
        //ddlCategoryId.Items.Insert(0, new ListItem("", ""));//下拉選單起始空

        //印鑑類別選擇
        //ddlApplySealType.Items.Insert(0, new ListItem(string.Empty, string.Empty));
        //ddlApplySealType.SelectedIndex = 0;
        ddlApplySeal.Items.Insert(0, new ListItem(string.Empty, string.Empty));
        ddlApplySeal.SelectedIndex = 0;

        //ddlRequiredTypeId.Items.Insert(0, new ListItem("", ""));//下拉選單起始空
    }


    /// <summary>
    /// 初始化多語系
    /// </summary>
    private void InitializeLang()
    {
        foreach (ListItem listItem in ddlApplySeal.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm023_ApplySealType_{0}", listItem.Value), listItem.Text);
        }

        foreach (ListItem listItem in ddlApplyScript.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm023_ApplyScript_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in ddlSealDepartment.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm023_SealDepartmentName_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in ddlOldSealUsage.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm023_OldSealUsage_{0}", listItem.Value), listItem.Text);
        }

        lblShowSealTypeTableTitle.Text = PageLangs.Get("EForm023_lblShowSealTypeTableTitle", "＊印鑑類別選擇說明(顯示於下方)");
        lblShowKeeperTableTitle.Text = PageLangs.Get("EForm023_lblShowKeeperTableTitle", "＊印鑑保管人參考表");
        lblTableTitle.Text = PageLangs.Get("EForm023_lblTableTitle", "印鑑類別選擇說明");
    }


</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css?20220713001">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js?20220624001"></script>
    <script src="../../scripts/eForm/eform023.js?20241126079"></script>

</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="D" ReadOnly="false"></uc3:uceFormApplyInfoHR>
                    <br />

                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <span><%=PageLangs.Get("eform023_ApplySealType", "印鑑類別選擇")%></span>
                            </div>
                            <div class="col-10 ContentB">
                                <div class=" w-50"> 
                                    <aspxform:XDropDownList ID="ddlApplySeal" runat="server" DataTextField="SealName" DataValueField="SealNo" >
                                        </aspxform:XDropDownList>
                                        <aspxform:XTextBox ID="hidApplySealName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                </div>
                                <div class=" w-50"> 
                                    <a href="javascript:void(0);" onclick="ShowSealTypeTable()" style="text-decoration: underline;"><aspxform:XLabel ID="lblShowSealTypeTableTitle" runat="server" ></aspxform:XLabel></a>
                                </div>
                                
                            </div>
                        </div>
                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <span><%=PageLangs.Get("eform023_ApplyScript", "申請原因")%></span>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XDropDownList ID="ddlApplyScript" runat="server" CssClass="w-25 dllH">
                                <asp:ListItem Value="0" Text="原始申請"></asp:ListItem>
                                <asp:ListItem Value="1" Text="重製"></asp:ListItem>
                                <asp:ListItem Value="2" Text="註銷申請"></asp:ListItem>
                                    <%--<asp:ListItem Value="3" Text="原始申請－新設公司"></asp:ListItem>
                                <asp:ListItem Value="4" Text="原始申請－新設門市"></asp:ListItem>--%>
                            </aspxform:XDropDownList>
                                <aspxform:XTextBox ID="hidApplyScriptName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>
                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm023_atcKeeper", "保管人")%>
                            </div>
                            <div class="col-10 ContentB">
                                <div class=" w-50">
                                    <cc1:AutoComplete ID="atcKeeper" TextField="empnamec" ValueField="empno" runat="server" SearchField="empno,empnamec" >
                            </cc1:AutoComplete>
                                    </div>
                            <div class="w-50">     
                                <a href="javascript:void(0);" onclick="ShowKeeperTable()" style="text-decoration: underline;">
                                    <aspxform:XLabel ID="lblShowKeeperTableTitle" runat="server"></aspxform:XLabel>
                                </a>
                            </div>


                                <%--<div class=" w-50">     
                                    <a href="javascript:void(0);" onclick="ShowKeeperTable()" style="text-decoration: underline;"><aspxform:XLabel ID="lblShowKeeperTableTitle" runat="server" ></aspxform:XLabel></a>
                                    </div>--%>
                            </div>
                            
                        </div>
                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <span><%=PageLangs.Get("eform023_SealDepartmentName", "承辦刻印單位")%></span>
                            </div>
                        <%--取用R2表--%>
                            <div class="col-10 ContentB">
                                <aspxform:XDropDownList ID="ddlSealDepartment" runat="server" CssClass="w-50 dllH" DataTextField="Department" DataValueField="DepartmentID">
                            </aspxform:XDropDownList>
                                <aspxform:XTextBox ID="hidSealDepartmentName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>
                    <div class="row TBborder" id="OldKeeper_div" >
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm023_OldKeeper", "原保管人")%>
                            </div>
                            <div class="col-10 ContentB">
                                <div class=" w-100">
                                    <cc1:AutoComplete ID="atcOldKeeper" TextField="showtext" ValueField="asno" runat="server" SearchField="asno,memo" OnClientSelectedValueChanged="atcOldKeeperOnChange">
                            </cc1:AutoComplete>
                                    <div class="row TBborder" id="OldSealUsageF_div" style="display: none;">
                                <div class="row TBborder">
                            <div class="col-2 Title bg-gray"><%=PageLangs.Get("eform023_asno", "資產編號")%></div>
                                <div class="col-6 ContentB BrText">           
                                    <aspxform:XTextBox ID="txtK01" runat="server" CssClass="w-100"></aspxform:XTextBox>
                                </div>
                            </div>

                            <div class="row TBborder">
                                <div class="col-2 Title bg-gray"><%=PageLangs.Get("eform023_txtK02", "印鑑類別")%></div>
                                <div class="col-6 ContentB BrText">
                                    <aspxform:XTextBox ID="txtK02" runat="server" CssClass="w-100"></aspxform:XTextBox>
                                </div>
                            </div>
                                <div class="row TBborder">
                                <div class="col-2 Title bg-gray"><%=PageLangs.Get("eform023_txtK03", "印鑑內容")%></div>
                                <div class="col-6 ">
                                    <aspxform:XTextBox ID="txtK03" runat="server" CssClass="w-100"></aspxform:XTextBox>
                                </div>
                            </div>
                                <div class="row TBborder">
                                <div class="col-2 Title bg-gray"><%=PageLangs.Get("eform023_txtK04", "原保管人")%></div>
                                <div class="col-6 ContentB BrText">
                                    <aspxform:XTextBox ID="txtK04" runat="server" CssClass="w-100"></aspxform:XTextBox>
                                </div>
                            </div>
                                <div class="row TBborder">
                                <div class="col-2 Title bg-gray"><%=PageLangs.Get("eform023_txtK05", "原盤點人")%></div>
                                <div class="col-6 ContentB BrText">
                                    <aspxform:XTextBox ID="txtK05" runat="server" CssClass="w-100"></aspxform:XTextBox>
                                </div>
                            </div>

                                        </div>


                                    
                           </div>
                                
                            </div>
                        </div>

                    <%--<div class="row TBborder" id="OldKeeper_div" style="display: none;">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm217_Interviewee", "原保管人")%>
                            </div>
                            <div class="col-10 ContentB">
                                <div class=" w-50">
                                    <cc1:AutoComplete ID="atcOldKeeper" TextField="empnamec" ValueField="empno" runat="server" SearchField="empno,empnamec">
                            </cc1:AutoComplete>
                                    </div>
                            </div>
                        </div>--%>
                    <div class="row TBborder" id="OldSealUsage_div" style="display: none;">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <span><%=PageLangs.Get("eform023_OldSealUsage", "舊印章處理方式")%></span>
                            </div>
                            <div class="col-10 ContentB">
                                <div class=" w-25">
                                    <aspxform:XDropDownList ID="ddlOldSealUsage" runat="server" >
                                <asp:ListItem Value="0" Text="註銷"></asp:ListItem>
                                <asp:ListItem Value="1" Text="保留"></asp:ListItem>
                            </aspxform:XDropDownList>
                                <aspxform:XTextBox ID="hidOldSealUsageName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                    </div>
                                
                                <div class=" w-50" id="ddlOldSealType_div" style="display: none;">
                                    <%=PageLangs.Get("EForm023_OldSealType", "管制類別")%>
                                    <aspxform:XDropDownList ID="ddlOldSealType" runat="server" CssClass="w-75 dllH" DataTextField="SealName" DataValueField="SealNo">
                            </aspxform:XDropDownList>
                                <aspxform:XTextBox ID="hidOldSealTypeName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                    </div>
                            </div>
                        </div>

                    <br />
                    <table id="tbSealType" runat="server" style="display: none;">
                        <tr>
                            <td align="center" colspan="2" style="height: 24px">
                                <strong><span style="font-size: 14pt; color: #000099"><aspxform:XLabel ID="lblTableTitle" runat="server"></aspxform:XLabel></span></strong></td>
                        </tr>
                        <tr style="background-color: #f1f1f1;">
                            <td class="text-left" style="height: 24px">
                                <%=PageLangs.Get("EForm023_remark1", "印鑑類別")%></td>
                            <td class="text-left" style="height: 24px">
                                <%=PageLangs.Get("EForm023_remark", "說明")%></td>
                        </tr>
                        <tr>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_Details1", "(管制)財務印鑑(大)、(小)")%></td>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_Details2", "專司銀行往來之印章。")%></td>
                        </tr>
                        <tr>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_Details3", "(管制)登錄印鑑(大)、(小)")%></td>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_Details4", "專司公司登記、註冊、變更之印章。")%></td>
                        </tr>
                        <tr>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_Details5", "(管制)合約印鑑")%></td>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_Details6", "專司公司對外簽訂合約之印章。")%></td>
                        </tr>
                        <tr>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_Details7", "(管制)保險印鑑")%></td>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_Details8", "專司公司辦理勞健保、團保、誠實保險…等保險作業之印章。")%></td>
                        </tr>
                        <tr>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_Details9", "(管制)進出口印鑑")%></td>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_Details10", "專司公司辦理進出口報關之印章。")%></td>
                        </tr>
                        <tr>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_Details11", "(管制)發票章")%></td>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_Details12", "公司統一發票專用章。")%></td>
                        </tr>
                        <tr>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_Details13", "(管制)收發章(公司)")%></td>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_Details14", "專司公司收發信件、文件使用之印章。")%></td>
                        </tr>
                        <tr>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_Details15", "(管制)收款章")%></td>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_Details16", "收款專用章。")%></td>
                        </tr>
                        <tr>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_Details17", "(管制)單位用章")%></td>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_Details18", "不屬於前述印鑑類別，但包含公司名稱或部門或單位或工程專案…等名稱之印章。（如某部門專用章、工程專用章、工務所專用章…等。）")%></td>
                        </tr>
                        <tr>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_Details19", "(管制)董事長／執行長／總經理專用章")%></td>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_Details20", "有董事長／執行長／總經理姓名之印章。")%></td>
                        </tr>
                        <tr>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_Details21", "(管制)其他")%></td>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_Details22", "不屬於前述印鑑類別，但重要性高，需列入控管之印章")%></td>
                        </tr>
                        <tr>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_Details23", "(非管制)個人職章")%></td>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_Details24", "個人職務使用之印章，多為原子章型式。")%></td>
                        </tr>
                        <tr>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_Details25", "(非管制)文書用章")%></td>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_Details26", "使用於文書作業、減少重覆書寫之印章。")%></td>
                        </tr>
                        <tr>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_Details27", "(非管制)其他")%></td>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_Details28", "不屬於前述印鑑類別之印章。")%></td>
                        </tr>
                        <tr>
                            <td colspan="2" style="height: 22px">
                                若有任何問題，歡迎洽詢稽核室！謝謝！</td>
                        </tr>
                    </table>

                    <div class="col-6" id="Keeper_div" style="display: none;">
                        <table class="table table-bordered" style="text-align: center;">
                            <thead class="table-secondary">
                                 <tr>
                                    <th colspan="2" style="border: #000000;"><%=PageLangs.Get("EForm023_Details29", "印鑑保管人參考表")%></th>
                                </tr>
                                <tr>
                                    <th class="tg-0pky" style="width:40%;"><%=PageLangs.Get("EForm023_Details30", "類別")%></th>
                                    <th class="tg-0pky" style="width:40%;"><%=PageLangs.Get("EForm023_Details31", "保管單位")%></th>
                                </tr>
                                </thead>
                                <tbody>
                                <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_Details32", "保險印鑑")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_Details33", "人事主辦")%></td>
                                </tr>
                                <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_Details34", "進出口印鑑")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_Details35", "進出口部")%></td>
                                </tr>
                                    <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_Details36", "發票章")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_Details37", "會計部")%></td>
                                </tr>
                                    <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_Details38", "收發章")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_Details39", "總機櫃台")%></td>
                                </tr>
                                    <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_Details41", "收款章")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_Details42", "部門祕書")%></td>
                                </tr>
                                    <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_Details43", "單位用章")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_Details44", "部門祕書或個人")%></td>
                                </tr>
                                    <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_Details45", "其他")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_Details46", "申請人指定")%></td>
                                </tr>
                                </tbody>
                        </table>
                    </div>

                    <div class="col-6" id="KeeperForZ_div" style="display: none;">
                        <table class="table table-bordered" style="text-align: center;">
                            <thead class="table-secondary">
                                 <tr>
                                    <th colspan="2" style="border: #000000;"><%=PageLangs.Get("EForm023_Details29", "印鑑保管人參考表")%></th>
                                </tr>
                                <tr>
                                    <th class="tg-0pky" style="width:40%;"><%=PageLangs.Get("EForm023_Details30", "類別")%></th>
                                    <th class="tg-0pky" style="width:40%;"><%=PageLangs.Get("EForm023_Details31", "保管單位")%></th>
                                </tr>
                                </thead>
                                <tbody>
                                <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_DetailsZ1", "財務章")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_DetailsZ2", "財務部主管")%></td>
                                </tr>
                                <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_DetailsZ3", "公章")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_DetailsZ4", "副總經理")%></td>
                                </tr>
                                    <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_DetailsZ5", "法人章")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_DetailsZ6", "副總經理")%></td>
                                </tr>
                                    <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_DetailsZ7", "合同專用章")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_DetailsZ8", "副總經理")%></td>
                                </tr>
                                    <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_DetailsZ9", "發票專用章")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_DetailsZ10", "財務部主管")%></td>
                                </tr>
                                    <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_DetailsZ11", "總經理章")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_DetailsZ12", "副總經理")%></td>
                                </tr>
                                    <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_DetailsZ13", "收發章")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_DetailsZ14", "行政部主管")%></td>
                                </tr>
                                    <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_DetailsZ15", "單位印章")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_DetailsZ16", "行政部主管")%></td>
                                </tr>
                                    <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_DetailsZ17", "工地專用章")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_DetailsZ18", "工地主任")%></td>
                                </tr>
                                    <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_DetailsZ19", "竣工圖章")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_DetailsZ20", "申請人指定")%></td>
                                </tr>
                                    <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_DetailsZ21", "其他")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_DetailsZ22", "工地主任")%></td>
                                </tr>
                                </tbody>
                        </table>
                    </div>

                    <div class="col-6" id="KeeperForM_div" style="display: none;">
                        <table class="table table-bordered" style="text-align: center;">
                            <thead class="table-secondary">
                                 <tr>
                                    <th colspan="2" style="border: #000000;"><%=PageLangs.Get("EForm023_Details29", "印鑑保管人參考表")%></th>
                                </tr>
                                <tr>
                                    <th class="tg-0pky" style="width:40%;"><%=PageLangs.Get("EForm023_Details30", "類別")%></th>
                                    <th class="tg-0pky" style="width:40%;"><%=PageLangs.Get("EForm023_Details31", "保管單位")%></th>
                                </tr>
                                </thead>
                                <tbody>
                                    	
                                <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_DetailsM1", "保險印鑑")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_DetailsM2", "母公司 - 人事主辦")%></td>
                                </tr>
                                <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_DetailsM3", "進出口印鑑")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_DetailsM4", "母公司 - 進出口部")%></td>
                                </tr>
                                    <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_DetailsM5", "發票章")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_DetailsM6", "母公司 - 會計部")%></td>
                                </tr>
                                    <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_DetailsM7", "收發章")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_DetailsM8", "管理單位")%></td>
                                </tr>
                                    <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_DetailsM9", "收款章")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_DetailsM10", "部門祕書")%></td>
                                </tr>
                                    <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_DetailsM11", "單位用章")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_DetailsM12", "部門祕書或個人")%></td>
                                </tr>
                                    <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_DetailsM13", "其他")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_DetailsM14", "申請人指定")%></td>
                                </tr>
                                </tbody>
                        </table>
                    </div>
                    <br />
                    
                    <%--重複印鑑資訊--%>
                    <div class="table-responsive-sm" id="DuplicateSeal_div" style="display: none;">
                      <div class="row TBborder">
                        <div class="col-12 TitleTleft bg-gray ">
                            <aspxform:XLabel ID="lblDuplicateSeal" runat="server" Text="重複印鑑資訊" CssClass="font-red"></aspxform:XLabel>
                        </div>
                      </div>
                   

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray"><%=PageLangs.Get("eform023_asno", "資產編號")%></div>
                        <div class="col-6 ContentB BrText">
                            <aspxform:XLabel ID="lblOldAsno_Ex" runat="server"></aspxform:XLabel>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray"><%=PageLangs.Get("eform023_txtK02", "印鑑類別")%></div>
                        <div class="col-6 ContentB BrText">
                            <aspxform:XLabel ID="lblOldAsDesc_Ex" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                        <div class="row TBborder">
                        <div class="col-2 Title bg-gray"><%=PageLangs.Get("eform023_txtK03", "印鑑內容")%></div>
                        <div class="col-6 ContentB BrText">
                            <aspxform:XLabel ID="lblOldMemo_Ex" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                        <div class="row TBborder">
                        <div class="col-2 Title bg-gray"><%=PageLangs.Get("eform023_txtK04", "原保管人")%></div>
                        <div class="col-6 ContentB BrText">
                            <aspxform:XLabel ID="lblOldKeepUser_Ex" runat="server"></aspxform:XLabel> 
                        </div> <%--OldKeeperName--%>
                            <aspxform:XTextBox ID="hidOldKeeper" runat="server" HiddenInput="true"></aspxform:XTextBox>
                    </div>
                        <div class="row TBborder">
                        <div class="col-2 Title bg-gray"><%=PageLangs.Get("eform023_txtK05", "原盤點人")%></div>
                        <div class="col-6 ContentB BrText">
                            <aspxform:XLabel ID="lblOldErpEmpno_Ex" runat="server"></aspxform:XLabel>
                        </div>
                            <aspxform:XTextBox ID="hidOldErpEmpno" runat="server" HiddenInput="true"></aspxform:XTextBox>
                    </div>
                </div>

                    <br />
                    <%--k2樣式--%>
                    <table id="tbKeeper" style="display: none;">
                                        <tr>
                                            <td align="center" colspan="2" style="height: 22px">
                                                印鑑保管人參考表</td>
                                        </tr>
                                        <tr style="background-color: #f1f1f1;">
                                            <td class="text-left">
                                                類別</td>
                                            <td class="text-left">
                                                保管單位</td>
                                        </tr>
                                        <tr>
                                            <td class="text-left" style="border: 1px solid #808080;">
                                                保險印鑑</td>
                                            <td class="text-left" style="border: 1px solid #808080;">
                                                人事主辦</td>
                                        </tr>
                                        <tr>
                                            <td class="text-left" style="border: 1px solid #808080;">
                                                進出口印鑑</td>
                                            <td class="text-left" style="border: 1px solid #808080;">
                                                進出口部</td>
                                        </tr>
                                        <tr>
                                            <td class="text-left" style="border: 1px solid #808080;">
                                                發票章</td>
                                            <td class="text-left" style="border: 1px solid #808080;">
                                                會計部</td>
                                        </tr>
                                        <tr>
                                            <td class="text-left" style="border: 1px solid #808080;">
                                                收發章</td>
                                            <td class="text-left" style="border: 1px solid #808080;">
                                                總機櫃台</td>
                                        </tr>
                                        <tr>
                                            <td class="text-left" style="border: 1px solid #808080;">
                                                收款章</td>
                                            <td class="text-left" style="border: 1px solid #808080;">
                                                部門祕書</td>
                                        </tr>
                                        <tr>
                                            <td class="text-left" style="border: 1px solid #808080;">
                                                單位用章</td>
                                            <td class="text-left" style="border: 1px solid #808080;">
                                                部門祕書或個人</td>
                                        </tr>
                                        <tr>
                                            <td class="text-left" style="border: 1px solid #808080;">
                                                其他</td>
                                            <td class="text-left" style="border: 1px solid #808080;">
                                                申請人指定</td>
                                        </tr>
                                        <tr>
                                            <td colspan="2" style="height: 22px">
                                                若有任何問題，歡迎洽詢稽核室！謝謝！</td>
                                        </tr>
                                    </table>
                    <table id="tbKeeperForM" style="width: 295px; display: none; border: #000000" class="s9lh14ls1"
                        border="1" cellpadding="2" cellspacing="0">
                        <tr>
                            <td align="center" colspan="2" style="height: 22px">
                                印鑑保管人參考表</td>
                        </tr>
                        <tr style="background-color: #f1f1f1;">
                            <td>
                                類別</td>
                            <td>
                                保管單位</td>
                        </tr>
                        <tr>
                            <td>
                                保險印鑑</td>
                            <td>
                                母公司 - 人事主辦</td>
                        </tr>
                        <tr>
                            <td>
                                進出口印鑑</td>
                            <td>
                                母公司 - 進出口部</td>
                        </tr>
                        <tr>
                            <td>
                                發票章</td>
                            <td>
                                母公司 - 會計部</td>
                        </tr>
                        <tr>
                            <td style="height: 21px">
                                收發章</td>
                            <td style="height: 21px">
                                管理單位</td>
                        </tr>
                        <tr>
                            <td>
                                收款章</td>
                            <td>
                                部門祕書</td>
                        </tr>
                        <tr>
                            <td>
                                單位用章</td>
                            <td>
                                部門祕書或個人</td>
                        </tr>
                        <tr>
                            <td>
                                其他</td>
                            <td>
                                申請人指定</td>
                        </tr>
                        <tr>
                            <td colspan="2">
                                若有任何問題，歡迎洽詢稽核室！謝謝！</td>
                        </tr>
                    </table>
                    <table id="tbKeeperForZ" style="width: 295px; display: none; border: #000000" class="s9lh14ls1"
                        border="1" cellpadding="2" cellspacing="0">
                        <tr>
                            <td align="center" colspan="2" style="height: 22px">
                                印鑑保管人參考表</td>
                        </tr>
                        <tr style="background-color: #f1f1f1;">
                            <td>
                                類別</td>
                            <td>
                                保管單位</td>
                        </tr>
                        <tr>
                            <td>
                                財務章</td>
                            <td>
                                財務部主管</td>
                        </tr>
                        <tr>
                            <td>
                                公章</td>
                            <td>
                                副總經理</td>
                        </tr>
                        <tr>
                            <td>
                                法人章</td>
                            <td>
                                副總經理</td>
                        </tr>
                        <tr>
                            <td style="height: 21px">
                                合同專用章</td>
                            <td style="height: 21px">
                                副總經理</td>
                        </tr>
                        <tr>
                            <td>
                                發票專用章</td>
                            <td>
                                財務部主管</td>
                        </tr>
                        <tr>
                            <td>
                                總經理章</td>
                            <td>
                                副總經理</td>
                        </tr>
                        <tr>
                            <td>
                                收發章</td>
                            <td>
                                行政部主管</td>
                        </tr>
                        <tr>
                            <td>
                                單位印章</td>
                            <td>
                                行政部主管</td>
                        </tr>
                        <tr>
                            <td>
                                工地專用章</td>
                            <td>
                                工地主任</td>
                        </tr>
                        <tr>
                            <td>
                                竣工圖章</td>
                            <td>
                                工地主任</td>
                        </tr>
                        <tr>
                            <td>
                                其他</td>
                            <td>
                                申請人指定</td>
                        </tr>
                        <tr>
                            <td colspan="2">
                                若有任何問題，歡迎洽詢稽核室！謝謝！</td>
                        </tr>
                    </table>
                    <%--k2樣式--%>


                    <div class="row TBborder " runat="server">
                            <div class="col-12 Title bg-gray d-flex justify-content-start text-left">
                                <%--<aspxform:XLabel ID="lblStage1Title" runat="server" CssClass="fw-bold"></aspxform:XLabel>--%>
                                 ■<%=PageLangs.Get("EForm023_remark", "申請事由及用途說明")%>
                            </div> 
                        </div>
                        <div class="row TBborder " runat="server">
                            <div class="col-12 ContentB d-flex align-items-center pt-1 pb-1">
                                <aspxform:XTextBox ID="txtApplyReason" runat="server" Rows="6" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                    <div class="row TBborder " runat="server">
                            <div class="col-12 Title bg-gray d-flex justify-content-start text-left">
                                 ■<%=PageLangs.Get("EForm023_SealContent", "刻印內容")%>
                            </div> 
                        </div>
                        <div class="row TBborder " runat="server">
                            <div class="col-12 ContentB d-flex align-items-center pt-1 pb-1">
                                <aspxform:XTextBox ID="txtSealContent" runat="server" Rows="6" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                    <div class="row TBborder " runat="server">
                            <div class="col-12 Title bg-gray d-flex justify-content-start text-left">
                                 ■<%=PageLangs.Get("EForm023_Description", "刻印格式說明")%>
                            </div> 
                        </div>
                        <div class="row TBborder " runat="server">
                            <div class="col-12 ContentB d-flex align-items-center pt-1 pb-1">
                                <aspxform:XTextBox ID="txtDescription" runat="server" Rows="6" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>

                     <br />                            

                    <br />

                    <div class="mt-4">
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="false" IsShowUploader="true"/>
                        <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="false" />
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="false" />
                            <div class="not007" id="DesignRemark" >
                                <h2 class="SubTitle" ><%=PageLangs.Get("EForm023_caption1", "管制印鑑資產編號")%>___________________________________
                                </h2>                        
                            </div>
                        <div class="not007" id="DesignRemark1" >
                                <h2 class="SubTitle" ><%=PageLangs.Get("EForm023_caption2", "原印鑑註銷：")%><%=PageLangs.Get("EForm023_caption3", "□尚未註銷")%><%=PageLangs.Get("EForm023_caption4", "□已註銷；")%><%=PageLangs.Get("EForm023_caption5", "資產處分日期：")%>___________________________________
                                </h2>                        
                            </div>
                        <div class="not007" id="DesignRemark2">
                                <h2 class="SubTitle" ><%=PageLangs.Get("EForm023_caption6", "戳印欄位")%>
                                </h2>                        
                            </div>
                        <div class="not007" id="DesignRemar3" >
                            <aspxform:XTextBox ID="XTextBox1" runat="server" ForeColor="Black" BorderColor="#DCDCDC" CssClass="s9lh14ls1 w-100" Font-Underline="False"
                                        Enabled="false" Height="63px"  BorderWidth="2px"></aspxform:XTextBox>
                            </div>
                        <br/>

                        <div>
                            <table style="width: 197px; border: 0px;">
                                <tr>
                                    <td style="width: 197px; height: 21px" align="center">
                                        <asp:Label ID="lblSign4_Title" runat="server"  Font-Underline="False"
                                            Text=""/><%=PageLangs.Get("EForm023_Sign4_Name", "保管人簽名")%></td>
                                </tr>
                                <tr>
                                    <td style="width: 197px; height: 18px">
                                        <asp:Label ID="lblSign4_Name" runat="server" BorderWidth="1px" CssClass="s9lh14ls1"
                                            Font-Underline="False" ForeColor="Black" Height="36px" Width="177px" /></td>
                                </tr>
                            </table>
                        </div>
                        <div class="not007" id="div_DesignRemarkA" style="display: none;">
                        <h2 class="SubTitle" style="color:#831E16"><%=PageLangs.Get("EForm023_caption", "備註")%>
                        </h2>
                        <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm023_caption_1", "1、驗收與請款：")%>
                        </p>
                        <p class="ListText font-red" style="color:#831E16">
                            &nbsp;<%=PageLangs.Get("EForm023_caption_11", "(1)由行政承辦刻印者，在表單流程結束後，由行政承辦列印此表單予會計作為請款憑證。(管制印鑑的請款憑證不用蓋戳印；非管制印鑑的請款憑證要蓋戳印）。")%>
                        </p>
                        <p class="ListText font-red" style="color:#831E16">
                            &nbsp;<%=PageLangs.Get("EForm023_caption_12", "(2)由工地以零用金自行刻印者，需將完成簽核流程的表單附於零用金報支單後，以供核對。")%>
                        </p>
                            <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm023_caption_2", "2、戳印留存：管制印鑑另留存一份戳印文件作為印鑑卡，經欄位下方指定人員簽名後，由行政歸檔。")%>
                        </p>
                            <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm023_caption_3", "3、管制類印鑑若重製或註銷，需繳回原印鑑至行政單位，由其保管或銷毀。")%>
                        </p>
                            <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm023_caption_4", "4、如欲購買現成(毋需刻製)便章，請使用「文具用品請購單」。")%>
                        </p>
                        
                    </div>

                        <div class="not007" id="div_DesignRemarkZ" style="display: none;">
                        <h2 class="SubTitle" style="color:#831E16"><%=PageLangs.Get("EForm023_caption", "備註")%>
                        </h2>

                        <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm023_captionZ_2", "1、驗收與請款： 表單流程結束後，由行政承辦列印此表單予會計作為請款憑證。(管制印鑑的請款憑證不用蓋戳印；非管制印鑑的請款憑證要蓋戳印）。")%>
                        </p>
                            <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm023_captionZ_3", "2、戳印留存：管制印鑑另留存一份戳印文件作為印鑑卡，經欄位下方指定人員簽名後，由行政歸檔。")%>
                        </p>
                            <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm023_captionZ_4", "3、管制類印鑑若重製或註銷，需繳回原印鑑至行政單位，由其保管或銷毀。")%>
                        </p>
                        
                    </div>
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server" />
                        <uc3:uceFormComment ID="uceFormComment" runat="server" />
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                        <uc3:uceFormApply ID="uceFormApply" runat="server" HasSave="True"/>
                    </div>
                </div>
            </section>


            <footer>
            </footer>
            <div>
                <input type="hidden" id="hidBpStation" runat="server">
                <input type="hidden" id="hidIsShowApproveType" runat="server" />
                <input type="hidden" id="hidCocode" runat="server">
                <input type="hidden" id="hidCocodeformData" runat="server">
            </div>
            <div Style="display: none">
                
            </div>
            <div>
            </div>
        </div>
        <uc3:loading id="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
            $(document).ready(function () {
                TOPCO.FnBeforeDraft = function (data) {
                    //暫存前事件
                    return applyDoTransaction(data);
                }
                TOPCO.FnBeforeSubmit = function (data) {
                    return applyDoTransaction(data);
                }

            });
            TOPCO.FnsReady.push(function () {
                //表單載入後事件
                TOPCO.lockRejectForm(); //退件後會將所有欄位(BPM控件)設定為唯讀
                debugger;

                var LoginUserCocode = $("#hidCocode").val();
                var CocodeformData = $("#hidCocodeformData").val();
                if (LoginUserCocode == "Z" || CocodeformData =="Z") {
                    $("#div_DesignRemarkZ").show();
                    $("#div_DesignRemarkA").hide();
                    
                }
                else {
                    $("#div_DesignRemarkZ").hide();
                    $("#div_DesignRemarkA").show();
                }

                //updateAtcOldKeeper("A","財務印鑑(大)","00003");
            });
            //必填欄位
            validateMsg = {
                ddlApplySealTypeValue: '<%= PageLangs.Get("eform023_SealTypeIdValue","請選擇印鑑類別") %>',
                ddlApplyScriptValue: '<%= PageLangs.Get("eform023_ApplyScriptValueValue","請選擇申請原因") %>',
                atcKeeperValue: '<%= PageLangs.Get("eform023_KeeperValue","請選擇保管人") %>',
                ddlSealDepartmentNameValue: '<%= PageLangs.Get("eform023_SealDepartmentNameValue","請選擇承辦刻印單位") %>',
                txtApplyReasonValue: '<%= PageLangs.Get("eform023_ApplyReasonValue","申請事由及用途說明必填") %>',
                txtSealContentValue: '<%= PageLangs.Get("eform023_SealContentValue","刻印內容必填") %>',
                txtDescriptionValue: '<%= PageLangs.Get("eform023_txtDescriptionValue","刻印格式說明必填") %>',
            };
            valueText = {
                titleText: '<%= PageLangs.Get("eform023_titleText", "印章制廢申請")%>',
                yes: '<%= PageLangs.Get("eform023_yes", "是")%>',
                no: '<%= PageLangs.Get("eform023_no", "否")%>',

            };
            valMsg = {
                lblplayText1: '<%= PageLangs.Get("eform023_lblplayText1", "(印鑑類別：")%>',
                lblplayText2: '<%= PageLangs.Get("eform023_lblplayText2", "，申請原因：")%>',
                lblplayText3: '<%= PageLangs.Get("eform023_lblplayText3", "重複印鑑資訊如下，請勿重覆申請，如重新刻製請選擇[重製]")%>',
                lblplayText4: '<%= PageLangs.Get("eform023_lblplayText4", "，舊印章處理方式：")%>',
            };
        </script>
    </form>
</body>
</html>
