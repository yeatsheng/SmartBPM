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
        var masterTable = "FRM106";
        var srv = new FRM106Service(_dbSrv);
        var formName = PageLangs.Get("eform106_FormName", "合約撰擬及審閱單");
        Title = formName;
        uceFormHeader.FormName = formName;

        // 多國語處理
        //InitializeLang();


        ddlSalesmanEmpNo.XDataBind = ddlSalesmanEmpNo.GetBPMBindingString(masterTable);//負責業務
        rblContractRequirementId.XDataBind = rblContractRequirementId.GetBPMBindingString(masterTable);//需求
        rblOurSideIdentityId.XDataBind = rblOurSideIdentityId.GetBPMBindingString(masterTable);//對方身分
        rblContractTypeId.XDataBind = rblContractTypeId.GetBPMBindingString(masterTable);//文件
        rblContractTargetId.XDataBind = rblContractTargetId.GetBPMBindingString(masterTable);//標的
        //（1 + A）區塊
        //rbl1ATransPatternId.XDataBind = rbl1ATransPatternId.GetBPMBindingString(masterTable);//交易態樣
        //txt1ATransPattern_OtherDesc.XDataBind = txt1ATransPattern_OtherDesc.GetBPMBindingString(masterTable);
        //txt1AProductName.XDataBind = txt1AProductName.GetBPMBindingString(masterTable);
        //txtSupplier.XDataBind = txtSupplier.GetBPMBindingString(masterTable);
        //rblDeliveryDatePriceId.XDataBind = rblDeliveryDatePriceId.GetBPMBindingString(masterTable);
        txtBlockPaymentTerms1A.XDataBind = txtBlockPaymentTerms1A.GetBPMBindingString(masterTable);//付款條件
        
        chkQualityBasis1AId.XDataBind = chkQualityBasis1AId.GetBPMBindingString(masterTable);
        //chk1AOurResponsibilitiesId_1.XDataBind = chk1AOurResponsibilitiesId_1.GetBPMBindingString(masterTable);//我方責任事項
        //chk1AOurResponsibilitiesId_2.XDataBind = chk1AOurResponsibilitiesId_2.GetBPMBindingString(masterTable);//我方責任事項
        //chk1AOurResponsibilitiesId_3.XDataBind = chk1AOurResponsibilitiesId_3.GetBPMBindingString(masterTable);//我方責任事項
        //chk1AOurResponsibilitiesId_4.XDataBind = chk1AOurResponsibilitiesId_4.GetBPMBindingString(masterTable);//我方責任事項

        //txt1AQualityBasis_OtherDesc.XDataBind = txt1AQualityBasis_OtherDesc.GetBPMBindingString(masterTable);//品質依據其他說名
        Bind(srv);
    }
    /// <summary>
    /// 資料繫結
    /// </summary>
    private void Bind(FRM106Service srv)
    {
        //LoginUser.CoCode = "";
        ////委託人function
        //atcDelegate.DataSource = srv.GetDelegate();//service裡面的sql
        //atcDelegate.DataBind();
        ////值星主管function
        //atcOD.DataSource = srv.GetOD(LoginUser.UserID);
        //atcOD.DataBind();

    }

</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title><%=PageLangs.Get("EFormName_106", "合約撰擬及審閱單")%></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css?20220713001">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js?20220624001"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <SECTION class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR1" runat="server" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    <br/>

                    <!--主要欄位-->
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm012_DutyDate", "負責業務")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XDropDownList ID="ddlSalesmanEmpNo" runat="server" >
                                <%--<asp:ListItem Value="0" Text="請選擇"></asp:ListItem>
                                <asp:ListItem Value="1" Text="停車位申請單"></asp:ListItem>
                                <asp:ListItem Value="2" Text="台北汽車臨停申請單"></asp:ListItem>--%>
                                
                            </aspxform:XDropDownList>
                        </div>
                        
                        <div class="col-2 Title bg-gray">	
                            <%=PageLangs.Get("EForm012_DutyArea", "系統自動帶出分機")%>
                        </div>
                        <div class="col-4 ContentA AlignL">

                        </div>
                    </div>

                    <div class="row TBborder" >
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm054_CarClass", "需求")%>
                        </div>
                        <div class="col-10 ContentB" id="divCarClassRadio">
                            <aspxform:XTextBox ID="disContractRequirementId" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XRadioButtonList ID="rblContractRequirementId" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem Value="2" id="rblContractRequirementId_2" type="radio" name="ContractRequirementIdOptions" Text="既有合約（續約、增補）" Selected="True"></asp:ListItem>
                                <asp:ListItem Value="1" id="rblContractRequirementId_1" type="radio" name="ContractRequirementIdOptions" Text="新約審閱、新約撰寫"></asp:ListItem>
                            </aspxform:XRadioButtonList>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm012_DutyArea", "簽約人")%>
                        </div>
                        <div class="col-10 ContentB">           
                            <div class="col-12 MB5">                               
                                <table class="table table-bordered" >
                                <thead class="table-secondary">
                                <tr>
                                    <th class="tg-0pky" style="width:10%; background-color: #DCDCDC""><%=PageLangs.Get("EForm012_DutyArea", "我方")%></th>
                                    <th class="tg-0pky"><%=PageLangs.Get("EForm012_DutyArea", "(系統依表單別自動帶入)")%></th>
                                    <th class="tg-0pky" > 
                                        <aspxform:XCheckBoxList ID="chkOurSideItem_1" runat="server"></aspxform:XCheckBoxList>正確</th>
                                    <th class="tg-0pky" >  
                                    <aspxform:XCheckBoxList ID="chkOurSideItem_2" runat="server"></aspxform:XCheckBoxList>關企共簽</th>
                                </tr>
                                </thead>
                                <tbody>
                                <tr>
                                    <td class="tg-0pky " rowspan="3"  style="width:10%; background-color: #DCDCDC">對方</td>
                                    <td class="tg-0pky " style="width:30%;">統編/統一社會信用代碼/身分證</td>
                                    <td class="tg-0pky ">全名</td>
                                    <td class="tg-0pky ">對方身分</td>
                                </tr>
                                <tr class="bg-white">
                                    <td class="tg-0pky ">
                                       <aspxform:XTextBox ID="txtDocumentName" runat="server" Rows="3" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" style="height:100px;"></aspxform:XTextBox>
                                    </td>
                                    <td class="tg-0pky ">
                                        <aspxform:XTextBox ID="txtRemark" runat="server" Rows="3" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" style="height:100px;"></aspxform:XTextBox>
                                    </td>
                                    <td class="tg-0pky" >
                                        <aspxform:XRadioButtonList ID="rblOurSideIdentityId" runat="server" RepeatDirection="Vertical" BorderColor="#DCDCDC" BorderWidth="1" Rows="3">
                                                <asp:ListItem Value="1" id="rblOurSideIdentityId_1" type="radio" name="OurSideIdentityOptions" Text="客戶、業主、總包" Selected="True"></asp:ListItem>
                                                <asp:ListItem Value="2" id="rblOurSideIdentityId_2" type="radio" name="OurSideIdentityOptions" Text="供應商、原廠、下包"></asp:ListItem>
                                                <asp:ListItem Value="3" id="rblOurSideIdentityId_3" type="radio" name="OurSideIdentityOptions" Text="租賃權利人（房東、設備所有權人）"></asp:ListItem>
                                                <asp:ListItem Value="4" id="rblOurSideIdentityId_4" type="radio" name="OurSideIdentityOptions" Text="銀行、投資相關"></asp:ListItem>
                                                <asp:ListItem Value="5" id="rblOurSideIdentityId_5" type="radio" name="OurSideIdentityOptions" Text="通路商"></asp:ListItem>
                                                <asp:ListItem Value="6" id="rblOurSideIdentityId_6" type="radio" name="OurSideIdentityOptions" Text="其他"></asp:ListItem>
                                            </aspxform:XRadioButtonList>
                             
                                    </td>
                                    
                                </tr>
                                <tr >
                                    <td  colspan="3">(對方多人時，自增欄位)</td> 
                                </tr>
                                </tbody>
                                </table>                           
                            </div>
                       </div>
                    </div>
                  
                    <div class="row TBborder" >
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm054_CarClass", "文件")%>
                        </div>
                        <div class="col-10 ContentB" id="divContractTypeId">
                            <aspxform:XTextBox ID="XTextBox1" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XRadioButtonList ID="rblContractTypeId" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem Value="1" id="rblContractTypeId_1" type="radio" name="ContractTypeIdOptions" Text="保密合約" Selected="True"></asp:ListItem>
                                <asp:ListItem Value="2" id="rblContractTypeId_2" type="radio" name="ContractTypeIdOptions" Text="非保密合約，請填寫完整正確合約名稱"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                            <aspxform:XTextBox ID="txtContractName" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>

                    <div class="row TBborder" >
                        <div class="col-2 Title bg-gray" >
                            <%=PageLangs.Get("EForm054_CarClass", "標的")%>
                        </div>
                        <div class="col-10 ContenC" id="divContractTargetId" >
                            <aspxform:XRadioButtonList ID="rblContractTargetId" runat="server" RepeatDirection="Vertical" >                              
                                <asp:ListItem Value="A" id="rblContractTargetId_1" type="radio" name="ContractTargetOptions" Text="產品、材料、設備" Selected="True"></asp:ListItem>
                                <asp:ListItem Value="B" id="rblContractTargetId_2" type="radio" name="ContractTargetOptions" Text="工程（包括拆分的材料包）"></asp:ListItem>
                                <asp:ListItem Value="C" id="rblContractTargetId_3" type="radio" name="ContractTargetOptions" Text="顧問、勞務（例如環評環測、物流倉儲、廢棄物清除、維護保養、產學合作等）" ></asp:ListItem>
                                <asp:ListItem Value="D" id="rblContractTargetId_4" type="radio" name="ContractTargetOptions" Text="租賃建物、土地、設備等"></asp:ListItem>
                                <asp:ListItem Value="E" id="rblContractTargetId_5" type="radio" name="ContractTargetOptions" Text="銀行、投資相關" ></asp:ListItem>
                                <asp:ListItem Value="F" id="rblContractTargetId_6" type="radio" name="ContractTargetOptions" Text="其他" ></asp:ListItem>
                            </aspxform:XRadioButtonList>
<%--                            <aspxform:XTextBox ID="XTextBox2" runat="server" CssClass="w-10" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>--%>
                        </div>
                    </div>



                    <div class="table-responsive" id="div_1A">
                    <!--名細區塊（1 + A）區塊-->
                    <div class="row TBborder" >
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm054_CarClass", "交易態樣")%>
                        </div>
                        <div class="col-10 ContentB" id="div1ATransPatternId">
                            <aspxform:XTextBox ID="XTextBox2" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XRadioButtonList ID="rbl1ATransPatternId" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem Value="1" id="rbl1ATransPatternId_1" type="radio" name="ContractRequirementIdOptions" Text="現品銷售" Selected="True"></asp:ListItem>
                                <asp:ListItem Value="2" id="rbl1ATransPatternId_2" type="radio" name="ContractRequirementIdOptions" Text="寄售"></asp:ListItem>
                                <asp:ListItem Value="3" id="rbl1ATransPatternId_3" type="radio" name="ContractRequirementIdOptions" Text="代工"></asp:ListItem>
                                <asp:ListItem Value="4" id="rbl1ATransPatternId_4" type="radio" name="ContractRequirementIdOptions" Text="其他"></asp:ListItem>
                            </aspxform:XRadioButtonList>
                            <aspxform:XTextBox ID="txt1ATransPattern_OtherDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>

                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "產品名（大類通稱，非料號）")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txt1AProductName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "供應商")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtSupplier" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder" >
                        <div class="col-2 Title bg-gray" >
                            <%=PageLangs.Get("EForm106_CarClass", "交期、價格")%>
                        </div>
                        <div class="col-10 ContenC" >
                            <aspxform:XRadioButtonList ID="rblDeliveryDatePriceId" runat="server" RepeatDirection="Vertical" >                              
                                <asp:ListItem Value="1" id="rblDeliveryDatePriceId_1" type="radio" name="DeliveryDatePriceIdOptions" Text="長期合約，依各訂單" Selected="True"></asp:ListItem>
                                <asp:ListItem Value="2" id="rblDeliveryDatePriceId_2" type="radio" name="DeliveryDatePriceIdOptions" Text="單次交易合約，交貨日"></asp:ListItem>
                                <asp:ListItem Value="3" id="rblDeliveryDatePriceId_3" type="radio" name="DeliveryDatePriceIdOptions" Text="其他" ></asp:ListItem>
                            </aspxform:XRadioButtonList>
                            <aspxform:XTextBox ID="XTextBox3" runat="server" BorderColor="#DCDCDC" BorderWidth="1">交貨日</aspxform:XTextBox>
                            <aspxform:XTextBox ID="XTextBox4" runat="server" BorderColor="#DCDCDC" BorderWidth="1">位稅金額</aspxform:XTextBox>
                            <aspxform:XTextBox ID="XTextBox5" runat="server" BorderColor="#DCDCDC" BorderWidth="1">其他</aspxform:XTextBox>
                        </div>
                    </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "付款條件")%>
                            </div>
                            <div class="col-10 ContentB"> 
                                <aspxform:XTextBox ID="txtBlockPaymentTerms1A" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "我方責任事項 ")%>
                            </div>
                            <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 tr-box AlignL">
                                <%--<aspxform:XCheckBox ID="chk1AOurResponsibilitiesId_1" runat="server" class="form-check-input" type="checkbox" checkedValue="1" />
                                <aspxform:XCheckBox ID="chk1AOurResponsibilitiesId_2" runat="server" type="checkbox" checkedValue="2" class="form-check-input" />
                                <aspxform:XCheckBox ID="chk1AOurResponsibilitiesId_3" runat="server" type="checkbox" checkedValue="3" class="form-check-input" />
                                <aspxform:XCheckBox ID="chk1AOurResponsibilitiesId_4" runat="server" type="checkbox" checkedValue="4" class="form-check-input" />--%>
                            </div>
                        </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "品質依據 ")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XCheckBoxList ID="chkQualityBasis1AId" runat="server" RepeatDirection="Horizontal">
                                        <asp:ListItem Text="規格書" Value="1" />
                                        <asp:ListItem Text="訂單" Value="2" />
                                        <asp:ListItem Text="其他" Value="3" />
                                     </aspxform:XCheckBoxList>
                                    <aspxform:XTextBox ID="txt1AQualityBasis_OtherDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "如為寄庫交易，客戶領用期限")%>
                            </div>
                            <div class="col-10 ContentB">

                            </div>
                        </div>

                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "是否設定我方總賠償責任上限")%>
                            </div>
                            <div class="col-10 ContentB">

                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "其他說明事項（如有）")%>
                            </div>
                            <div class="col-10 ContentB">

                            </div>
                        </div>


                    </div>

                    <div class="table-responsive" id="div_1B">
                    <!--名細區塊（1 + B）區塊-->
                        <div class="row TBborder" >
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm106_CarClass", "工程名稱")%>
                        </div>
                        <div class="col-10 ContentB" >
                            <aspxform:XTextBox ID="txtProjectName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        </div>
                    </div>

                        <div class="row TBborder" >
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm106_CarClass", "共同投標、聯合承攬")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XRadioButtonList ID="rblIsJointBidding" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem Value="Y" id="rblIsJointBidding_1" type="radio" name="IsJointBiddingOptions" Text="是" Selected="True"></asp:ListItem>
                                <asp:ListItem Value="N" id="rblIsJointBidding_2" type="radio" name="IsJointBiddingOptions" Text="否"></asp:ListItem>
                            </aspxform:XRadioButtonList>
                            <span class="font-red">*<%=PageLangs.Get("EForm106_CarClass", "提醒向財務申請背書保證額度")%></span>
                        </div>
                    </div>
                        <div class="row TBborder" >
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm106_CarClass", "業主訂單、得標通知")%>
                        </div>
                        <div class="col-10 ContentB" >
                        </div>
                    </div>

                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "我方責任事項（可複選）")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XCheckBoxList ID="XCheckBoxList1" runat="server" RepeatDirection="Horizontal" >
                                        <asp:ListItem Text="設計" Value="1" />
                                        <asp:ListItem Text="材料採購 " Value="2" />
                                        <asp:ListItem Text="施工" Value="3" />
                                        <asp:ListItem Text="太陽能核備作業辦理" Value="4" />
                                        <asp:ListItem Text="保固（期間_______）" Value="5" />
                                     </aspxform:XCheckBoxList>
                                    <aspxform:XLabel ID="XLabel1" runat="server" Text="[上傳報價單]"></aspxform:XLabel>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm106_CarClass", "工期")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XLabel ID="XLabel3" runat="server" Text="開工日"></aspxform:XLabel></br>
                                <aspxform:XDateTimePicker ID="dtpEffectDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                                <aspxform:XLabel ID="XLabel2" runat="server" Text="完工日"></aspxform:XLabel></br>
                                <aspxform:XDateTimePicker ID="XDateTimePicker1" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                                <aspxform:XLabel ID="XLabel4" runat="server" Text="試車期"></aspxform:XLabel></br>
                                <aspxform:XDateTimePicker ID="XDateTimePicker2" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                                <aspxform:XLabel ID="XLabel5" runat="server" Text="預計驗收通過日"></aspxform:XLabel></br>
                                <aspxform:XDateTimePicker ID="XDateTimePicker3" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                                    
                            </div>
                        </div>


                         <div class="row TBborder" >
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm106_CarClass", "目前工程進度")%>
                        </div>
                        <div class="col-10 ContentB" >
                        </div>
                    </div>
                        <div class="row TBborder" >
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm106_CarClass", "「未稅」總價")%>
                        </div>
                        <div class="col-10 ContentB" >
                        </div>
                    </div>

                    <div class="row TBborder" >
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm054_CarClass", "計價模式")%>
                        </div>
                        <div class="col-10 ContentB" >
                            
                            <aspxform:XRadioButtonList ID="rblPricingModelId" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem Value="1" id="rblPricingModelId_1" type="radio" name="PricingModelIdOptions" Text="固定總價" Selected="True"></asp:ListItem>
                                <asp:ListItem Value="2" id="rblPricingModelId_2" type="radio" name="PricingModelIdOptions" Text="固定單價＋實作實算"></asp:ListItem>
                                <asp:ListItem Value="3" id="rblPricingModelId_3" type="radio" name="PricingModelIdOptions" Text="實際發包成本＋管理利潤"></asp:ListItem>
                                <asp:ListItem Value="4" id="rblPricingModelId_4" type="radio" name="PricingModelIdOptions" Text="其他"></asp:ListItem>

                            </aspxform:XRadioButtonList>
                            <aspxform:XTextBox ID="XTextBox7" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>

                        <div class="row TBborder" >
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm054_CarClass", "付款條件 ")%>
                        </div>
                        <div class="col-10 ContentB" >
                            
                            <aspxform:XTextBox ID="XTextBox8" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>

                        <div class="row TBborder" >
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm054_CarClass", "業主付款項目 ")%>
                        </div>
                        <div class="col-10 ContentB" >
                            <aspxform:XRadioButtonList ID="rblIsHasOwnerPaymentItem" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem Value="NO" id="rblIsHasOwnerPaymentItem_N" type="radio" name="IsHasOwnerPaymentItemOptions" Text="無" Selected="True"></asp:ListItem>
                                <asp:ListItem Value="YES" id="rblIsHasOwnerPaymentItem_Y" type="radio" name="IsHasOwnerPaymentItemOptions" Text="有"></asp:ListItem>   
                            </aspxform:XRadioButtonList>
                            <aspxform:XTextBox ID="XTextBox6" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>



                        </div>


                    <div class="mt-4">
                    <!-- 各表單內容 -->
                    <uc3:ucSelectCoSign id="ucSelectCoSign" runat="server"></uc3:ucSelectCoSign>
                    <uc3:uceFormFileUpload id="uceFormFileUpload" runat="server"></uc3:uceFormFileUpload>
                    <uc3:ucUsereFormHistory id="ucUsereFormHistory" runat="server"></uc3:ucUsereFormHistory>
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
                <input type="hidden" id="hfJsonFormData" runat="server">
                 <input type="hidden" id="hfBpStation" runat="server">
                <input type="hidden" id="Hidden1" runat="server">
            </div>

            <div>
                <input type="hidden" id="hfTempDataDid" runat="server">
                <input type="hidden" id="hfTempData" runat="server">
                <input type="hidden" id="hfDataPid" runat="server">
                <input type="hidden" id="hfDataTid" runat="server">
                <input type="hidden" id="hfIsReject" runat="server">
            </div>
            <div>
            </div>
        </div>
        <uc3:loading id="ucLoading" runat="server"></uc3:loading>

    </form>
        <script type="text/javascript">
            $(document).ready(function () {
                //必填欄位
                validateMsg = {
                    txtFormNameValue: '<%= PageLangs.Get("EFormName_054","停車位申請單/台北汽車臨停申請單") %>',
                txtFormName1Value: '<%= PageLangs.Get("EForm054_FormName1Value","停車位申請單") %>',
                txtFormName2Value: '<%= PageLangs.Get("EForm054_FormName2Value","台北汽車臨停申請單") %>',
                ddlAnnounceRangeValue: '<%= PageLangs.Get("EForm054_AnnounceRangeValue","請選擇申請種類") %>',
                rblCarClassValue: '<%= PageLangs.Get("EForm054_CarClassValue","請選擇車輛類別") %>',
                txtCarTypeValue: '<%= PageLangs.Get("EForm054_CarTypeValue","請填寫車輛型式") %>',
                errCarportType: '<%= PageLangs.Get("EForm054_CarportType","收費停車位，申請時間為每年12月1日~20日或6月1日~20日。") %>',
                errCarportTypeTEST: '<%= PageLangs.Get("EForm054_CarportTypeTEST","測試收費停車日期限制") %>',
                ddlCarTypeValue: '<%= PageLangs.Get("EForm054_CarTypeValue","請選擇車輛型式") %>',
                txtCarCCValue: '<%= PageLangs.Get("EForm054_CarCCValue","請填寫排氣量") %>',
                txtCarNOValue: '<%= PageLangs.Get("EForm054_CarNOValue","請填車輛牌照號碼") %>',
                txtCarColorValue: '<%= PageLangs.Get("EForm054_CarColorValue","請填寫顏色") %>',

            };


        });
        </script>
    <script src="../../scripts/eForm/eform106.js?20230428001"></script>
</body>
</html>
