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
        var masterTable = "FRM195";
        var srv = new FRM195Service(_dbSrv);
        var formData = GetFormData<Form195Data>();
        var cocode = LoginUser.CoCode;
        if(formData != null && Request["did"] != null)
        {
            cocode = formData.APP_EFORM_COMMON.Cocode;
        }

        uceFormHeader.FormName = PageLangs.Get("eform195_FormName", "新供應商/新產品評鑑表");
        lblEvalCateTitle.Text= PageLangs.Get("eform195_EvalCate", "評鑑類型");
        lblSupplierNameTitle.Text= PageLangs.Get("eform195_SupplierName", "廠商名稱");
        lblProductBrandNameTitle.Text=PageLangs.Get("eform195_ProductNameOr", "產品或") + "<br />" + PageLangs.Get("eform195_BrandName", "品牌名稱");
        lblProductAttributeTitle.Text= PageLangs.Get("eform195_ProductAttribute", "產品屬性");
        lblAssignEmpNoTitle.Text = PageLangs.Get("eform195_AssignEmpNo", "分案指定人員");
        lblEvalExpTitle.Text = PageLangs.Get("eform195_EvalExp", "評估說明");
        lblDataSubmitExpTitle.Text = PageLangs.Get("eform195_DataSubmitExp", "資料提交與說明");
        lblEvalResultExpTitle.Text = PageLangs.Get("eform195_EvalResultExp", "評鑑結果及說明");

        ddlEvalCate.XDataBind = ddlEvalCate.GetBPMBindingString(masterTable);
        hidEvalCateName.XDataBind = hidEvalCateName.GetBPMBindingString(masterTable);
        txtSupplierName.XDataBind = txtSupplierName.GetBPMBindingString(masterTable);
        txtProductBrandName.XDataBind = txtProductBrandName.GetBPMBindingString(masterTable);
        ddlProductAttribute.XDataBind = ddlProductAttribute.GetBPMBindingString(masterTable);
        hidProductAttributeName.XDataBind = hidProductAttributeName.GetBPMBindingString(masterTable);

        atcAssignEmpNo.XDataBindText = atcAssignEmpNo.GetBPMBindingString(tableName: masterTable, colName: "AssignEmpName");
        atcAssignEmpNo.XDataBindValue = atcAssignEmpNo.GetBPMBindingString(tableName: masterTable, colName: "AssignEmpNo");
        txtEvalExp.XDataBind = txtEvalExp.GetBPMBindingString(masterTable);
        txtDataSubmitExp.XDataBind = txtDataSubmitExp.GetBPMBindingString(masterTable);
        txtEvalResultExp.XDataBind = txtEvalResultExp.GetBPMBindingString(masterTable);

        hidEvalCateName.Express = string.Format("javascript('EvalCateChange',{0})", ddlEvalCate.XDataBind);
        hidProductAttributeName.Express = string.Format("javascript('ProductAttributeChange',{0})", ddlProductAttribute.XDataBind);

        var EvalCate = srv.GetEvalCate(cocode);
        ddlEvalCate.Items.Add(new ListItem("", ""));
        for (int i = 0; i < EvalCate.Rows.Count; i++)
        {
            ListItem listitem = new ListItem(PageLangs.Get("eform195_EvalCate" + EvalCate.Rows[i]["EvalCate"].ToString(), EvalCate.Rows[i]["EvalCateName"].ToString()), EvalCate.Rows[i]["EvalCate"].ToString());
            ddlEvalCate.Items.Add(listitem);
        }

        ddlProductAttribute.Items.Add(new ListItem("", ""));
        ddlProductAttribute.Items.Add(new ListItem(PageLangs.Get(string.Format("eform195_OwnProducts"), "自有商品"), "1"));
        ddlProductAttribute.Items.Add(new ListItem(PageLangs.Get(string.Format("eform195_OutsourcedGoods"), "外購商品"), "2"));
        ddlProductAttribute.Items.Add(new ListItem(PageLangs.Get(string.Format("eform195_OEM"), "受託代工產品"), "3"));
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
    <script src="../../scripts/eForm/eform195.js?20240618"></script>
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
                              <span class="font-red">*</span>
                               <aspxform:XLabel ID="lblEvalCateTitle" runat="server"></aspxform:XLabel>    
                          </div>
                          <div class="col-10 ContentA AlignL">
                           <aspxform:XDropDownList ID="ddlEvalCate" runat="server" CssClass="w-50"></aspxform:XDropDownList>  
                              <aspxform:XTextBox ID="hidEvalCateName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                          </div>
                      </div>
                     <div class="row TBborder">
                          <div class="col-2 Title bg-gray">
                              <span class="font-red">*</span>
                               <aspxform:XLabel ID="lblSupplierNameTitle" runat="server"></aspxform:XLabel>    
                          </div>
                          <div class="col-10 ContentA AlignL">
                           <aspxform:XTextBox ID="txtSupplierName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>  
                          </div>
                      </div>
                     <div class="row TBborder">
                          <div class="col-2 Title bg-gray">
                              <span class="font-red">*</span>
                              
                             <aspxform:XLabel ID="lblProductBrandNameTitle" runat="server"></aspxform:XLabel>
                              
                          </div>
                          <div class="col-10 ContentA AlignL">
                           <aspxform:XTextBox ID="txtProductBrandName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" TextMode="MultiLine" Rows="3"></aspxform:XTextBox>  
                          </div>
                      </div>
                     <div class="row TBborder">
                              <div class="col-2 Title bg-gray">
                                  <span class="font-red">*</span>
                                   <aspxform:XLabel ID="lblProductAttributeTitle" runat="server"></aspxform:XLabel>    
                              </div>
                              <div class="col-10 ContentA AlignL">
                               <aspxform:XDropDownList ID="ddlProductAttribute" runat="server"  CssClass="w-50"></aspxform:XDropDownList>  
                                   <aspxform:XTextBox ID="hidProductAttributeName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                              </div>
                          </div>
                    <div id="CaseC" class="row TBborder mt-4">
                        <div class="col-2 Title bg-gray">                          
                            <aspxform:XLabel ID="lblAssignEmpNoTitle" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-10 ContentA AlignL">
                            <div class="col-4 BPMelementA">

                                <cc1:AutoComplete ID="atcAssignEmpNo" runat="server" ValueField="empno" TextField="empnamec" SearchField="empno,empnamec">
                                    <Columns>
                                        <cc1:AutoCompleteColumn BaseFieldName="empno" Title="工號" Width="100px" />
                                        <cc1:AutoCompleteColumn BaseFieldName="empnamec" Title="中文姓名" Width="100px" />
                                    </Columns>
                                </cc1:AutoComplete>

                            </div>

                        </div>
                    </div>
                    <div id="CaseD" class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <aspxform:XLabel ID="lblEvalExpTitle" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-10 ContentA AlignL">
                            <aspxform:XTextBox ID="txtEvalExp" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine" Rows="6"></aspxform:XTextBox>



                        </div>
                    </div>
                    <div id="CaseE" class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <aspxform:XLabel ID="lblDataSubmitExpTitle" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-10 ContentA AlignL">
                            <aspxform:XTextBox ID="txtDataSubmitExp" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine" Rows="6"></aspxform:XTextBox>

                        </div>
                    </div>
                    <div id="CaseG" class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <aspxform:XLabel ID="lblEvalResultExpTitle" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-10 ContentA AlignL">
                            <aspxform:XTextBox ID="txtEvalResultExp" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine" Rows="6"></aspxform:XTextBox>

                        </div>
                    </div>
                   
                    
                    <div class="mt-4">
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server"></uc3:ucSelectCoSign>
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server"></uc3:uceFormFileUpload>
                        <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server"></uc3:ucUsereFormHistory>
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                        <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                        <uc3:uceFormApply ID="uceFormApply" runat="server"></uc3:uceFormApply>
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
            return applyDoTransaction(data);
		}

		TOPCO.FnBeforeSubmit = function (data) {
			//送件前事件
            return applyDoTransaction(data);
		}
		
		TOPCO.FnsReady.push(function () {
			//表單載入後事件
            ApplyShowUI();
            TOPCO.lockRejectForm();
        });
            validateMsg = {
                NoEvalCateValue: '<%= PageLangs.Get("eform195_Validate_EvalCate","評鑑類型為必填！") %>',
                NoSupplierNameValue: '<%= PageLangs.Get("eform195_Validate_SupplierName","廠商名稱為必填！") %>',
                NoProductBrandNameValue: '<%= PageLangs.Get("eform195_Validate_ProductBrandName","產品或品牌名稱為必填！") %>',
                NoProductAttributeValue: '<%= PageLangs.Get("eform195_Validate_ProductAttribute","產品屬性為必填！") %>',

         };
        </script>
    </form>
</body>
</html>
