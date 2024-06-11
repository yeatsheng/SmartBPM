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
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcHtmlText.ascx" TagName="ucHtmlText" TagPrefix="uc3" %>
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM195";
        var formData = GetFormData<Form195Data>();
        var srv = new FRM195Service(_dbSrv);
        var BPstation=GetBPstation();
        uceFormHeader.FormName = PageLangs.Get("eform195_FormName", "新供應商/新產品評鑑表");
        lblEvalCateTitle.Text = PageLangs.Get("eform195_DeferNote1", "評鑑類型");
        lblSupplierNameTitle.Text = PageLangs.Get("eform195_DeferNote1", "廠商名稱");
        lblProductBrandNameTitle.Text = PageLangs.Get("eform195_Content_description1", "產品或") + "<br />" + PageLangs.Get("eform195_Content_description2", "品牌名稱");
        lblProductAttributeTitle.Text = PageLangs.Get("eform195_DeferNote1", "產品屬性");
        lblAssignEmpNoTitle.Text = PageLangs.Get("eform195_DeferNote1", "分案指定人員");
        lblEvalExpTitle.Text = PageLangs.Get("eform195_DeferNote1", "評估說明");
        lblDataSubmitExpTitle.Text = PageLangs.Get("eform195_DeferNote1", "資料提交與說明");
        lblEvalResultExpTitle.Text = PageLangs.Get("eform195_DeferNote1", "評鑑結果及說明");

        hidEvalCate.XDataBind = hidEvalCate.GetBPMBindingString(masterTable);
        lblEvalCateName.XDataBind = lblEvalCateName.GetBPMBindingString(masterTable);
        lblSupplierName.XDataBind = lblSupplierName.GetBPMBindingString(masterTable);
        lblProductBrandName.XDataBind = lblProductBrandName.GetBPMBindingString(masterTable);
        hidProductAttribute.XDataBind = hidProductAttribute.GetBPMBindingString(masterTable);
        lblProductAttributeName.XDataBind = lblProductAttributeName.GetBPMBindingString(masterTable);

        if (BPstation.Equals("C"))
        {
            atcAssignEmpNo.XDataBindText = atcAssignEmpNo.GetBPMBindingString(tableName: masterTable, colName: "AssignEmpName");
            atcAssignEmpNo.XDataBindValue = atcAssignEmpNo.GetBPMBindingString(tableName: masterTable, colName: "AssignEmpNo");
        }
        else
        {
            lblAssignEmpName.XDataBind = lblAssignEmpName.GetBPMBindingString(masterTable);
            hidAssignEmpNo.XDataBind = hidAssignEmpNo.GetBPMBindingString(masterTable);
        }
        uctEvalExp.XDataBind = uctEvalExp.GetBPMBindingString(masterTable);
        txtEvalExp.XDataBind = txtEvalExp.GetBPMBindingString(masterTable);
        
         uctDataSubmitExp.XDataBind = uctDataSubmitExp.GetBPMBindingString(masterTable);
        txtDataSubmitExp.XDataBind = txtDataSubmitExp.GetBPMBindingString(masterTable);
        
         uctEvalResultExp.XDataBind = uctEvalResultExp.GetBPMBindingString(masterTable);
         txtEvalResultExp.XDataBind = txtEvalResultExp.GetBPMBindingString(masterTable);
       

        if (GetBPstation().Equals("B"))//會簽+瞭解
        {
            uceFormApply.HasUnderstand = true;
        }
        if (BPstation.Equals("D") || BPstation.Equals("E") || BPstation.Equals("G"))
        {
            uceFormFileUpload.ReadOnly = false;
        }
        if (Request["pid"] == null)
        {
            uceFormComment.Visible = false;
        }
        if (Request["tid"] != null && Request["pid"] != null)
        {
            hidBpStation.Value = BPstation;
        }
        else
        {
            hidBpStation.Value = "0";
        }
        Bind(srv);//資料綁定autoComplete
    }
    /// <summary>
    /// 資料繫結
    /// </summary>
    private void Bind(FRM195Service srv)
    {
        atcAssignEmpNo.DataSource = srv.GetAssignEmpNo();
        atcAssignEmpNo.DataBind();

    }
</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css?20220608001">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js?20220624001"></script>
    <script src="../../scripts/eForm/eform195.js?2023105"></script>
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
                    <!-- 各表單內容 -->
                    <div class="row TBborder mt-4">
                        <div class="col-2 Title bg-gray">
                            <aspxform:XLabel ID="lblEvalCateTitle" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-10 ContentA AlignL">
                            <aspxform:XLabel ID="hidEvalCate" runat="server" CssClass="d-none"></aspxform:XLabel>
                            <aspxform:XLabel ID="lblEvalCateName" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <aspxform:XLabel ID="lblSupplierNameTitle" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-10 ContentA AlignL">
                            <aspxform:XLabel ID="lblSupplierName" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <aspxform:XLabel ID="lblProductBrandNameTitle" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-10 ContentA AlignL">
                            <aspxform:XLabel ID="lblProductBrandName" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <aspxform:XLabel ID="lblProductAttributeTitle" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-10 ContentA AlignL">
                            <aspxform:XLabel ID="hidProductAttribute" runat="server" CssClass="d-none"></aspxform:XLabel>
                            <aspxform:XLabel ID="lblProductAttributeName" runat="server"></aspxform:XLabel>
                        </div>
                    </div>

                    <div id="CaseC" class="row TBborder mt-4">
                        <div class="col-2 Title bg-gray">
                            <span id="caseCstar" class="font-red">*</span>
                            <aspxform:XLabel ID="lblAssignEmpNoTitle" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-10 ContentA AlignL">
                             <aspxform:XLabel ID="lblAssignEmpName" runat="server"></aspxform:XLabel>
                             <div class="col-4 BPMelementA">
                                 
                            <cc1:AutoComplete ID="atcAssignEmpNo" runat="server" ValueField="empno" TextField="empnamec" SearchField="empno,empnamec" >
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
                            <span id="caseDstar" class="font-red">*</span>
                            <aspxform:XLabel ID="lblEvalExpTitle" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-10 ContentA AlignL">
                             <uc3:ucHtmlText ID="uctEvalExp" runat="server" /> 
                                 <aspxform:XTextBox ID="txtEvalExp" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine" Rows="6"></aspxform:XTextBox>
                           
                           

                        </div>
                    </div>
                    <div id="CaseE" class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span id="caseEstar" class="font-red">*</span>
                            <aspxform:XLabel ID="lblDataSubmitExpTitle" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-10 ContentA AlignL">
                             <uc3:ucHtmlText ID="uctDataSubmitExp" runat="server"  /> 
                            <aspxform:XTextBox ID="txtDataSubmitExp" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine" Rows="6" ></aspxform:XTextBox>
                           
                        </div>
                    </div>
                    <div id="CaseG" class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span id="caseGstar" class="font-red">*</span>
                            <aspxform:XLabel ID="lblEvalResultExpTitle" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-10 ContentA AlignL">
                            <uc3:ucHtmlText ID="uctEvalResultExp" runat="server" /> 
                            <aspxform:XTextBox ID="txtEvalResultExp" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine" Rows="6" ></aspxform:XTextBox>
                          
                        </div>
                    </div>

                    <input type="hidden" id="hidBpStation" runat="server">
                    <aspxform:XTextBox ID="hidAssignEmpNo" runat="server" HiddenInput="true"></aspxform:XTextBox>

                    <div class="mt-4">
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="true"></uc3:ucSelectCoSign>
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="true" IsShowUploader="true" IsShowUploadTime="true"></uc3:uceFormFileUpload>
                        <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="true"></uc3:ucUsereFormHistory>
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
		};

		TOPCO.FnBeforeSubmit = function (data) {
			//送件前事件
            return approveDoTransaction(data);
		};
		
		TOPCO.FnsReady.push(function () {
			//表單載入後事件
            ApproveShowUI();
        });
		TOPCO.FnAfterPost = function (data) {
			//送件提交後事件 
            if (data.success === false) return false;
            if (agent.StepName.split('-')[0] === 'FINISH') {
                return FinishHandle(TOPCO.tempData);
            }
        };
		TOPCO.FnAfterRecedeApply = function (data) {
			//退件給申請人事件  
		};	
		TOPCO.FnAfterRecedeOther = function (data) {
			//退件給非申請人事件
        };
        TOPCO.FnAttachmentsReady = function () {
            var bpStation = $("#hidBpStation").val();

            if (bpStation == 'D' || bpStation == 'E' || bpStation == 'G') {
                TOPCO.showAllAttachDel(false);
            }
        };

            validateMsg = {
                NoAssignEmpNoValue: '<%= PageLangs.Get("eform195_Validate_BookingDate","分案指定人員為必填！") %>',
                NoEvalExpValue: '<%= PageLangs.Get("eform195_Validate_BookingTime","評估說明為必填！") %>',
                NoDataSubmitExpValue: '<%= PageLangs.Get("eform195_Validate_BookingDate","資料提交及說明為必填！") %>',
                NoEvalResultExpValue: '<%= PageLangs.Get("eform195_Validate_BookingTime","評鑑結果及說明為必填！") %>',

           };
        </script>
    </form>
</body>
</html>
