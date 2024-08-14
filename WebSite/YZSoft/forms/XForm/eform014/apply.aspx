<%@ Page Language="C#" Inherits="BaseForm" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApply.ascx" TagName="uceFormApply" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcUsereFormHistory.ascx" TagName="ucUsereFormHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormFileUpload.ascx" TagName="uceFormFileUpload" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcSelectCoSign.ascx" TagName="ucSelectCoSign" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/Loading.ascx" TagName="loading" TagPrefix="uc3" %>
<%@ Register Assembly="XFormDesigner.Framework" Namespace="XFormDesigner.Framework.Web.UI" TagPrefix="aspxform" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormComment.ascx" TagName="uceFormComment" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceSignHistory.ascx" TagName="uceSignHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApplyInfoHR.ascx" TagName="uceFormApplyInfoHR" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcFlowMetro.ascx" TagName="ucFlowMetro" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormHeader.ascx" TagName="uceFormHeader" TagPrefix="uc3" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM014";
        var srv = new FRM014Service(_dbSrv);
        var formName = PageLangs.Get("eform014_FormName", "新進員工僱用");
        Title = formName;
        uceFormHeader.FormName = formName;
        // 多國語處理
        //InitializeLang();
        chkEducation1.Text = PageLangs.Get("EForm014_chkEducation1", "專科以下");
        chkEducation2.Text = PageLangs.Get("EForm014_chkEducation2", "專科");
        chkEducation3.Text = PageLangs.Get("EForm014_chkEducation3", "私立大學");
        chkEducation4.Text = PageLangs.Get("EForm014_chkEducation4", "公立大學");
        chkEducation5.Text = PageLangs.Get("EForm014_chkEducation5", "碩士");
        chkEducation6.Text = PageLangs.Get("EForm014_chkEducation6", "博士");

        chkchkReport1.Text = PageLangs.Get("EForm014_ckReport1", "肢障");
        chkchkReport2.Text = PageLangs.Get("EForm014_ckReport2", "視障");
        chkchkReport3.Text = PageLangs.Get("EForm014_ckReport3", "聽語障");
        chkchkReport4.Text = PageLangs.Get("EForm014_ckReport4", "腦性麻痺");
        chkchkReport5.Text = PageLangs.Get("EForm014_ckReport4", "器障");
        chkchkReport6.Text = PageLangs.Get("EForm014_ckReport4", "顏面傷殘");

        XLabel4.Text= PageLangs.Get("EForm106_lblLang1", "順位一");
        XLabel2.Text= PageLangs.Get("EForm106_lblLang2", "順位二");
        XLabel3.Text= PageLangs.Get("EForm106_lblLang3", "順位三");
        XLabel5.Text= PageLangs.Get("EForm106_lblLang4", "英文");
        XLabel6.Text= PageLangs.Get("EForm106_lblLang5", "日文");
        XLabel7.Text= PageLangs.Get("EForm106_lblLang6", "其他");

        var formData = GetFormData<Form014Data>();
        if (formData != null)
        {

        }

        ddlJobType.XDataBind = ddlJobType.GetBPMBindingString(masterTable);
        txtNeedQty.XDataBind = txtNeedQty.GetBPMBindingString(masterTable);//需求人數
        rblItem1Id.XDataBind = rblItem1Id.GetBPMBindingString(masterTable);
        txtJobAddress.XDataBind = txtJobAddress.GetBPMBindingString(masterTable);//工作地點
        txtAgeS.XDataBind = txtAgeS.GetBPMBindingString(masterTable);
        txtAgeE.XDataBind = txtAgeE.GetBPMBindingString(masterTable);
        rblEmpType.XDataBind = rblEmpType.GetBPMBindingString(masterTable);//正式、約聘
        hidEmpTypeID.XDataBind = hidEmpTypeID.GetBPMBindingString(masterTable);
        dtpCT_SDate.XDataBind = dtpCT_SDate.GetBPMBindingString(masterTable);
        dtpCT_EDate.XDataBind = dtpCT_EDate.GetBPMBindingString(masterTable);




        atcDept.XDataBindText = atcDept.GetBPMBindingString(tableName: masterTable, colName: "FullDeptName");
        atcDept.XDataBindValue = atcDept.GetBPMBindingString(tableName: masterTable, colName: "DeptNo");

        txtExtDutyScript.XDataBind = txtExtDutyScript.GetBPMBindingString(masterTable);


        chkEducation1.XDataBind = chkEducation1.GetBPMBindingString(masterTable);
        chkEducation2.XDataBind = chkEducation2.GetBPMBindingString(masterTable);
        chkEducation3.XDataBind = chkEducation3.GetBPMBindingString(masterTable);
        chkEducation4.XDataBind = chkEducation4.GetBPMBindingString(masterTable);
        chkEducation5.XDataBind = chkEducation5.GetBPMBindingString(masterTable);
        chkEducation6.XDataBind = chkEducation6.GetBPMBindingString(masterTable);

        chkchkReport1.XDataBind = chkchkReport1.GetBPMBindingString(masterTable);
        chkchkReport2.XDataBind = chkchkReport2.GetBPMBindingString(masterTable);
        chkchkReport3.XDataBind = chkchkReport3.GetBPMBindingString(masterTable);
        chkchkReport4.XDataBind = chkchkReport4.GetBPMBindingString(masterTable);

        
        txtRemark.XDataBind = txtRemark.GetBPMBindingString(masterTable);//備註

        Bind(srv);
    }
    /// <summary>
    /// 資料繫結
    /// </summary>
    private void Bind(FRM014Service srv)
    {

        atcDept.DataSource = srv.GetDeptData(LoginUser.CoCode);
        atcDept.DataBind();

        //string val = "A"; // 職務類別值可能是ABCD...
        //atcDutyScript.DataSource = srv.GetDutyScript(LoginUser.CoCode, val); // 使用返回的 DataTable
        //atcDutyScript.DataBind();



    }

</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
        <title><%=PageLangs.Get("eform014_FormName", "新進員工僱用申請表")%></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css?20220713001">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js?20220624001"></script>
    <script src="../../scripts/eForm/eform014.js?20240813001"></script>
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

                    <div style="display:none">
                        <aspxform:XCheckBox ID="XCheckBox3" runat="server" />
                        <aspxform:XCheckBox ID="XCheckBox4" runat="server" />
                        <aspxform:XCheckBox ID="XCheckBox5" runat="server" />
                        <aspxform:XCheckBox ID="XCheckBox6" runat="server" />
                        <aspxform:XCheckBox ID="XCheckBox7" runat="server" />
                        <aspxform:XCheckBox ID="XCheckBox8" runat="server" />
                        </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">	
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm014_JobType", "職務類別")%>
                        </div>
                        <div class="col-10 ContentA AlignL">
                            <aspxform:XDropDownList ID="ddlJobType" runat="server">
                                <asp:ListItem Value="0" Text=""></asp:ListItem>
                                <asp:ListItem Value="A" Text="A.管理類"></asp:ListItem>
                                <asp:ListItem Value="B" Text="B.業務類"></asp:ListItem>
                                <asp:ListItem Value="C" Text="C.工程/技術/資訊類"></asp:ListItem>
                                <asp:ListItem Value="D" Text="D.業務幕僚類"></asp:ListItem>
                                <asp:ListItem Value="E" Text="E.行政幕僚類"></asp:ListItem>

                                <asp:ListItem Value="01" Text="業務"></asp:ListItem>
                                <asp:ListItem Value="02" Text="行政幕僚"></asp:ListItem>
                                <asp:ListItem Value="03" Text="工程"></asp:ListItem>
                                <asp:ListItem Value="04" Text="儲訓人員"></asp:ListItem>
                                <asp:ListItem Value="05" Text="管理職"></asp:ListItem>
                                <asp:ListItem Value="06" Text="關係企業"></asp:ListItem>
                            </aspxform:XDropDownList>
                        </div>
                     </div>
                     
                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm014_CheckItemTitle", "需求部門")%>
                            </div>
                            <div class="col-5 ContentB d-flex align-items-center">
                                <cc1:AutoComplete ID="atcDept" TextField="newFiled" ValueField="deptno"
                                    runat="server" SearchField="deptno,deptabbv,leader,leadername">
                                    <Columns>
                                        <cc1:AutoCompleteColumn BaseFieldName="cocode" HorizontalAlign="Center" Width="100px" Title="公司別" />
                                        <cc1:AutoCompleteColumn BaseFieldName="deptno" HorizontalAlign="Center" Width="120px" Title="部門編號" />
                                        <cc1:AutoCompleteColumn BaseFieldName="deptabbv" HorizontalAlign="Center" Width="100px" Title="部門名稱" />
                                        <cc1:AutoCompleteColumn BaseFieldName="leader" HorizontalAlign="Center" Width="100px" Title="主管工號" />
                                        <cc1:AutoCompleteColumn BaseFieldName="leadername" HorizontalAlign="Center" Width="100px" Title="主管名稱" />
                                    </Columns>
                                </cc1:AutoComplete>
                                <aspxform:XTextBox ID="txtDeptName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidGroupDeptNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidGroupDeptName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidLeader" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidLeaderName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>
                    <div class="row TBborder">
                         <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm014_CheckItemTitle", "對外職務名稱	")%>
                        </div>
                         <div class="col-10 ContentB BrText AlignL">
                            <aspxform:XTextBox ID="txtExtDutyScript" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                         </div>
                     </div>
                    <div class="row TBborder">
                         <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm014_CheckItemTitle", "內部職稱")%>
                        </div>
                         <div class="col-10 ContentB BrText AlignL">
                             <cc1:AutoComplete ID="atcDutyScript" TextField="dutyname" ValueField="dutyname" runat="server" SearchField="dutyno,dutyname">
                                </cc1:AutoComplete>
                         </div>
                     </div>
                    <div class="row TBborder">
                         <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm014_CheckItemTitle", "需求人數")%>
                        </div>
                         <div class="col-10 ContentB">
                             <aspxform:XTextBox ID="txtNeedQty" BorderWidth="1" BorderColor="#DCDCDC" runat="server"></aspxform:XTextBox>
                                 <aspxform:XLabel ID="XLabel31" runat="server" Text="人"></aspxform:XLabel>        
                             <aspxform:XRadioButtonList ID="rblItem1Id" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="1" id="Item1_1" type="radio" name="Item1IdOptions" Text="新增職缺"></asp:ListItem>
                                    <asp:ListItem Value="2" id="Item1_2" type="radio" name="Item1IdOptions" Text="遞補離職同仁"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                             <aspxform:XTextBox ID="XTextBox1" BorderWidth="1" BorderColor="#DCDCDC" runat="server"></aspxform:XTextBox>
                            <div Style="display: none">
                                   <aspxform:XTextBox ID="hidFormNeed" runat="server" HiddenInput="true" display="none"></aspxform:XTextBox>
            </div>
                         </div>
                     </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm014_Delegate", "工作地點")%>                           
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtJobAddress" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        </div>
                   
                        <div class="col-2 Title bg-gray">	
                            <span class="TableText font-red">*</span>
                            <%=PageLangs.Get("EForm014_OD", "年齡")%>                          
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtAgeS" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>~
                            <aspxform:XTextBox ID="txtAgeE" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm014_Delegate", "人員性質")%>
                        </div>
                        <div class="col-4 ContentB BrText AlignL">
                                <div class="col-12 tr-box">
                                  <aspxform:XTextBox ID="hidEmpTypeID" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XRadioButtonList ID="rblEmpType" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="1" id="rblEmpType_1" type="radio" name="EmpTypeOptions" Text="正式" Selected="True"></asp:ListItem>
                                    <asp:ListItem Value="2" id="rblEmpType_2" type="radio" name="EmpTypeOptions" Text="約聘"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                                </div>
                                <div class="col-12 tr-box AlignL">
                                    <aspxform:XDateTimePicker ID="dtpCT_SDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                            <div class="symbol">&nbsp;~&nbsp;</div>
                            <aspxform:XDateTimePicker ID="dtpCT_EDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                                  </div>
                        </div>
                        <div class="col-2 Title bg-gray">	
                            <span class="TableText font-red">*</span>
                            <%=PageLangs.Get("EForm014_OD", "性別")%>                          
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XDropDownList ID="ddlSex" runat="server">
                                <asp:ListItem Value="2" Text="不拘"></asp:ListItem>
                                <asp:ListItem Value="0" Text="男"></asp:ListItem>
                                <asp:ListItem Value="1" Text="女"></asp:ListItem>
                            </aspxform:XDropDownList>
                        </div>
                    </div>


                    <div class="row TBborder">
                         <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm014_CheckItemTitle", "相關工作經驗	")%>
                        </div>
                         <div class="col-10 ContentB BrText AlignL">
                             <div class="col-12 tr-box">
                             <aspxform:XRadioButtonList ID="rblItem2Id" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="1" id="rblItem2_1" type="radio" name="Item2IdOptions" Text="無經驗可"></asp:ListItem>
                                    <asp:ListItem Value="2" id="rblItem2_2" type="radio" name="Item2IdOptions" Text="需相關經驗"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                             <aspxform:XTextBox ID="XTextBox7" BorderWidth="1" BorderColor="#DCDCDC" runat="server" CssClass="w-50"></aspxform:XTextBox>
                            <aspxform:XLabel ID="XLabel1" runat="server" Text="年"></aspxform:XLabel>   
                             </div>
                             <div class="col-12 tr-box AlignL">
                                 <%=PageLangs.Get("EForm014_CheckItemTitle", "相關工作經驗說明：")%>
                             <aspxform:XTextBox ID="XTextBox9" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                 </div>

                         </div>
                     </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">                          
                            <%=PageLangs.Get("EForm014_remark", "工作內容")%>
                        </div>
                        <div class="col-10 ContentB">
                           <aspxform:XTextBox ID="txtRemark" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">                          
                            <%=PageLangs.Get("EForm014_remark", "其他條件")%>
                        </div>
                        <div class="col-10 ContentB">
                           <aspxform:XTextBox ID="XTextBox2" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">                          
                            <%=PageLangs.Get("EForm014_remark", "希望上班日")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <div class="col-10 ContentA AlignL">
                            <aspxform:XDropDownList ID="XDropDownList1" runat="server">
                                <asp:ListItem Value="0" Text=""></asp:ListItem>
                                <asp:ListItem Value="A" Text="不限"></asp:ListItem>
                                <asp:ListItem Value="B" Text="即時"></asp:ListItem>
                                <asp:ListItem Value="C" Text="兩周內"></asp:ListItem>
                                <asp:ListItem Value="D" Text="一個月內"></asp:ListItem>
                                <asp:ListItem Value="E" Text="可年後上班"></asp:ListItem>
                            </aspxform:XDropDownList>
                        </div>
                        </div>
                    </div>

                    </br>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm014_CheckItemTitle", "教育程度")%>
                        </div>
                        <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 tr-box AlignL">
                                <aspxform:XCheckBox ID="chkEducation1" runat="server" class="form-check-input" type="checkbox" checkedValue="7" />
                                <aspxform:XCheckBox ID="chkEducation2" runat="server" type="checkbox" checkedValue="1" class="form-check-input" />
                                <aspxform:XCheckBox ID="chkEducation3" runat="server" type="checkbox" checkedValue="2" class="form-check-input" />
                                <aspxform:XCheckBox ID="chkEducation4" runat="server" type="checkbox" checkedValue="6" class="form-check-input" />
                                <aspxform:XCheckBox ID="chkEducation5" runat="server" type="checkbox" checkedValue="3" class="form-check-input" />
                                <aspxform:XCheckBox ID="chkEducation6" runat="server" type="checkbox" checkedValue="4" class="form-check-input" />

                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">                          
                            <%=PageLangs.Get("EForm014_remark", "科系")%>
                        </div>
                        <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 ContentB">
                                <aspxform:XLabel ID="XLabel4" runat="server" Text="順位一" Style="width: 300px"></aspxform:XLabel>
                                <aspxform:XLabel ID="XLabel2" runat="server" Text="順位二" Style="width: 300px"></aspxform:XLabel>
                                <aspxform:XLabel ID="XLabel3" runat="server" Text="順位三" Style="width: 300px"></aspxform:XLabel>

                        </div>
                            <div class="col-12 ContentB ">
                            <aspxform:XDropDownList ID="ddlAnnounceRangeClassValue" runat="server"></aspxform:XDropDownList>
                            <aspxform:XDropDownList ID="XDropDownList3" runat="server"></aspxform:XDropDownList>
                            <aspxform:XDropDownList ID="XDropDownList4" runat="server"></aspxform:XDropDownList>
                        </div>
                            </div>
                        
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">                          
                            <%=PageLangs.Get("EForm014_remark", "語言能力")%>
                        </div>
                        <div class="col-10 ContentB">
                            <div class="col-4 ContentB ">
                                <aspxform:XLabel ID="XLabel5" runat="server" Text="英文"></aspxform:XLabel>
                                    <aspxform:XDropDownList ID="XDropDownList8" runat="server">
                                        <asp:ListItem Value="4" Text="不需要"></asp:ListItem>
                                        <asp:ListItem Value="1" Text="精通"></asp:ListItem>
                                        <asp:ListItem Value="2" Text="中等"></asp:ListItem>
                                        <asp:ListItem Value="3" Text="略懂"></asp:ListItem>                      
                                  </aspxform:XDropDownList>
                            </div>
                            <div class="col-4 ContentB ">
                                <aspxform:XLabel ID="XLabel6" runat="server" Text="日文"></aspxform:XLabel>
                            <aspxform:XDropDownList ID="XDropDownList5" runat="server">
                                        <asp:ListItem Value="4" Text="不需要"></asp:ListItem>
                                        <asp:ListItem Value="1" Text="精通"></asp:ListItem>
                                        <asp:ListItem Value="2" Text="中等"></asp:ListItem>
                                        <asp:ListItem Value="3" Text="略懂"></asp:ListItem>                      
                                  </aspxform:XDropDownList>
                                </div>
                            <div class="col-4 ContentB ">
                                <aspxform:XLabel ID="XLabel7" runat="server" Text="其他"></aspxform:XLabel>
                                <aspxform:XTextBox ID="XTextBox11" BorderWidth=1 BorderColor=#DCDCDC runat=server></aspxform:XTextBox>
                                </div>
                        </div>
                    </div>
                  

           <div class="row TBborder">
                        <div class="col-2 Title bg-gray">                          
                            <%=PageLangs.Get("EForm014_remark", "證照需求")%>
                        </div>
                        <div class="col-10 ContentB">
                           <aspxform:XTextBox ID="XTextBox8" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">                          
                            <%=PageLangs.Get("EForm014_remark", "電腦技能")%>
                        </div>
                        <div class="col-10 ContentB">
                           <aspxform:XTextBox ID="XTextBox10" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder" >
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm014_CheckItemTitle1", "是否接受身心障礙者？")%>
                        </div>
                        <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 ContentB">
                                <aspxform:XTextBox ID="hidCarportType" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XRadioButtonList ID="rblCarportType" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="Y" id="rblCarportType_1" name="MailTypeOptions" Text="是" Selected="True"></asp:ListItem>
                                    <asp:ListItem Value="N" id="rblCarportType_2" name="MailTypeOptions" Text="否" ></asp:ListItem>
                                </aspxform:XRadioButtonList>
                                </div>
                            <div class="col-12 ContentB">
                                <aspxform:XCheckBox ID="chkchkReport1" runat="server" checkedValue="1" class="form-check-input" />
                                <aspxform:XCheckBox ID="chkchkReport2" runat="server" checkedValue="1" class="form-check-input" />
                                <aspxform:XCheckBox ID="chkchkReport3" runat="server" checkedValue="1" class="form-check-input" />
                                <aspxform:XCheckBox ID="chkchkReport4" runat="server" checkedValue="1" class="form-check-input" />
                                <aspxform:XCheckBox ID="chkchkReport5" runat="server" checkedValue="1" class="form-check-input" />
                                <aspxform:XCheckBox ID="chkchkReport6" runat="server" checkedValue="1" class="form-check-input" />
                            </div>
                        </div>
                    </div>

                    
                   
                    <br />

                    <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="false"/>
                    <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="false" />
                    <uc3:uceSignHistory ID="uceSignHistory" runat="server" />
                    <uc3:uceFormComment ID="uceFormComment" runat="server" />
                    <br />


                    <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                    <uc3:uceFormApply ID="uceFormApply" runat="server" />
                </div>
            </section>
            <footer>
            </footer>
            <div>
            </div>
        </div>
        <uc3:loading id="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
		TOPCO.FnBeforeDraft = function (data) {
			//暫存前事件
		}

		TOPCO.FnBeforeSubmit = function (data) {
			//送件前事件
		}
		
		TOPCO.FnsReady.push(function () {
			//表單載入後事件
        });
    </script>
    </form>
</body>
</html>
