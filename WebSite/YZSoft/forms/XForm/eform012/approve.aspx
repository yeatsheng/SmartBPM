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
        var masterTable = "FRM012";
        var srv = new FRM012Service(_dbSrv);
<<<<<<< HEAD
        var formName = PageLangs.Get("eform012_FormName", "值星日誌");
        Title = formName;
        uceFormHeader.FormName = formName;
=======
        var formName = PageLangs.Get("EFormName_012", "值星日誌");
        Title = formName;
        uceFormHeader.FormName = formName;
        // 多國語處理
        //InitializeLang();
>>>>>>> master

        //lblDutyDate.XDataBind = lblDutyDate.GetBPMBindingString(masterTable);
        dtpDutyDate.XDataBind = dtpDutyDate.GetBPMBindingString(masterTable);//值星日期
        ddlDutyArea.XDataBind = ddlDutyArea.GetBPMBindingString(masterTable);
        chkCheckItem1.XDataBind = chkCheckItem1.GetBPMBindingString(masterTable);
        chkCheckItem2.XDataBind = chkCheckItem2.GetBPMBindingString(masterTable);
        chkCheckItem3.XDataBind = chkCheckItem3.GetBPMBindingString(masterTable);
        chkCheckItem4.XDataBind = chkCheckItem4.GetBPMBindingString(masterTable);
        chkCheckItem5.XDataBind = chkCheckItem5.GetBPMBindingString(masterTable);

        chkchkReport1.XDataBind = chkchkReport1.GetBPMBindingString(masterTable);
        chkchkReport2.XDataBind = chkchkReport2.GetBPMBindingString(masterTable);
        chkchkReport3.XDataBind = chkchkReport3.GetBPMBindingString(masterTable);
        chkchkReport4.XDataBind = chkchkReport4.GetBPMBindingString(masterTable);
        txtRemark.XDataBind = txtRemark.GetBPMBindingString(masterTable);//備註
        lblODEmpName.XDataBind = lblODEmpName.GetBPMBindingString(masterTable);
        lblDelegateEmpName.XDataBind = lblDelegateEmpName.GetBPMBindingString(masterTable);

    }

<<<<<<< HEAD
=======
    /// <summary>
    /// 初始化多語系
    /// </summary>
    private void InitializeLang()
    {

        ////使用人員名單
        //acEmp.Columns[0].Title = PageLangs.Get("EmpNo", acEmp.Columns[0].Title);
        //acEmp.Columns[1].Title = PageLangs.Get("ChineseName", acEmp.Columns[1].Title);
        //acEmp.Columns[2].Title = PageLangs.Get("EForm_CoSign_empnamee", acEmp.Columns[2].Title);

    }
>>>>>>> master
</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title><%=PageLangs.Get("eform012_FormName", "值星日誌")%></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css?20220608001">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js?20220624001"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <HEADER class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </HEADER>
            <SECTION class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR" runat="server" ReadOnly="true" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    <br/>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm012_DutyDate", "值星日期")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XDateTimePicker ID="dtpDutyDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" Enabled="false"/>
                            <%--<aspxform:XLabel ID="lblDutyDate" runat="server" Text="Label"></aspxform:XLabel>--%>
                        </div>
                        
                        <div class="col-2 Title bg-gray">	
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm012_DutyArea", "值星區域")%>

                        </div>
                        <div class="col-4 ContentA AlignL">
                            <div class="col-9">
                                        <div class="DownText">
                                            <aspxform:XDropDownList ID="ddlDutyArea" runat="server" Enabled="false" >
                                                <asp:ListItem Value="0" Text=""></asp:ListItem>
                                                <asp:ListItem Value="01" Text="台北-1F"></asp:ListItem>
                                                <asp:ListItem Value="02" Text="台北-2F"></asp:ListItem>
                                                <asp:ListItem Value="03" Text="台北-3F"></asp:ListItem>
                                                <asp:ListItem Value="04" Text="台北-4F"></asp:ListItem>
                                                <asp:ListItem Value="05" Text="台北-5F"></asp:ListItem>
                                                <asp:ListItem Value="06" Text="台北-6F"></asp:ListItem>
                                                <asp:ListItem Value="07" Text="台北-7F"></asp:ListItem>
                                                <asp:ListItem Value="08" Text="台北-8F"></asp:ListItem>
                                                <asp:ListItem Value="09" Text="台北-9F"></asp:ListItem>
                                                <asp:ListItem Value="10" Text="竹科-3F"></asp:ListItem>
                                                <asp:ListItem Value="11" Text="竹科-4F"></asp:ListItem>
                                                <asp:ListItem Value="12" Text="竹科-6F"></asp:ListItem>
                                                <asp:ListItem Value="13" Text="湖口"></asp:ListItem>
                                                <asp:ListItem Value="14" Text="其他"></asp:ListItem>
                                            </aspxform:XDropDownList>
                                        </div>
                                    </div>
                        </div>
                    </div>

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
                            <%=PageLangs.Get("EForm012_CheckItemTitle", "檢查項目")%>
                        </div>
                         <div class="col-10 ContentB BrText AlignL">
                             <div class="col-12 tr-box AlignL">
                                 <div class="form-check form-check-inline">
                                     <span>
                                         <aspxform:XCheckBox ID="chkCheckItem1" runat="server" checkedValue="1" class="form-check-input" Enabled="false" OnSelectedIndexChanged="XCheckBoxList1_SelectedIndexChanged" />
                                         <label class="form-check-label" for="inlineCheckbox1" style="opacity: 1;"><%=PageLangs.Get("EForm012_CheckItem1", "空調開關")%></label>
                                     </span>
                                 </div>
                                 <div class="form-check form-check-inline">
                                     <span>
                                         <aspxform:XCheckBox ID="chkCheckItem2" runat="server" checkedValue="1" class="form-check-input" Enabled="false" />
                                         <label class="form-check-label" for="inlineCheckbox2" style="opacity: 1;"><%=PageLangs.Get("EForm012_CheckItem2", "門窗上鎖")%></label>
                                     </span>
                                 </div>
                                 <div class="form-check form-check-inline">
                                     <span>
                                         <aspxform:XCheckBox ID="chkCheckItem3" runat="server" checkedValue="1" class="form-check-input" Enabled="false" />
                                         <label class="form-check-label" for="inlineCheckbox3" style="opacity: 1;"><%=PageLangs.Get("EForm012_CheckItem3", "電腦、印表機電源")%></label>
                                     </span>
                                 </div>
                                 <div class="form-check form-check-inline">
                                     <span>
                                         <aspxform:XCheckBox ID="chkCheckItem4" runat="server" checkedValue="1" class="form-check-input" Enabled="false" />
                                         <label class="form-check-label" for="inlineCheckbox3" style="opacity: 1;"><%=PageLangs.Get("EForm012_CheckItem4", "其他設備電源開關")%></label>
                                     </span>
                                 </div>
                                 <div class="form-check form-check-inline">
                                     <span>
                                         <aspxform:XCheckBox ID="chkCheckItem5" runat="server" checkedValue="1" Enabled="false" />
                                         <label class="form-check-label" for="inlineCheckbox3" style="opacity: 1;"><%=PageLangs.Get("EForm012_CheckItem5", "點收公務卡")%></label>
                                     </span>
                                 </div>
                             </div>
                         </div>
                    </div>

                    <div class="row TBborder" >
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm012_CheckItemTitle", "庶務問題回報")%>
                        </div>
                        <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 tr-box AlignL">
                                <div class="form-check form-check-inline">
                                    <span>
                                    <aspxform:XCheckBox ID="chkchkReport1" runat="server" checkedValue="1" class="form-check-input" Enabled="false"/>
                                    <label class="form-check-label" ><%=PageLangs.Get("EForm012_ckReport1", "設備損壞")%></label>
                                </span>
                                        </div>
                                <div class="form-check form-check-inline">
                                    <span>
                                    <aspxform:XCheckBox ID="chkchkReport2" runat="server" checkedValue="1" class="form-check-input" Enabled="false"/>
                                    <label class="form-check-label" ><%=PageLangs.Get("EForm012_ckReport2", "耗材補充")%></label>
                                </span>
                                        </div>
                                <div class="form-check form-check-inline">
                                    <span>
                                    <aspxform:XCheckBox ID="chkchkReport3" runat="server" checkedValue="1" class="form-check-input" Enabled="false"/>
                                    <label class="form-check-label" ><%=PageLangs.Get("EForm012_ckReport3", "其他")%></label>
                                    <label class="TableText font-red"><%=PageLangs.Get("EForm012_ckReport4Mark", "（回報行政部門主管）")%></label>
                                </span>
                                        </div>
                            </div>
                        </div>
                    </div>

                    <div class="row TBborder not007 reject-control" >
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm012_", "大樓結構問題回報")%>
                        </div>
                        <div class="col-10 ContentB BrText">
                            <div class="col-12 tr-box">
                                <div class="form-check form-check-inline">
                                    <span>
                                    <aspxform:XCheckBox ID="chkchkReport4" runat="server" type="checkbox" checkedValue="1" class="form-check-input" Enabled="false"/>
                                    <label class="form-check-label" ><%=PageLangs.Get("EForm012_ckReport4", "回報資產管理中心主管")%></label>                                  
                                    <label class="TableText font-red"><%=PageLangs.Get("EForm012_CheckItemMark", "（問題說明請詳細備註）")%></label>
                                </span>
                                        </div>
                            </div>
                            
                        </div>
                    </div>
                    
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">                          
                            <%=PageLangs.Get("EForm012_remark", "備註")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtRemark" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" Enabled="false"></aspxform:XTextBox>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm012_Delegate", "委託人員")%>
                            
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <div class="col-9">
                                <aspxform:XLabel ID="lblDelegateEmpName" runat="server" Text="Label"></aspxform:XLabel>                             
                            </div>
                        </div>
                   
                        <div class="col-2 Title bg-gray">	
                            <span class="TableText font-red">*</span>
                            <%=PageLangs.Get("EForm012_OD", "值星主管")%>                          
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <div class="col-9">
                                    <aspxform:XLabel ID="lblODEmpName" runat="server"></aspxform:XLabel>                                  
                                    <%--<input type="hidden" id="hfAcSelectCocodeCacheName" runat="server" />--%>
                            </div>
                        </div>
                    </div>

                    <h2 class="CenterTitle font-red"><%=PageLangs.Get("EForm012_selectOD", "1.請於「送件」點選當周之值星主管")%></h2>
                 
                    <div class="mt-4">
                    <!-- 各表單內容 -->
                    <%--<uc3:ucSelectCoSign id="ucSelectCoSign" runat="server" ReadOnly="true"></uc3:ucSelectCoSign>--%>
                    <uc3:uceFormFileUpload id="uceFormFileUpload" runat="server" ReadOnly="true"></uc3:uceFormFileUpload>
                    <uc3:ucUsereFormHistory id="ucUsereFormHistory" runat="server" ReadOnly="true"></uc3:ucUsereFormHistory>
                    <uc3:uceSignHistory id="uceSignHistory" runat="server"></uc3:uceSignHistory>
                    <uc3:uceFormComment id="uceFormComment" runat="server"></uc3:uceFormComment>
                    <uc3:ucFlowMetro id="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                    <uc3:uceFormApply id="uceFormApply" runat="server"></uc3:uceFormApply>
                        </div>
                </div>
            </SECTION>
            <FOOTER>
            </FOOTER>
            <div>
            </div>
        </div>
        <uc3:loading id="ucLoading" runat="server"></uc3:loading>
        
    </form>
</body>
</html>
