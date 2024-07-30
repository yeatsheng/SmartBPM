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
        var masterTable = "FRM073";
        var d1Table = "FRM073_D1";
        var formData = GetFormData<Form073Data>();
        var srv = new FRM073Service(_dbSrv);
        var cocode = LoginUser.CoCode;
        if (formData != null)
        {
            cocode = formData.APP_EFORM_COMMON.Cocode;
        }
        uceFormHeader.FormName =  PageLangs.Get("eform073_FormName", "福利商品申請單");
        lblSubsidyYearTitle.InnerText = PageLangs.Get("eform073_SubsidyYear", "補助年度");
        lblEffectDateTitle.InnerText = PageLangs.Get("eform073_EffectDate", "生效日期");
        lblAmountTotalTitle.InnerText = PageLangs.Get("eform073_AmountTotal", "總額度");
        lblAmountApplyTitle.InnerText = PageLangs.Get("eform073_AmountApply", "申請中額度");
        lblAmountRemainTitle.InnerText = PageLangs.Get("eform073_AmountRemain", "年度剩餘額度");
        lblSubsidySupportTitle.InnerText = PageLangs.Get("eform073_SubsidySupport", "福利金補助金額");
        lblSalarySupportTitle.InnerText = PageLangs.Get("eform073_SalarySupport", "薪資扣款金額");
        lblPurchaseTotalAmountTitle.InnerText = PageLangs.Get("eform073_PurchaseTotalAmount", "總購買金額");
        lblData_TypeTitle.InnerText = PageLangs.Get("eform073_Data_Type", "商品類別");

        lblProductNoTitle.InnerText = PageLangs.Get("eform073_ProductNo", "料號");
        lblProductNameTitle.InnerText = PageLangs.Get("eform073_ProductName", "品名");
        lblProductPriceTitle.InnerText = PageLangs.Get("eform073_ProductPrice", "單價");
        lblNumTitle.InnerText = PageLangs.Get("eform073_PurchasetAmount", "數量");
        lblMoneyTitle.InnerText = PageLangs.Get("eform073_PurchasetTotal", "金額");

        lblDeferNote1.InnerText = PageLangs.Get("eform073_Desc", "注意事項：");
        lblDeferNote2.InnerText = PageLangs.Get("eform073_DeferNote1", "1.額度明細請見員工網站褔委會");
        lblDeferNote3.InnerText = PageLangs.Get("eform073_DeferNote2", "2.生效日期及褔利補助分類，請見員工網站褔委會");
        lblDeferNote4.InnerText = PageLangs.Get("eform073_DeferNote3", "3.當年度內離職員工，需視離職當月已使用金額數，依比例計算是否需退還福委會");
        lblDeferNote5.InnerText = PageLangs.Get("eform073_DeferNote4", "4.員工福利金於每月1號及15號為表單統計截止日，截止日統計後作業時間約2-3 周，即將申請員工福利金撥入安永鮮物會員口袋錢包中，匯入完成後發送系統通知信件，請收到通知信件後再至實體門市使用。福利金點數僅限安永鮮物實體門市使用，如有相關問題可洽");

        lblSubsidyYear.XDataBind = lblSubsidyYear.GetBPMBindingString(masterTable);
        hidEffectDate.XDataBind = hidEffectDate.GetBPMBindingString(masterTable);
        lblAmountTotal.XDataBind = lblAmountTotal.GetBPMBindingString(masterTable);
        lblAmountApply.XDataBind = lblAmountApply.GetBPMBindingString(masterTable);
        lblAmountRemain.XDataBind = lblAmountRemain.GetBPMBindingString(masterTable);
        lblSubsidySupport.XDataBind = lblSubsidySupport.GetBPMBindingString(masterTable);
        lblSalarySupport.XDataBind = lblSalarySupport.GetBPMBindingString(masterTable);
        lblPurchaseTotalAmount.XDataBind = lblPurchaseTotalAmount.GetBPMBindingString(masterTable);
        ddlData_Type.XDataBind = ddlData_Type.GetBPMBindingString(masterTable);
        hidData_TypeName.XDataBind = hidData_TypeName.GetBPMBindingString(masterTable);

        tableD1.SetGridAttr(d1Table);
        lblProductNo.XDataBind = lblProductNo.GetBPMBindingString(d1Table);
        lblProductName.XDataBind = lblProductName.GetBPMBindingString(d1Table);
        lblProductPrice.XDataBind = lblProductPrice.GetBPMBindingString(d1Table);
        txtPurchasetAmount.XDataBind = txtPurchasetAmount.GetBPMBindingString(d1Table);
        hidPurchasetTotal.XDataBind = hidPurchasetTotal.GetBPMBindingString(d1Table);
       // hid2PurchasetAmount.XDataBind = hid2PurchasetAmount.GetBPMBindingString(d1Table);

        //單頭資料初始
        if (formData==null)
        {
            var DB073 = srv.GetSubsidyMoney(cocode, LoginUser.UserID);
            if (DB073.Rows.Count > 0)
            {
                var AmountRemain = Convert.ToInt32(DB073.Rows[0]["this_amt"].ToString()) - Convert.ToInt32(DB073.Rows[0]["conf_amt"].ToString());//年度剩餘額度
                //剩餘額度大於等於總購買金額，則顯示總購買金額//年度剩餘額度小於總購買金額，則顯示年度剩餘額度
                var SubsidySupport = (0).ToString();
                //總購買金額 – 福利金補助金額
                var SalarySupport = (0).ToString();
                //單身福利商品總金額
                var PurchaseTotalAmount = (0).ToString();
                lblSubsidyYear.Text = DB073.Rows[0]["YY"].ToString();
                if (!String.IsNullOrEmpty(DB073.Rows[0]["BEGIN_Date"].ToString()))
                {
                    string BEGIN_Date = DB073.Rows[0]["BEGIN_Date"].ToString();
                    lblEffectDateTemp.Text = BEGIN_Date.Substring(0, 4) + "/" + BEGIN_Date.Substring(4, 2) + "/" + BEGIN_Date.Substring(6, 2);
                }
                lblAmountTotal.Text = DB073.Rows[0]["this_amt"].ToString();
                lblAmountApply.Text = DB073.Rows[0]["ship_amt"].ToString();
                lblAmountRemain.Text = AmountRemain.ToString();
                lblSubsidySupport.Text = SubsidySupport.ToString();
                lblSalarySupport.Text = SalarySupport.ToString();
                lblPurchaseTotalAmount.Text = PurchaseTotalAmount.ToString();
            }
        }

        //商品類別資料綁定
        var Data_Type = srv.GetData_Type(cocode);
        for (int i = 0; i < Data_Type.Rows.Count; i++)
        {
            ddlData_Type.Items.Add(new ListItem(Data_Type.Rows[i]["DATA_DESC"].ToString(), Data_Type.Rows[i]["DATA_TYPE"].ToString()));
        }

        //說明附件連結
        var NoteUrlMain = srv.GetNoteUrlMain(cocode);
        if (NoteUrlMain.Rows.Count >= 4)
        {
            hidNote2Link.Text  = PageLangs.Get("eform073_NoteUrl1_" + cocode, NoteUrlMain.Rows[0]["UrlName"].ToString());
            hidNote3Link.Text  = PageLangs.Get("eform073_NoteUrl2_" + cocode, NoteUrlMain.Rows[1]["UrlName"].ToString());
            hidNote4Link.Text  = PageLangs.Get("eform073_NoteUrl3_" + cocode, NoteUrlMain.Rows[2]["UrlName"].ToString());
            hidNote5Link.Text  = PageLangs.Get("eform073_NoteUrl4_" + cocode, NoteUrlMain.Rows[3]["UrlName"].ToString());
            hidNote2Url.Text = NoteUrlMain.Rows[0]["Url"].ToString();
            hidNote3Url.Text = NoteUrlMain.Rows[1]["Url"].ToString();
            hidNote4Url.Text = NoteUrlMain.Rows[2]["Url"].ToString();
            hidNote5Url.Text = NoteUrlMain.Rows[3]["Url"].ToString();
        }
        else
        {
            var NoteUrlMinor = srv.GetNoteUrlMinor();
            if (NoteUrlMinor.Rows.Count >= 4)
            {
                hidNote2Link.Text = PageLangs.Get("eform073_NoteUrl1", NoteUrlMinor.Rows[0]["UrlName"].ToString());
                hidNote3Link.Text = PageLangs.Get("eform073_NoteUrl2", NoteUrlMinor.Rows[1]["UrlName"].ToString());
                hidNote4Link.Text = PageLangs.Get("eform073_NoteUrl3", NoteUrlMinor.Rows[2]["UrlName"].ToString());
                hidNote5Link.Text = PageLangs.Get("eform073_NoteUrl4", NoteUrlMinor.Rows[3]["UrlName"].ToString());

                hidNote2Url.Text = NoteUrlMinor.Rows[0]["Url"].ToString();
                hidNote3Url.Text = NoteUrlMinor.Rows[1]["Url"].ToString();
                hidNote4Url.Text = NoteUrlMinor.Rows[2]["Url"].ToString();
                hidNote5Url.Text = NoteUrlMinor.Rows[3]["Url"].ToString();
            }
        }
        //福委姓名分機資料
        var Welfare = srv.GetWelfare(cocode);
        if (Welfare.Rows.Count >= 0)
        {
            lblDeferNote5.InnerText = lblDeferNote5.InnerText + Welfare.Rows[0]["EMPNAMEC"].ToString() + "(" + PageLangs.Get("eform073_EXT_NO", "分機") + Welfare.Rows[0]["EXT_NO"].ToString() + ")";
        }

        hidData_TypeName.Express = string.Format("javascript('Data_TypeValueChange',{0})", ddlData_Type.XDataBind);

        hid2PurchasetAmount.Express = string.Format("javascript('CalItemCost',{0})", txtPurchasetAmount.XDataBind);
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
    <script src="../../scripts/eForm/eform073.js?20240730"></script>
    <script src="../../scripts/numeral.min.js"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <HEADER class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </HEADER>
            <SECTION class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR" runat="server" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    <!-- 各表單內容 -->
                    <div class="row TBborder mt-4">
                        <div class="col-2 Title bg-gray">
                            <label id="lblSubsidyYearTitle" runat="server" />

                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XLabel ID="lblSubsidyYear" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <label id="lblEffectDateTitle" runat="server" />

                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XLabel ID="lblEffectDateTemp" runat="server"></aspxform:XLabel>
                             <aspxform:XDateTimePicker ID="hidEffectDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1"  HiddenInput="true" CssClass="d-none"/>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <label id="lblAmountTotalTitle" runat="server" />

                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XLabel ID="lblAmountTotal" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <label id="lblAmountApplyTitle" runat="server" />

                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XLabel ID="lblAmountApply" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                     <div class="row TBborder">
                         <div class="col-2 Title bg-gray">
                             <label id="lblAmountRemainTitle" runat="server" />
                         </div>
                         <div class="col-10 ContentB">
                             <aspxform:XLabel ID="lblAmountRemain" runat="server"></aspxform:XLabel>
                         </div>   
                     </div>
                     <div class="row TBborder">
                         <div class="col-2 Title bg-gray">
                             <label id="lblSubsidySupportTitle" runat="server" />

                         </div>
                         <div class="col-4 ContentB">
                             <aspxform:XLabel ID="lblSubsidySupport" runat="server"></aspxform:XLabel>
                         </div>
                         <div class="col-2 Title bg-gray">
                             <label id="lblSalarySupportTitle" runat="server" />

                         </div>
                         <div class="col-4 ContentB">
                             <aspxform:XLabel ID="lblSalarySupport" runat="server"></aspxform:XLabel>
                         </div>
                     </div>
                     <div class="row TBborder">
                         <div class="col-2 Title bg-gray">
                             <label id="lblPurchaseTotalAmountTitle" runat="server" />
                         </div>
                         <div class="col-10 ContentB">
                             <aspxform:XLabel ID="lblPurchaseTotalAmount" runat="server"></aspxform:XLabel>
                         </div>   
                     </div>
                     <div class="row TBborder">
                         <div class="col-2 Title bg-gray">
                             <label id="lblData_TypeTitle" runat="server" />
                         </div>
                         <div class="col-10 ContentB">
                             <aspxform:XDropDownList ID="ddlData_Type" runat="server" CssClass="w-25" >
                               </aspxform:XDropDownList>
                               <aspxform:XTextBox ID="hidData_TypeName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                         </div>   
                     </div>

                    <table id="tableD1" runat="server" class="table table-bordered mt-4">
                        <thead class="table-secondary">
                            <tr>
                                 <th class="d-none" style="width: 100px;" id="thGno" runat="server"/>
                                <th class="TBborder bg-gray align-middle" id="lblProductNoTitle" runat="server" />
                                <th class="TBborder bg-gray align-middle" id="lblProductNameTitle" runat="server" />
                                <th class="TBborder bg-gray align-middle" id="lblProductPriceTitle" runat="server" />
                                <th class="TBborder bg-gray align-middle" runat="server" >
                                    <span class="font-red">*</span> <label  ID="lblNumTitle" runat="server"/> 
                                </th>
                                <th class="TBborder bg-gray align-middle" id="lblMoneyTitle" runat="server" />

                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td class="Tb-middle TBborder" style="display: none">
                                    <div>
                                        <aspxform:XGridLineNo ID="gnoD1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo>
                                    </div>
                                </td>
                                <td class="TBborder col-3 align-middle">
                                   
                                        <aspxform:XLabel ID="lblProductNo" runat="server"></aspxform:XLabel>
                                      
                                  
                                </td>
                                <td class="TBborder col-5 align-middle">
                                   
                                        <aspxform:XLabel ID="lblProductName" runat="server"></aspxform:XLabel>
                                       
                                   
                                </td>
                                <td class="TBborder col-1 align-middle">
                                   
                                         <aspxform:XLabel ID="lblProductPrice" name="ProductPrice" runat="server"></aspxform:XLabel>
                                   
                                </td>
                                 <td class="TBborder col-1 align-middle">
                                    
                                          <aspxform:XTextBox ID="txtPurchasetAmount" name="PurchasetAmount" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" ></aspxform:XTextBox>
                                          <aspxform:XTextBox ID="hid2PurchasetAmount" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                 </td>
                                 <td class="TBborder col-2 align-middle">
                                    
                                          <aspxform:XLabel ID="lblPurchasetTotal" name="PurchasetTotal" runat="server"></aspxform:XLabel>
                                   <aspxform:XTextBox ID="hidPurchasetTotal" name="hidPurchasetTotal" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                 </td>
                            </tr>
                        </tbody>
                    </table>

                     <aspxform:XTextBox ID="hidNote2Link" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                     <aspxform:XTextBox ID="hidNote3Link" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                     <aspxform:XTextBox ID="hidNote4Link" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                     <aspxform:XTextBox ID="hidNote5Link" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    <aspxform:XTextBox ID="hidNote2Url" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    <aspxform:XTextBox ID="hidNote3Url" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    <aspxform:XTextBox ID="hidNote4Url" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    <aspxform:XTextBox ID="hidNote5Url" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    <div class="mt-4">
                        <uc3:ucUsereFormHistory id="ucUsereFormHistory" runat="server"></uc3:ucUsereFormHistory>
                        <uc3:uceSignHistory id="uceSignHistory" runat="server"></uc3:uceSignHistory>
                        <uc3:uceFormComment id="uceFormComment" runat="server"></uc3:uceFormComment>
                         <div class="justify-content-start">
                            <h2 class="SubTitle" id="lblDeferNote1" runat="server"/>
                            <p class="ListText font-red" runat="server">                            
                                     <label id="lblDeferNote2" runat="server" style="margin-left: 14px;"/>                        
                            </p>
                              <p class="ListText font-red" runat="server">                            
                                      <label id="lblDeferNote3" runat="server" style="margin-left: 14px;"/>                      
                             </p>
                              <p class="ListText font-red" runat="server">                            
                                     <label id="lblDeferNote4" runat="server" style="margin-left: 14px;"/>                         
                            </p>
                             <p class="ListText font-red" runat="server">                            
                                     <label id="lblDeferNote5" runat="server" style="margin-left: 14px;"/>                                                           
                            </p>                       
                         </div>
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
        <script type="text/javascript">
		TOPCO.FnBeforeDraft = function (data) {
			//暫存前事件
            return applyDoTransaction(data,0);
		}

		TOPCO.FnBeforeSubmit = function (data) {
			//送件前事件
            return applyDoTransaction(data,1);
		}
        TOPCO.FnAfterPost = function (data) {
                //送件提交後事件 

            if (data.success === false) return false;
            return ApplyHandle(TOPCO.tempData, data);
            }
		TOPCO.FnsReady.push(function () {
			//表單載入後事件
            ApplyShowUI();
            TOPCO.lockRejectForm();
        });
            validateMsg = {
                NoPurchasetAmountValue: '<%= PageLangs.Get("eform073_validate_NoPurchasetAmountValue","請至少輸入一筆數量！！") %>',
                NoSalarySupportValue: '<%= PageLangs.Get("eform073_validate_NoSalarySupportValue","所選購的商品") %>',
                NoSalarySupport2Value: '<%= PageLangs.Get("eform073_validate_NoSalarySupport2Value","不能使用薪資扣款，請調整數量。") %>',
                NoNumPurchasetAmountValue: '<%= PageLangs.Get("eform073_validate_NoNumPurchasetAmountValue","數量需為數字！") %>',

            };
        </script>
    </form>
</body>
</html>
