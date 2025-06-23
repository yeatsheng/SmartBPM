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
        var masterTable = "FRM216";
        var d1Table = "FRM216_D1";
        var d1TableF = "FRM216_D1";
        var d2Table = "FRM216_D2";
        var d3Table = "FRM216_D3";
        var d4Table = "FRM216_D4";
        var d5Table = "FRM216_D5";
        var d6Table = "FRM216_D6";
        var d6TableF = "FRM216_D6";


        var srv = new FRM216Service(_dbSrv);
        var formName = PageLangs.Get("EFormName_216", "業務加工需求申請單");
        Title = formName;
        uceFormHeader.FormName = formName;
        var bpStation = GetBPstation();
        hidBpStation.Value = bpStation;
        //var CoAbbv = LoginUser.CoAbbv;
        //var CoCode = LoginUser.CoCode;
        //lblReqDept.Text = CoAbbv;
        //lblReqCompanyID.Text = CoCode;

        if (bpStation == "F") { //生管(F-生產管理)
            //lbl欄位->需求規格與重量20240112
            lblReqPartNum.Visible = false;
            lblReqFinProdName.Visible = false;
            lblReqSpec.Visible = false;
            lblRegWeightRange.Visible = false;
            lblReqPriceUnit.Visible = false;
            lblReqFinQty.Visible = false;
            lblReqAccRange.Visible = false;
            lblReqSalesTarget.Visible = false;
            lblReqSalesSchedule.Visible = false;
            lblReqRemark.Visible = false;
            tableD1.Visible = false;

            //lbl欄位->內袋隱藏
            lblSalesType.Visible = false;
            lblInnerBagMat.Visible = false;
            lblInnerBagSize.Visible = false;
            lblInnerBagColor.Visible = false;
            lblTray.Visible = false;
            lblLabelType.Visible = false;
            lblLabelPos.Visible = false;
            lblInnerPackRemark.Visible = false;
            //lbl欄位->外箱包裝
            lblQtyOrPack.Visible = false;
            lblForeignPackMat.Visible = false;
            lblForeignPackSize.Visible = false;
            lblPackingMethod.Visible = false;
            lblRegNumber.Visible = false;
            lblForeignLabel.Visible = false;
            lblForeignLabelPos.Visible = false;
            lblForeignPackRemark.Visible = false;

            //lbl欄位->貨運及出貨資料
            lblShipAddress.Visible = false;
            lblDeliveryQty.Visible = false;
            lblDeliveryDate.Visible = false;
            lblReceiverName.Visible = false;
            lblReceiverPhone.Visible = false;
            lblLogisticsCo.Visible = false;
            tableD6.Visible = false;


            using (var ee = _dbSrv.CreateExecutionEngine(Topco.DAL.Services.DB.ConnStringEnum.BPMFORMDBConnString)) {
                //內銷/外銷
                ddlSalesTypeID.XDataBind = ddlSalesTypeID.GetBPMBindingString(masterTable);
                hidSalesType.XDataBind = hidSalesType.GetBPMBindingString(masterTable);
                ddlSalesTypeID.DataSource = srv.GetSalesType(ee);
                ddlSalesTypeID.DataBind();
                hidSalesType.HiddenExpress = string.Format("javascript('SalesTypeValueChange',{0})", ddlSalesTypeID.XDataBind);
                //內袋包材
                ddlInnerBagMatID.XDataBind = ddlInnerBagMatID.GetBPMBindingString(masterTable);
                hidInnerBagMat.XDataBind = hidInnerBagMat.GetBPMBindingString(masterTable);
                ddlInnerBagMatID.DataSource = srv.GetBagMat(ee);
                ddlInnerBagMatID.DataBind();
                hidInnerBagMat.HiddenExpress = string.Format("javascript('InnerBagMatValueChange',{0})", ddlInnerBagMatID.XDataBind);
                txtInnerBagSize.XDataBind = txtInnerBagSize.GetBPMBindingString(masterTable);//內袋大小
                txtInnerBagColor.XDataBind = txtInnerBagColor.GetBPMBindingString(masterTable);//內袋顏色
                //托盤
                ddlTrayID.XDataBind = ddlTrayID.GetBPMBindingString(masterTable);
                hidTray.XDataBind = hidTray.GetBPMBindingString(masterTable);
                ddlTrayID.DataSource = srv.GetTray(ee);
                ddlTrayID.DataBind();
                hidTray.HiddenExpress = string.Format("javascript('TrayValueChange',{0})", ddlTrayID.XDataBind);
                //標籤種類
                ddlLabelTypeID.XDataBind = ddlLabelTypeID.GetBPMBindingString(masterTable);
                hidLabelType.XDataBind = hidLabelType.GetBPMBindingString(masterTable);
                ddlLabelTypeID.DataSource = srv.GetLabelType(ee);
                ddlLabelTypeID.DataBind();
                hidLabelType.HiddenExpress = string.Format("javascript('LabelTypeIDValueChange',{0})", ddlLabelTypeID.XDataBind);
                txtLabelPos.XDataBind = txtLabelPos.GetBPMBindingString(masterTable);
                txtInnerPackRemark.XDataBind = txtInnerPackRemark.GetBPMBindingString(masterTable);

                //定量/定包
                ddlQtyOrPackID.XDataBind = ddlQtyOrPackID.GetBPMBindingString(masterTable);
                hidQtyOrPack.XDataBind = hidQtyOrPack.GetBPMBindingString(masterTable);
                ddlQtyOrPackID.DataSource = srv.GetQtyOrPack(ee);
                ddlQtyOrPackID.DataBind();
                hidQtyOrPack.HiddenExpress = string.Format("javascript('QtyOrPackIDValueChange',{0})", ddlQtyOrPackID.XDataBind);

                ddlForeignPackMatID.XDataBind = ddlForeignPackMatID.GetBPMBindingString(masterTable);
                hidForeignPackMat.XDataBind = hidForeignPackMat.GetBPMBindingString(masterTable);
                ddlForeignPackMatID.DataSource = srv.GetForeignPackMatID(ee);
                ddlForeignPackMatID.DataBind();
                hidForeignPackMat.HiddenExpress = string.Format("javascript('ForeignPackMatIDValueChange',{0})", ddlForeignPackMatID.XDataBind);

                txtForeignPackSize.XDataBind = txtForeignPackSize.GetBPMBindingString(masterTable);
                txtPackingMethod.XDataBind = txtPackingMethod.GetBPMBindingString(masterTable);
                txtRegNumber.XDataBind = txtRegNumber.GetBPMBindingString(masterTable);

                //外箱標籤
                ddlForeignLabelID.XDataBind = ddlForeignLabelID.GetBPMBindingString(masterTable);
                hidForeignLabel.XDataBind = hidForeignLabel.GetBPMBindingString(masterTable);
                ddlForeignLabelID.DataSource = srv.GetForeignLabelID(ee);
                ddlForeignLabelID.DataBind();
                hidForeignLabel.HiddenExpress = string.Format("javascript('ForeignLabelIDValueChange',{0})", ddlForeignLabelID.XDataBind);

                txtForeignLabelPos.XDataBind = txtForeignLabelPos.GetBPMBindingString(masterTable);
                txtForeignPackRemark.XDataBind = txtForeignPackRemark.GetBPMBindingString(masterTable);

                //需求規格與重量
                tableD1F.SetGridAttr(d1TableF);
                txtReqPartNum.XDataBind = txtReqPartNum.GetBPMBindingString(d1TableF);
                txtReqFinProdName.XDataBind = txtReqFinProdName.GetBPMBindingString(d1TableF);
                txtReqSpec.XDataBind = txtReqSpec.GetBPMBindingString(d1TableF);
                txtRegWeightRange.XDataBind = txtRegWeightRange.GetBPMBindingString(d1TableF);

                //d1
                ddlReqPriceUnitID.XDataBind = ddlReqPriceUnitID.GetBPMBindingString(d1TableF);
                hidReqPriceUnit.XDataBind = hidReqPriceUnit.GetBPMBindingString(d1TableF);
                ddlReqPriceUnitID.DataSource = srv.GetPriceUnit(ee);
                ddlReqPriceUnitID.DataBind();
                hidReqPriceUnit.HiddenExpress = string.Format("javascript('ReqPriceUnitIDValueChange',{0})", ddlReqPriceUnitID.XDataBind);

                txtReqFinQty.XDataBind = txtReqFinQty.GetBPMBindingString(d1TableF);
                txtReqAccRange.XDataBind = txtReqAccRange.GetBPMBindingString(d1TableF);
                txtReqSalesTarget.XDataBind = txtReqSalesTarget.GetBPMBindingString(d1TableF);
                txtReqSalesSchedule.XDataBind = txtReqSalesSchedule.GetBPMBindingString(d1TableF);
                txtReqRemark.XDataBind = txtReqRemark.GetBPMBindingString(d1TableF);
                //貨運及出貨資料
                tableD6F.SetGridAttr(d6TableF);
                txtShipAddress.XDataBind = txtShipAddress.GetBPMBindingString(d6TableF);
                txtDeliveryQty.XDataBind = txtDeliveryQty.GetBPMBindingString(d6TableF);
                txtDeliveryDate.XDataBind = txtDeliveryDate.GetBPMBindingString(d6TableF);
                txtReceiverName.XDataBind = txtReceiverName.GetBPMBindingString(d6TableF);
                txtReceiverPhone.XDataBind = txtReceiverPhone.GetBPMBindingString(d6TableF);
                txtLogisticsCo.XDataBind = txtLogisticsCo.GetBPMBindingString(d6TableF);
            }

        }
        else
        {
            //F關卡變更欄位->需求規格與重量
            txtReqPartNum.Visible = false;
            txtReqFinProdName.Visible = false;
            txtReqSpec.Visible = false;
            txtRegWeightRange.Visible = false;
            ddlReqPriceUnitID.Visible = false;
            txtReqFinQty.Visible = false;
            txtReqAccRange.Visible = false;
            txtReqSalesTarget.Visible = false;
            txtReqSalesSchedule.Visible = false;
            txtReqRemark.Visible = false;
            tableD1F.Visible = false;
            btnAddD1.Visible = false;

            //變更欄位->內袋隱藏
            ddlSalesTypeID.Visible = false;
            ddlInnerBagMatID.Visible = false;
            txtInnerBagSize.Visible = false;
            txtInnerBagColor.Visible = false;
            ddlTrayID.Visible = false;
            ddlLabelTypeID.Visible = false;
            txtLabelPos.Visible = false;
            txtInnerPackRemark.Visible = false;
            //變更欄位->外箱包裝
            ddlQtyOrPackID.Visible = false;
            ddlForeignPackMatID.Visible = false;
            txtForeignPackSize.Visible = false;
            txtPackingMethod.Visible = false;
            txtRegNumber.Visible = false;
            ddlForeignLabelID.Visible = false;
            txtForeignLabelPos.Visible = false;
            txtForeignPackRemark.Visible = false;

            tableD6F.Visible = false;
            btnAddD6.Visible = false;
        }

        // 多國語處理
        InitializeLang();
        chkAquaProd.Text = PageLangs.Get("EForm216_chkAquaProd", "水產品");
        chkPrepFood.Text = PageLangs.Get("EForm216_PrepFood", "調理品");
        chkOEM.Text = PageLangs.Get("EForm216_OEM", "代工");
        chkprocessing.Text = PageLangs.Get("EForm216_OEM1", "自製");

        //水產加工
        chkAquaProdBased.Text = PageLangs.Get("EForm216_ProdBased", "依標準製程");
        chkAquaProdClickDesc.Text = PageLangs.Get("EForm216_ProdClickDesc", "說明：");
        //調理品加工
        chkPrepProdBased.Text = PageLangs.Get("EForm216_ProdBased", "依標準製程");
        chkPrepProdClickDesc.Text = PageLangs.Get("EForm216_ProdClickDesc", "說明：");
        //調理品代工
        chkPrepOEMProdBased.Text = PageLangs.Get("EForm216_ProdBased", "依標準製程");
        chkPrepOEMProdClickDesc.Text = PageLangs.Get("EForm216_ProdClickDesc", "說明：");

        #region BPM綁定主表資料欄位
        lblReqDept.XDataBind = lblReqDept.GetBPMBindingString(masterTable);//需求單位
        lblReqCompany.XDataBind = lblReqCompany.GetBPMBindingString(masterTable);//需求公司別
        lblProdCompany.XDataBind = lblProdCompany.GetBPMBindingString(masterTable);
        hidProdCompanyID.XDataBind = hidProdCompanyID.GetBPMBindingString(masterTable);
        lblProdDept.XDataBind = lblProdDept.GetBPMBindingString(masterTable);
        hidProdDeptID.XDataBind = hidProdDeptID.GetBPMBindingString(masterTable);
        lblMatSource.XDataBind = lblMatSource.GetBPMBindingString(masterTable);
        lblAquaProdCASReq.XDataBind = lblAquaProdCASReq.GetBPMBindingString(masterTable);
        lblPriceUnit.XDataBind = lblPriceUnit.GetBPMBindingString(masterTable);
        lblPrepFoodCASReq.XDataBind = lblPrepFoodCASReq.GetBPMBindingString(masterTable);
        lblAquaProdDesc.XDataBind = lblAquaProdDesc.GetBPMBindingString(masterTable);
        lblAquaProdRemark.XDataBind = lblAquaProdRemark.GetBPMBindingString(masterTable);
        lblFinProdName.XDataBind = lblFinProdName.GetBPMBindingString(masterTable);
        lblFinProdSpec.XDataBind = lblFinProdSpec.GetBPMBindingString(masterTable);
        lblProdName.XDataBind = lblProdName.GetBPMBindingString(masterTable);
        lblProductSpec.XDataBind = lblProductSpec.GetBPMBindingString(masterTable);
        lblCustMat.XDataBind = lblCustMat.GetBPMBindingString(masterTable);
        lblReqQty.XDataBind = lblReqQty.GetBPMBindingString(masterTable);
        chkPrepOEMProdBased.XDataBind = chkPrepOEMProdBased.GetBPMBindingString(masterTable);
        chkPrepOEMProdClickDesc.XDataBind = chkPrepOEMProdClickDesc.GetBPMBindingString(masterTable);

        lblCustPack.XDataBind = lblCustPack.GetBPMBindingString(masterTable);
        lblProdTempZone.XDataBind = lblProdTempZone.GetBPMBindingString(masterTable);
        lblCustLabel.XDataBind = lblCustLabel.GetBPMBindingString(masterTable);
        lblEightNutri.XDataBind = lblEightNutri.GetBPMBindingString(masterTable);

        lblPrepOEMProdDesc.XDataBind = lblPrepOEMProdDesc.GetBPMBindingString(masterTable);
        lblOthProcConds.XDataBind = lblOthProcConds.GetBPMBindingString(masterTable);
        lblEightNutri.XDataBind = lblEightNutri.GetBPMBindingString(masterTable);
        lblSalesType.XDataBind = lblSalesType.GetBPMBindingString(masterTable);
        lblInnerBagMat.XDataBind = lblInnerBagMat.GetBPMBindingString(masterTable);
        lblTray.XDataBind = lblTray.GetBPMBindingString(masterTable);
        lblLabelType.XDataBind = lblLabelType.GetBPMBindingString(masterTable);
        lblQtyOrPack.XDataBind = lblQtyOrPack.GetBPMBindingString(masterTable);
        lblForeignPackMat.XDataBind = lblForeignPackMat.GetBPMBindingString(masterTable);
        lblForeignLabel.XDataBind = lblForeignLabel.GetBPMBindingString(masterTable);
        dtpExpCompleteDate.XDataBind = dtpExpCompleteDate.GetBPMBindingString(masterTable);
        dtpLastDelivDate.XDataBind = dtpLastDelivDate.GetBPMBindingString(masterTable);
        chkAquaProd.XDataBind = chkAquaProd.GetBPMBindingString(masterTable);
        chkPrepFood.XDataBind = chkPrepFood.GetBPMBindingString(masterTable);
        chkOEM.XDataBind = chkOEM.GetBPMBindingString(masterTable);
        chkprocessing.XDataBind = chkprocessing.GetBPMBindingString(masterTable);
        dtpArrivalDate.XDataBind = dtpArrivalDate.GetBPMBindingString(masterTable);//原料到貨日
        chkAquaProdBased.XDataBind = chkAquaProdBased.GetBPMBindingString(masterTable);
        chkAquaProdClickDesc.XDataBind = chkAquaProdClickDesc.GetBPMBindingString(masterTable);




        chkPrepProdBased.XDataBind = chkPrepProdBased.GetBPMBindingString(masterTable);
        chkPrepProdClickDesc.XDataBind = chkPrepProdClickDesc.GetBPMBindingString(masterTable);
        lblPrepProdDesc.XDataBind = lblPrepProdDesc.GetBPMBindingString(masterTable);
        lblPrepProdRemark.XDataBind = lblPrepProdRemark.GetBPMBindingString(masterTable);

        lblInnerBagSize.XDataBind = lblInnerBagSize.GetBPMBindingString(masterTable);//內袋大小
        lblInnerBagColor.XDataBind = lblInnerBagColor.GetBPMBindingString(masterTable);//內袋顏色
        lblLabelPos.XDataBind = lblLabelPos.GetBPMBindingString(masterTable);
        lblInnerPackRemark.XDataBind = lblInnerPackRemark.GetBPMBindingString(masterTable);
        lblForeignPackSize.XDataBind = lblForeignPackSize.GetBPMBindingString(masterTable);
        lblPackingMethod.XDataBind = lblPackingMethod.GetBPMBindingString(masterTable);
        lblRegNumber.XDataBind = lblRegNumber.GetBPMBindingString(masterTable);
        lblForeignLabelPos.XDataBind = lblForeignLabelPos.GetBPMBindingString(masterTable);
        lblForeignPackRemark.XDataBind = lblForeignPackRemark.GetBPMBindingString(masterTable);

        lblPaymentTerms.XDataBind = lblPaymentTerms.GetBPMBindingString(masterTable);
        lblDownPayment.XDataBind = lblDownPayment.GetBPMBindingString(masterTable);
        lblFinalPayTerms.XDataBind = lblFinalPayTerms.GetBPMBindingString(masterTable);
        lblProdStartDate.XDataBind = lblProdStartDate.GetBPMBindingString(masterTable);
        lblShippingCost.XDataBind = lblShippingCost.GetBPMBindingString(masterTable);
        lblDefAgreement.XDataBind = lblDefAgreement.GetBPMBindingString(masterTable);

        hidAquaProd.HiddenExpress = string.Format("javascript('AquaProdValueChange',{0})", chkAquaProd.XDataBind);//水產品
        hidPrepFood.HiddenExpress = string.Format("javascript('PrepFoodValueChange',{0})", chkPrepFood.XDataBind);//調理品

        //hidOEM.HiddenExpress = string.Format("javascript('OEMValueChange',{0})", chkOEM.XDataBind);//代工
        //hidprocessing.HiddenExpress = string.Format("javascript('processingValueChange',{0})", chkprocessing.XDataBind);//加工
        hidOEM.HiddenExpress = string.Format("javascript('OEMValueChangeApprove',{0})", chkOEM.XDataBind);//代工
        hidprocessing.HiddenExpress = string.Format("javascript('processingValueChangeApprove',{0})", chkprocessing.XDataBind);//加工
        #endregion

        #region BPM綁定明細表資料欄位
        tableD5.SetGridAttr(d5Table);
        lblCLabel.XDataBind = lblCLabel.GetBPMBindingString(d5Table);
        lblCLabelName.XDataBind = lblCLabelName.GetBPMBindingString(d5Table);
        lblCLabelSize.XDataBind = lblCLabelSize.GetBPMBindingString(d5Table);
        lblCLabelMaterial.XDataBind = lblCLabelMaterial.GetBPMBindingString(d5Table);
        lblCustPackQty.XDataBind = lblCustPackQty.GetBPMBindingString(d5Table);
        lblCLabelQty.XDataBind = lblCLabelQty.GetBPMBindingString(d5Table);
        lblCuLabelArrivalDate.XDataBind = lblCuLabelArrivalDate.GetBPMBindingString(d5Table);
        lblCLabelRemark.XDataBind = lblCLabelRemark.GetBPMBindingString(d5Table);

        tableD1.SetGridAttr(d1Table);
        lblReqPartNum.XDataBind = lblReqPartNum.GetBPMBindingString(d1Table);
        lblReqFinProdName.XDataBind = lblReqFinProdName.GetBPMBindingString(d1Table);
        lblReqSpec.XDataBind = lblReqSpec.GetBPMBindingString(d1Table);
        lblRegWeightRange.XDataBind = lblRegWeightRange.GetBPMBindingString(d1Table);
        lblReqPriceUnit.XDataBind = lblReqPriceUnit.GetBPMBindingString(d1Table);
        lblReqFinQty.XDataBind = lblReqFinQty.GetBPMBindingString(d1Table);
        lblReqAccRange.XDataBind = lblReqAccRange.GetBPMBindingString(d1Table);
        lblReqSalesTarget.XDataBind = lblReqSalesTarget.GetBPMBindingString(d1Table);
        lblReqSalesSchedule.XDataBind = lblReqSalesSchedule.GetBPMBindingString(d1Table);
        lblReqRemark.XDataBind = lblReqRemark.GetBPMBindingString(d1Table);

        tableD2.SetGridAttr(d2Table);
        lblRawMat.XDataBind = lblRawMat.GetBPMBindingString(d2Table);
        lblRawMatName.XDataBind = lblRawMatName.GetBPMBindingString(d2Table);
        lblRawspec.XDataBind = lblRawspec.GetBPMBindingString(d2Table);
        lblRawTempZone.XDataBind = lblRawTempZone.GetBPMBindingString(d2Table);
        lblRawQty.XDataBind = lblRawQty.GetBPMBindingString(d2Table);
        lblRawResQty.XDataBind = lblRawResQty.GetBPMBindingString(d2Table);
        lblRawArrivalDate.XDataBind = lblRawArrivalDate.GetBPMBindingString(d2Table);
        lblRawRemark.XDataBind = lblRawRemark.GetBPMBindingString(d2Table);

        tableD3.SetGridAttr(d3Table);
        lblCustRawMat.XDataBind = lblCustRawMat.GetBPMBindingString(d3Table);
        lblCustMatName.XDataBind = lblCustMatName.GetBPMBindingString(d3Table);
        lblCustspec.XDataBind = lblCustspec.GetBPMBindingString(d3Table);
        lblCustTempZone.XDataBind = lblCustTempZone.GetBPMBindingString(d3Table);
        lblCustQty.XDataBind = lblCustQty.GetBPMBindingString(d3Table);
        lblCustResQty.XDataBind = lblCustResQty.GetBPMBindingString(d3Table);
        lblCustArrivalDate.XDataBind = lblCustArrivalDate.GetBPMBindingString(d3Table);
        lblCustRemark.XDataBind = lblCustRemark.GetBPMBindingString(d3Table);


        tableD4.SetGridAttr(d4Table);
        lblCustPackD4.XDataBind = lblCustPackD4.GetBPMBindingString(d4Table);
        lblCustPackD4Name.XDataBind = lblCustPackD4Name.GetBPMBindingString(d4Table);
        lblCustPackSize.XDataBind = lblCustPackSize.GetBPMBindingString(d4Table);
        lblCustPackMaterial.XDataBind = lblCustPackMaterial.GetBPMBindingString(d4Table);
        lblCustQtyD4.XDataBind = lblCustQtyD4.GetBPMBindingString(d4Table);
        lblCustPackQtyD4.XDataBind = lblCustPackQtyD4.GetBPMBindingString(d4Table);
        lblCustPackArrivalDate.XDataBind = lblCustPackArrivalDate.GetBPMBindingString(d4Table);
        lblCustPackRemark.XDataBind = lblCustPackRemark.GetBPMBindingString(d4Table);

        if (bpStation != "F") {


            tableD6.SetGridAttr(d6Table);
            lblShipAddress.XDataBind = lblShipAddress.GetBPMBindingString(d6Table);
            lblDeliveryQty.XDataBind = lblDeliveryQty.GetBPMBindingString(d6Table);
            lblDeliveryDate.XDataBind = lblDeliveryDate.GetBPMBindingString(d6Table);
            lblReceiverName.XDataBind = lblReceiverName.GetBPMBindingString(d6Table);
            lblReceiverPhone.XDataBind = lblReceiverPhone.GetBPMBindingString(d6Table);
            lblLogisticsCo.XDataBind = lblLogisticsCo.GetBPMBindingString(d6Table);
        }



        #endregion
        Bind(srv);
    }

    /// <summary>
    /// 初始化多語系
    /// </summary>
    private void InitializeLang()
    {

    }
    private void Bind(FRM216Service srv)
    {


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
    <script src="../../scripts/eForm/eform216.js?20231228001"></script>
    <style>
        .pink-background {
                background-color: #f8d7da;
            }
        .blue-background {
                background-color: #cbdbf2;
            }
        .yellow-background {
                background-color: #e6dbb9;
            }
        .green-background {
                background-color: #ccf0bd;
            }
        .disabled {
            opacity: 0.5;
            pointer-events: none;
        }

</style>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <HEADER class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </HEADER>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="D" ReadOnly="true"></uc3:uceFormApplyInfoHR>
                    <br />

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_ReqDept", "需求單位")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                       <aspxform:XLabel ID="lblReqDept" runat=server text=""></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_ExpCompleteDate", "期望完成日")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XDateTimePicker ID="dtpExpCompleteDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" Enabled="false"/>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_ReqCompany", "需求公司別")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblReqCompany" runat=server text=""></aspxform:XLabel>  
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_LastDelivDate", "最晚交期日")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XDateTimePicker ID="dtpLastDelivDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" Enabled="false"/>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_ProdCompany", "生產公司別")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblProdCompany" runat="server" HiddenInput="true"></aspxform:XLabel>
                            <aspxform:XTextBox ID="hidProdCompanyID" runat="server" HiddenInput="true" style="text-align:Left;display: none;"></aspxform:XTextBox>   

                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_ProdDept", "生產單位")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblProdDept" runat="server" HiddenInput="true"></aspxform:XLabel>
                            <aspxform:XTextBox ID="hidProdDeptID" runat="server" HiddenInput="true" style="text-align:Left;display: none;"></aspxform:XTextBox>   

                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_category", "需求類別")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XCheckBox ID="chkAquaProd" runat="server" checkedValue="1" class="form-check-input" Enabled="false"/>
                             <aspxform:XCheckBox ID="chkPrepFood" runat="server" checkedValue="1" class="form-check-input" Enabled="false"/>
                            <aspxform:XTextBox ID="hidAquaProd" runat="server" HiddenInput="true" style="text-align:Left;display: none;"></aspxform:XTextBox>   
                           <aspxform:XTextBox ID="hidPrepFood" runat="server" HiddenInput="true" style="text-align:Left;display: none;"></aspxform:XTextBox>   

                        </div>
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_type", "需求類型")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XCheckBox ID="chkprocessing" runat="server" checkedValue="1" class="form-check-input" Enabled="false"/>
                            <aspxform:XCheckBox ID="chkOEM" runat="server" checkedValue="1" class="form-check-input" Enabled="false"/>
                            
                            <aspxform:XTextBox ID="hidOEM" runat="server" HiddenInput="true" style="text-align:Left;display: none;"></aspxform:XTextBox>   
                           <aspxform:XTextBox ID="hidprocessing" runat="server" HiddenInput="true" style="text-align:Left;display: none;"></aspxform:XTextBox>   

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

                    <div class="table-responsive-sm" id="div_change1" style="display:none;">
                      <div class="row TBborder">
                        <div class="col-12 Title blue-background text-center">
                            <%=PageLangs.Get("EForm216_AquaticProductsProcessing", "水產加工-需求資料")%>
                        </div>
                      </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_MatSource", "原料來源")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblMatSource" runat="server" HiddenInput="true"></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_ArrivalDate", "原料到貨日")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XDateTimePicker ID="dtpArrivalDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" Enabled="false"/>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_CASneed", "CAS需求")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblAquaProdCASReq" runat="server" HiddenInput="true"></aspxform:XLabel>                      
                        </div>
                        <div class="col-2 Title bg-gray">

                        </div>
                        <div class="col-4 ContentA AlignL">
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_Remark1", "期望加工與生產方式(含主產出與副產品)")%>
                        </div>
                        <div class="col-10 ContentA AlignL">
                            <aspxform:XCheckBox ID="chkAquaProdBased" runat="server" checkedValue="1" class="form-check-input" Enabled="false"/>
                             <aspxform:XCheckBox ID="chkAquaProdClickDesc" runat="server" checkedValue="1" class="form-check-input" Enabled="false"/>
                        <div class="w200-btn">
                            <uc3:ucHtmlText ID="lblAquaProdDesc" runat="server" />
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_Remark", "備註")%>
                        </div>
                        <div class="col-10 ContentB">
                            <uc3:ucHtmlText ID="lblAquaProdRemark" runat="server" />
                        </div>
                    </div>

                </div>
                    <div class="table-responsive-sm" id="div_change2" style="display:none;">
                      <div class="row TBborder">
                        <div class="col-12 Title green-background text-center">
                            <%=PageLangs.Get("EForm216_PPRI", "調理品加工-需求資料")%>
                        </div>
                      </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_FinProdName", "成品名稱")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblFinProdName" runat="server" HiddenInput="true"></aspxform:XLabel> 
                        </div>
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_FinProdSpec", "成品規格")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblFinProdSpec" runat="server" HiddenInput="true"></aspxform:XLabel>
                        </div>
                    </div>                         
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_PriceUnit", "計價單位")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblPriceUnit" runat="server" HiddenInput="true"></aspxform:XLabel> 
                        </div>
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_CASneed", "CAS需求")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblPrepFoodCASReq" runat="server" HiddenInput="true"></aspxform:XLabel> 
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_Remark1", "期望加工與生產方式(含主產出與副產品)")%>
                        </div>
                        <div class="col-10 ContentA AlignL">
                            <aspxform:XCheckBox ID="chkPrepProdBased" runat="server" checkedValue="1" class="form-check-input" Enabled="false"/>
                             <aspxform:XCheckBox ID="chkPrepProdClickDesc" runat="server" checkedValue="1" class="form-check-input" Enabled="false"/>
                        <div class="w200-btn">
                            <uc3:ucHtmlText ID="lblPrepProdDesc" runat="server" />
                            </div>
                        </div>
                    </div>
                        <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_Remark", "備註")%>
                        </div>
                        <div class="col-10 ContentB">
                            <uc3:ucHtmlText ID="lblPrepProdRemark" runat="server" />
                        </div>
                    </div>
                </div>

                    <div class="table-responsive-sm" id="div_change3" style="display:none;">
                      <div class="row TBborder">
                        <div class="col-12 Title pink-background text-center">
                            <%=PageLangs.Get("EForm216_CPORI", "調理品代工-需求資料")%>
                        </div>
                      </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_ProdName", "產品名稱")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblProdName" runat="server" HiddenInput="true"></aspxform:XLabel> 
                        </div>
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_ProductSpec", "產品規格")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblProductSpec" runat="server" HiddenInput="true"></aspxform:XLabel> 
                        </div>
                    </div>
                     <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_ReqQty", "需求數量")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblReqQty" runat="server" HiddenInput="true"></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_ProdTempZone", "產品溫層")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblProdTempZone" runat="server" HiddenInput="true"></aspxform:XLabel>   
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_CustMatID", "客供原料")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblCustMat" runat="server" HiddenInput="true"></aspxform:XLabel>  
                        </div>
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_CustPack", "客供包材")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblCustPack" runat="server" HiddenInput="true"></aspxform:XLabel>  
                        </div>
                    </div>  
                    
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_CustLabel", "客供標籤")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblCustLabel" runat="server" HiddenInput="true"></aspxform:XLabel> 
                        </div>
                        <div class="col-6 ContentA AlignL">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_label1", "詳如下方【客供原物料】說明")%>
                        </div>
                        
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_EightNutri", "八大營養標示代送檢驗")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblEightNutri" runat="server" HiddenInput="true"></aspxform:XLabel> 
                        </div>
                        <div class="col-6 ContentA AlignL">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_mark1", "備註:檢驗費用為5000元(未稅)，檢驗單位收貨後7-10個工作天。")%>
                        </div>
                        
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_Remark1", "期望加工與生產方式(含主產出與副產品)")%>
                        </div>
                        <div class="col-10 ContentA AlignL">
                            <aspxform:XCheckBox ID="chkPrepOEMProdBased" runat="server" checkedValue="1" class="form-check-input" Enabled="false"/>
                             <aspxform:XCheckBox ID="chkPrepOEMProdClickDesc" runat="server" checkedValue="1" class="form-check-input" Enabled="false"/>
                        <div class="w200-btn">
                            <uc3:ucHtmlText ID="lblPrepOEMProdDesc" runat="server" />
                        
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_TripPurpose", "其他加工條件")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblOthProcConds" runat="server" HiddenInput="true"></aspxform:XLabel> 
                        </div>
                    </div>
                </div>
                    <div class="table-responsive-sm" id="div_Nochange1" style="display:block;">
                      <div class="row TBborder">
                        <div class="col-12 Title bg-gray text-center">
                            <%=PageLangs.Get("EForm216_SPweight", "需求規格與重量")%>
                        </div>
                      </div>
                        
                    <div class="row TBborder">
                        <table class="table table-bordered" id="tableD1" runat="server">
                        <thead class="table-secondary">
                            <tr>
                                <th class="tg-0pky table-secondary align-middle" style="padding: 10px"><%= PageLangs.Get("eform216_DocSeq","序號") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_ReqPartNum","需求料號") %></th>
                                <th class="tg-0pky table-warning"><span class="font-red">*</span><%= PageLangs.Get("eform216_ReqFinProdName","成品名稱(部位)") %></th>
                                <th class="tg-0pky table-warning"><span class="font-red">*</span><%= PageLangs.Get("eform216_ReqSpec","規格") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_RegWeightRange","重量區間") %></th>
                                <th class="tg-0pky table-warning"><span class="font-red">*</span><%= PageLangs.Get("eform216_ReqPriceUnitID","計價單位") %></th>
                                <th class="tg-0pky table-warning"><span class="font-red">*</span><%= PageLangs.Get("eform216_ReqQty","需求數量") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_ReqAccRange","允收範圍") %></th>
                                <th class="tg-0pky table-warning"><span class="font-red">*</span><%= PageLangs.Get("eform216_ReqSalesTarget","銷售對象") %></th>
                                <th class="tg-0pky table-warning"><span class="font-red">*</span><%= PageLangs.Get("eform216_ReqSalesSchedule1","預計銷售日程(填寫預計銷售完畢時間)") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("EForm216_Remark","備註") %></th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td >
                                    <aspxform:XGridLineNo ID="xgdDocSeq" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblReqPartNum" runat="server" /></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblReqFinProdName" runat="server" /></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblReqSpec" runat="server" /></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblRegWeightRange" runat="server" /></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblReqPriceUnit" runat="server" /></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblReqFinQty" runat="server" /></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblReqAccRange" runat="server" /></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblReqSalesTarget" runat="server" /></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblReqSalesSchedule" runat="server" /></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblReqRemark" runat="server" /></td>
                            </tr>
                        </tbody>
                    </table>


                        <table class="table table-bordered" id="tableD1F" runat="server">
                        <thead class="table-secondary">
                            <tr>
                                <th class="tg-0pky table-secondary align-middle" style="padding: 10px"><%= PageLangs.Get("eform216_DocSeq","序號") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_ReqPartNum","需求料號") %></th>
                                <th class="tg-0pky table-warning"><span class="font-red">*</span><%= PageLangs.Get("eform216_ReqFinProdName","成品名稱(部位)") %></th>
                                <th class="tg-0pky table-warning"><span class="font-red">*</span><%= PageLangs.Get("eform216_ReqSpec","規格") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_RegWeightRange","重量區間") %></th>
                                <th class="tg-0pky table-warning"><span class="font-red">*</span><%= PageLangs.Get("eform216_ReqPriceUnitID","計價單位") %></th>
                                <th class="tg-0pky table-warning"><span class="font-red">*</span><%= PageLangs.Get("eform216_ReqQty","需求數量") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_ReqAccRange","允收範圍") %></th>
                                <th class="tg-0pky table-warning"><span class="font-red">*</span><%= PageLangs.Get("eform216_ReqSalesTarget","銷售對象") %></th>
                                <th class="tg-0pky table-warning"><span class="font-red">*</span> <%= PageLangs.Get("eform216_ReqSalesSchedule1","預計銷售日程(填寫預計銷售完畢時間)") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("EForm216_Remark","備註") %></th>
                            </tr>

                        </thead>
                        <tbody>
                            <tr>
                                <td >
                                    <aspxform:XGridLineNo ID="XGridLineNo1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo></td>
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtReqPartNum" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtReqFinProdName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                 <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtReqSpec" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                 <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtRegWeightRange" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="tg-0pky table-light" style="background-color: white; width:10%;">
                                 <aspxform:XDropDownList ID="ddlReqPriceUnitID" runat="server" DataTextField="DisplayValue" DataValueField="StoredValue"></aspxform:XDropDownList>
                                 <aspxform:XTextBox ID="hidReqPriceUnit" runat="server" HiddenInput="true"></aspxform:XTextBox>                                
                                </td>

                                 <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtReqFinQty" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                 <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtReqAccRange" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtReqSalesTarget" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtReqSalesSchedule" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtReqRemark" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="text-start" style="background-color:white">
                                    <button class="btn btn-secondary" type="button" onclick="delD1Row(this);" ><%=PageLangs.Get("Delete", "刪除") %></button>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                        <div class="col-2 tr-box" id ="divAddedRevisions" >
                                <button class="btn btn-secondary text-start" runat="server" id="btnAddD1" type="button" onclick="addD1Row();"><%= PageLangs.Get("eform216_AddedRevisions","新增") %></button>
                            </div>
                    </div> 
                        
                </div>
                    <div class="table-responsive-sm" id="div_change21" style="display:none;">
                      <div class="row TBborder">
                        <div class="col-12 Title green-background text-center">
                            <%=PageLangs.Get("EForm216_d2RawMat", "主原料內容")%>
                        </div>
                      </div>

                      <div class="row TBborder">
                        <table class="table table-bordered" id="tableD2" runat="server">
                        <thead class="table-secondary">
                            <tr>
                                <th class="tg-0pky table-secondary align-middle" style="padding: 10px"><%= PageLangs.Get("eform216_DocSeq","序號") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_RawMat","原料") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_RawMatName","原料名稱") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_Rawspec","規格") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_RawTempZone","溫層") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_RawQty","數量") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_RawResQty","預備量(≧5%)") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_RawArrivalDate","到貨日") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("EForm216_Remark","備註") %></th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td >
                                    <aspxform:XGridLineNo ID="XGridLineNoD2" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblRawMat" runat="server" /></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblRawMatName" runat="server" /></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblRawspec" runat="server" /></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblRawTempZone" runat="server" /></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblRawQty" runat="server" /></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblRawResQty" runat="server" /></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblRawArrivalDate" runat="server" /></td>
                                 <td class="tg-0pky"><uc3:ucHtmlText ID="lblRawRemark" runat="server" /></td>

                            </tr>
                        </tbody>
                    </table>
                    </div> 
            
                </div>
                <div class="table-responsive-sm" id="div_change31" style="display:none;">
                      <div class="row TBborder">
                        <div class="col-12 Title pink-background text-center">
                            <%=PageLangs.Get("EForm216_d3CustRawMat", "客供原物料")%>
                        </div>
                      </div>
                        
                    <div class="row TBborder">
                        <table class="table table-bordered" id="tableD3" runat="server">
                        <thead class="table-secondary">
                            <tr>
                                <th class="tg-0pky table-secondary align-middle" style="padding: 10px"><%= PageLangs.Get("eform216_DocSeq","序號") %></th>
                                <th class="tg-0pky table-warning" style="color: red;"><%= PageLangs.Get("eform216_CustRawMat","客供原料") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_CustMatName","原料名稱") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_Remark","規格") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_CustTempZone","溫層") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_CustQty","數量") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_CustResQty","預備量(≧5%)") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_CustArrivalDate","到貨日") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("EForm216_Remark","備註") %></th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td >
                                <aspxform:XGridLineNo ID="XGridLineNoD3" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblCustRawMat" runat="server" /></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblCustMatName" runat="server" /></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblCustspec" runat="server" /></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblCustTempZone" runat="server" /></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblCustQty" runat="server" /></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblCustResQty" runat="server" /></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblCustArrivalDate" runat="server" /></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblCustRemark" runat="server" /></td>

                            </tr>
                        </tbody>
                    </table>

                    </div> 

                    <div class="row TBborder">
                        <table class="table table-bordered" id="tableD4" runat="server">
                        <thead class="table-secondary">
                            <tr>
                                <th class="tg-0pky table-secondary align-middle" style="padding: 10px"><%= PageLangs.Get("eform216_DocSeq","序號") %></th>
                                <th class="tg-0pky table-secondary" style="color: red;"><%= PageLangs.Get("eform216_CustPack","客供包材") %></th>
                                <th class="tg-0pky table-secondary"><%= PageLangs.Get("eform216_CustPackName","包材名稱") %></th>
                                <th class="tg-0pky table-secondary"><%= PageLangs.Get("eform216_CustPackSize","尺寸(長x寬/毫米)") %></th>
                                <th class="tg-0pky table-secondary"><%= PageLangs.Get("eform216_CustPackMaterial","材質") %></th>
                                <th class="tg-0pky table-secondary"><%= PageLangs.Get("eform216_CustQty","數量") %></th>
                                <th class="tg-0pky table-secondary"><%= PageLangs.Get("eform216_CustPackQty","預備量(≧4%)") %></th>
                                <th class="tg-0pky table-secondary"><%= PageLangs.Get("eform216_CustPackArrivalDate","到貨日") %></th>
                                <th class="tg-0pky table-secondary"><%= PageLangs.Get("EForm216_Remark","備註") %></th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td >
                                    <aspxform:XGridLineNo ID="XGridLineNoD4" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblCustPackD4" runat="server" /></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblCustPackD4Name" runat="server" /></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblCustPackSize" runat="server" /></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblCustPackMaterial" runat="server" /></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblCustQtyD4" runat="server" /></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblCustPackQtyD4" runat="server" /></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblCustPackArrivalDate" runat="server" /></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblCustPackRemark" runat="server" /></td>
                            </tr>
                        </tbody>
                    </table>

                    </div> 

                     <div class="row TBborder">
                        <table class="table table-bordered" id="tableD5" runat="server">
                        <thead class="table-secondary">
                            <tr>
                                <th class="tg-0pky table-secondary align-middle" style="padding: 10px"><%= PageLangs.Get("eform216_DocSeq","序號") %></th>
                                <th class="tg-0pky table-danger" style="color: red;"><%= PageLangs.Get("eform216_CLabel","客供標籤") %></th>
                                <th class="tg-0pky table-danger"><%= PageLangs.Get("eform216_CLabelName","標籤名稱") %></th>
                                <th class="tg-0pky table-danger"><%= PageLangs.Get("eform216_CLabelSize","尺寸(長x寬/毫米)") %></th>
                                <th class="tg-0pky table-danger"><%= PageLangs.Get("eform216_CLabelMaterial","材質") %></th>
                                <th class="tg-0pky table-danger"><%= PageLangs.Get("eform216_CustPackQty","數量") %></th>
                                <th class="tg-0pky table-danger"><%= PageLangs.Get("eform216_CLabelQty","預備量(≧4%)") %></th>
                                <th class="tg-0pky table-danger"><%= PageLangs.Get("eform216_CLabelRemark","到貨日") %></th>
                                <th class="tg-0pky table-danger"><%= PageLangs.Get("EForm216_Remark","備註") %></th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td >
                                    <aspxform:XGridLineNo ID="XGridLineNoD5" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblCLabel" runat="server" /></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblCLabelName" runat="server" /></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblCLabelSize" runat="server" /></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblCLabelMaterial" runat="server" /></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblCustPackQty" runat="server" /></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblCLabelQty" runat="server" /></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblCuLabelArrivalDate" runat="server" /></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblCLabelRemark" runat="server" /></td>

                            </tr>
                        </tbody>
                    </table>

                    </div> 

                </div>

                    <div class="table-responsive-sm" id="div_Onchange2" style="display:block;">
                      <div class="row TBborder">
                        <div class="col-12 Title bg-gray text-center">
                            <%=PageLangs.Get("EForm216_InnerBag", "內袋包裝")%>
                        </div>
                      </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray LineR">
                                <%=PageLangs.Get("EForm216_SalesType", "內銷/外銷")%>
                            </div>
                            <div class="col-2 Title bg-gray LineR">
                                <%=PageLangs.Get("EForm216_BagMat", "內袋包材")%>
                            </div>
                            <div class="col-1 Title bg-gray LineR">
                                <%=PageLangs.Get("EForm216_BagSize1", "內袋尺寸(長x寬/毫米)")%>
                            </div>
                            <div class="col-1 Title bg-gray LineR">
                                <%=PageLangs.Get("EForm216_BagColor", "內袋顏色")%>
                            </div>
                            <div class="col-2 Title bg-gray LineR">
                                <%=PageLangs.Get("EForm216_Tray", "托盤")%>
                            </div>
                            <div class="col-2 Title bg-gray LineR">
                                <%=PageLangs.Get("EForm216_LabelType", "標籤種類")%>
                            </div>
                            <div class="col-1 Title bg-gray LineR">
                                <%=PageLangs.Get("EForm216_LabelPos", "標籤位置")%>
                            </div>
                            <div class="col-1 Title bg-gray LineR">
                                <%=PageLangs.Get("EForm216_InnerPackRemark", "內袋包裝備註")%>
                            </div>
                        </div>
                        <div class="row TBborder" id="div_InnerBagStation">
                            <div class="col-2 ContentB LineR">
                                <aspxform:XLabel ID="lblSalesType" runat="server" HiddenInput="true"></aspxform:XLabel>
                                </div>
                            <div class="col-2 ContentB LineR">
                                <aspxform:XLabel ID="lblInnerBagMat" runat="server" HiddenInput="true"></aspxform:XLabel>
                            </div>
                            <div class="col-1 ContentA AlignC LineR">
                                <aspxform:XLabel ID="lblInnerBagSize" runat="server" HiddenInput="true"></aspxform:XLabel>
                            </div>
                            <div class="col-1 ContentA AlignC LineR">
                                <aspxform:XLabel ID="lblInnerBagColor" runat="server" HiddenInput="true"></aspxform:XLabel>
                            </div>
                            <div class="col-2 ContentB LineR">
                                <aspxform:XLabel ID="lblTray" runat="server" HiddenInput="true"></aspxform:XLabel>
                            </div>
                            <div class="col-2 ContentB LineR">
                                <aspxform:XLabel ID="lblLabelType" runat="server" HiddenInput="true"></aspxform:XLabel>
                            </div>
                            <div class="col-1 ContentA AlignC LineR">
                                <aspxform:XLabel ID="lblLabelPos" runat="server" HiddenInput="true"></aspxform:XLabel>
                            </div>
                            <div class="col-1 ContentA AlignC">
                                <aspxform:XLabel ID="lblInnerPackRemark" runat="server" HiddenInput="true"></aspxform:XLabel>
                            </div>

                            <%--關卡F使用--%>
                            <div class="col-2 ContentB LineR">
                              <aspxform:XDropDownList ID="ddlSalesTypeID" runat="server" DataTextField="DisplayValue" DataValueField="StoredValue" ></aspxform:XDropDownList>
                                 <aspxform:XTextBox ID="hidSalesType" runat="server" HiddenInput="true"></aspxform:XTextBox>  
                                </div>
                            <div class="col-2 ContentB LineR">
                                    <aspxform:XDropDownList ID="ddlInnerBagMatID" runat="server" DataTextField="DisplayValue" DataValueField="StoredValue"></aspxform:XDropDownList>
                                 <aspxform:XTextBox ID="hidInnerBagMat" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                            <div class="col-1 ContentA AlignC LineR">
                                <aspxform:XTextBox ID="txtInnerBagSize" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                            <div class="col-1 ContentA AlignC LineR">
                            <aspxform:XTextBox ID="txtInnerBagColor" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                            <div class="col-2 ContentB LineR">
                                        <aspxform:XDropDownList ID="ddlTrayID" runat="server" DataTextField="DisplayValue" DataValueField="StoredValue" ></aspxform:XDropDownList>
                                 <aspxform:XTextBox ID="hidTray" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                            <div class="col-2 ContentB LineR">
                                        <aspxform:XDropDownList ID="ddlLabelTypeID" runat="server" DataTextField="DisplayValue" DataValueField="StoredValue" ></aspxform:XDropDownList>
                                 <aspxform:XTextBox ID="hidLabelType" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                            <div class="col-1 ContentA AlignC LineR">
                                <aspxform:XTextBox ID="txtLabelPos" runat="server" BorderColor="#DCDCDC" BorderWidth="1" ></aspxform:XTextBox>
                            </div>
                            <div class="col-1 ContentA AlignC">
                                <aspxform:XTextBox ID="txtInnerPackRemark" runat="server" BorderColor="#DCDCDC" BorderWidth="1" ></aspxform:XTextBox>
                            </div>

                        </div>

                    </div>



       


                    <div class="table-responsive-sm" id="div_Onchange3" style="display:block;">
                      <div class="row TBborder">
                        <div class="col-12 Title bg-gray text-center">
                            <%=PageLangs.Get("EForm216_ForeignPack", "外箱包裝")%>
                        </div>
                      </div>
                        <div class="row TBborder">
                        <div class="col-2 Title bg-gray LineR">
                            <%=PageLangs.Get("EForm216_QtyOrPack", "定量/定包")%>
                        </div>
                        <div class="col-2 Title bg-gray LineR">
                            <%=PageLangs.Get("EForm216_ForeignPackMat", "外箱包材")%>
                        </div>
                        <div class="col-1 Title bg-gray LineR">
                            <%=PageLangs.Get("EForm216_PackSize1", "外箱尺寸(長x寬x高/毫米)")%>
                        </div>
                        <div class="col-2 Title bg-gray LineR">
                            <%=PageLangs.Get("EForm216_PackingMethod", "裝箱方式")%>
                        </div>
                        <div class="col-1 Title bg-gray LineR">
                            <%=PageLangs.Get("EForm216_RegNumber", "箱入數")%>
                        </div>
                        <div class="col-2 Title bg-gray LineR">
                            <%=PageLangs.Get("EForm216_ForeignLabel", "外箱標籤")%>
                        </div>
                        <div class="col-1 Title bg-gray LineR">
                            <%=PageLangs.Get("EForm216_ForeignLabelPos", "標籤位置")%>
                        </div>
                        <div class="col-1 Title bg-gray LineR">
                            <%=PageLangs.Get("EForm216_PaymentTerms", "外箱包裝備註")%>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 ContentB LineR">
                            <aspxform:XLabel ID="lblQtyOrPack" runat="server" HiddenInput="true"></aspxform:XLabel>
                        </div>
                        <div class="col-2 ContentB BrText LineR">
                            <aspxform:XLabel ID="lblForeignPackMat" runat="server" HiddenInput="true"></aspxform:XLabel>
                        </div>
                        <div class="col-1 ContentA AlignC LineR">
                            <aspxform:XLabel ID="lblForeignPackSize" runat="server" HiddenInput="true"></aspxform:XLabel>
                        </div>
                        <div class="col-2 ContentA AlignC LineR">
                            <aspxform:XLabel ID="lblPackingMethod" runat="server" HiddenInput="true"></aspxform:XLabel>
                        </div>
                        <div class="col-1 ContentB AlignC LineR">
                            <aspxform:XLabel ID="lblRegNumber" runat="server" HiddenInput="true"></aspxform:XLabel>
                        </div>
                        <div class="col-2 ContentB LineR">
                            <aspxform:XLabel ID="lblForeignLabel" runat="server" HiddenInput="true"></aspxform:XLabel>
                        </div>
                        <div class="col-1 ContentA AlignC LineR">
                            <aspxform:XLabel ID="lblForeignLabelPos" runat="server" HiddenInput="true"></aspxform:XLabel>
                        </div>
                        <div class="col-1 ContentA AlignC">
                            <aspxform:XLabel ID="lblForeignPackRemark" runat="server" HiddenInput="true"></aspxform:XLabel>
                        </div>

                        <%--關卡F使用--%>
                        <div class="col-2 ContentB LineR">
                             <aspxform:XDropDownList ID="ddlQtyOrPackID" runat="server" DataTextField="DisplayValue" DataValueField="StoredValue"></aspxform:XDropDownList>
                             <aspxform:XTextBox ID="hidQtyOrPack" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 ContentB BrText LineR">
                              <aspxform:XDropDownList ID="ddlForeignPackMatID" runat="server" DataTextField="DisplayValue" DataValueField="StoredValue"></aspxform:XDropDownList>
                             <aspxform:XTextBox ID="hidForeignPackMat" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                        <div class="col-1 ContentA AlignC LineR">
                            <aspxform:XTextBox ID="txtForeignPackSize" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 ContentA AlignC LineR">
                            <aspxform:XTextBox ID="txtPackingMethod" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-1 ContentB AlignC LineR">
                            <aspxform:XTextBox ID="txtRegNumber" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 ContentB LineR">
                               <aspxform:XDropDownList ID="ddlForeignLabelID" runat="server" DataTextField="DisplayValue" DataValueField="StoredValue"></aspxform:XDropDownList>
                             <aspxform:XTextBox ID="hidForeignLabel" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                        <div class="col-1 ContentA AlignC LineR">
                            <aspxform:XTextBox ID="txtForeignLabelPos" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-1 ContentA AlignC">
                            <aspxform:XTextBox ID="txtForeignPackRemark" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>

                    </div>
            



                    

                    <div class="table-responsive-sm" id="div_change32" style="display:none;">
                      <div class="row TBborder">
                        <div class="col-12 Title pink-background text-center">
                            <%=PageLangs.Get("EForm216_PaymentCalculation", "付款及計日條件")%>
                        </div>
                      </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_PaymentTerms", "付款條件")%>
                        </div>
                        <div class="col-2 ContentA AlignL">
                            <aspxform:XLabel ID="lblPaymentTerms" runat="server" HiddenInput="true"></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_DownPayment", "訂金")%>
                        </div>
                        <div class="col-2 ContentA AlignL">
                            <aspxform:XLabel ID="lblDownPayment" runat="server" HiddenInput="true"></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_FinalPayTerms", "尾款條件")%>
                        </div>
                        <div class="col-2 ContentA AlignL">
                            <aspxform:XLabel ID="lblFinalPayTerms" runat="server" HiddenInput="true"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_ProdStartDate", "生產起算日")%>
                        </div>
                        <div class="col-2 ContentA AlignL">
                            <aspxform:XLabel ID="lblProdStartDate" runat="server" HiddenInput="true"></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_ShippingCost", "運費")%>
                        </div>
                        <div class="col-2 ContentA AlignL">
                            <aspxform:XLabel ID="lblShippingCost" runat="server" HiddenInput="true"></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_DefAgreement", "瑕疵品協議")%>
                        </div>
                        <div class="col-2 ContentA AlignL">
                            <aspxform:XLabel ID="lblDefAgreement" runat="server" HiddenInput="true"></aspxform:XLabel>
                        </div>
                    </div>
                </div>
                    
                    <div class="table-responsive-sm" id="div_change33" style="display:none;">
                      <div class="row TBborder">
                        <div class="col-12 Title pink-background text-center">
                            <%=PageLangs.Get("EForm216_ShippingInformation", "貨運及出貨資料")%>
                        </div>
                      </div>

                      <div class="row TBborder">
                        <table class="table table-bordered" id="tableD6" runat="server">
                        <thead class="table-secondary">
                            <tr>
                                <th class="tg-0pky table-secondary align-middle" style="padding: 10px"><%= PageLangs.Get("eform216_DocSeq","序號") %></th>
                                <th class="tg-0pky table-warning"><%=PageLangs.Get("EForm216_ShipAddress", "收貨地址")%></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_DeliveryQty","配送數量") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_ShippingDate","配送日期") %></th>
                                <th class="tg-0pky table-warning"><%=PageLangs.Get("EForm216_ReceiverName", "收貨人姓名")%></th>
                                <th class="tg-0pky table-warning"><%=PageLangs.Get("EForm216_ReceiverPhone", "收貨人電話")%></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_LogisticsCompany","物流公司(客戶派車請填物流公司)") %></th>
                
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td >
                                    <aspxform:XGridLineNo ID="XGridLineNoD6" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblShipAddress" runat="server" /></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblDeliveryQty" runat="server" /></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblDeliveryDate" runat="server" /></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblReceiverName" runat="server" /></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblReceiverPhone" runat="server" /></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblLogisticsCo" runat="server" /></td>
          
                            </tr>
                        </tbody>
                    </table>

                        <table class="table table-bordered" id="tableD6F" runat="server">
                        <thead class="table-secondary">
                            <tr>
                                <th class="tg-0pky table-secondary align-middle" style="padding: 10px"><%= PageLangs.Get("eform216_DocSeq","序號") %></th>
                                <th class="tg-0pky table-warning"><%=PageLangs.Get("EForm216_ShipAddress", "收貨地址")%></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_DeliveryQty","配送數量") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_ShippingDate","配送日期") %></th>
                                <th class="tg-0pky table-warning"><%=PageLangs.Get("EForm216_ReceiverName", "收貨人姓名")%></th>
                                <th class="tg-0pky table-warning"><%=PageLangs.Get("EForm216_ReceiverPhone", "收貨人電話")%></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_LogisticsCompany","物流公司(客戶派車請填物流公司)") %></th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td >
                                    <aspxform:XGridLineNo ID="XGridLineNoD6F" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo></td>
                                <td class="tg-0pky table-light" style="background-color: white; width: 40%;">
                                    <aspxform:XTextBox ID="txtShipAddress" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtDeliveryQty" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                 <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtDeliveryDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                 <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtReceiverName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="tg-0pky table-light" style="background-color: white;">
                                 <aspxform:XTextBox ID="txtReceiverPhone" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>                                
                                </td>

                                 <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtLogisticsCo" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                               
                                <td class="text-start" style="background-color:white">
                                    <button class="btn btn-secondary" type="button" onclick="delD6Row(this);" ><%=PageLangs.Get("Delete", "刪除") %></button>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                            <div class="col-2 tr-box" id ="divAdd_change34" >
                                <button class="btn btn-secondary text-start" runat="server" id="btnAddD6" type="button" onclick="addD6Row();"><%= PageLangs.Get("eform216_AddedRevisions","新增") %></button>
                            </div>
                    </div> 
            
                </div>

                    <div class="table-responsive-sm" id="div_change33StationF" style="display:none;">
                      <div class="row TBborder">
                        <div class="col-12 Title pink-background text-center">
                            <%=PageLangs.Get("EForm216_ShippingInformation", "貨運及出貨資料")%>
                        </div>
                      </div>
                        
                    <div class="row TBborder">
                        
                        
                    </div> 
                        
                </div>
                    <div class="mt-4">
                    <!-- 各表單內容 -->
                    <uc3:ucSelectCoSign id="ucSelectCoSign" runat="server" ReadOnly="true"></uc3:ucSelectCoSign>
                    <uc3:uceFormFileUpload id="uceFormFileUpload" runat="server" ReadOnly="true"></uc3:uceFormFileUpload>
                    <uc3:ucUsereFormHistory id="ucUsereFormHistory" runat="server" ReadOnly="true"></uc3:ucUsereFormHistory>
                    <uc3:uceSignHistory id="uceSignHistory" runat="server"></uc3:uceSignHistory>
                    <uc3:uceFormComment id="uceFormComment" runat="server"></uc3:uceFormComment>
                    <uc3:ucFlowMetro id="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                    <uc3:uceFormApply id="uceFormApply" runat="server"></uc3:uceFormApply>
                </div>
                </div>
            </section>
            <footer>
            </footer>
            <div>
                <input type="hidden" id="hidBpStation" runat="server">
            </div>
            <div>
            </div>
        </div>
        <uc3:loading id="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
		TOPCO.FnBeforeDraft = function (data) {
			//暫存前事件
            return DoTransaction(data);
		};

		TOPCO.FnBeforeSubmit = function (data) {
			//送件前事件
            return DoTransaction(data);
		};
		
		TOPCO.FnsReady.push(function () {
			//表單載入後事件
        });
		TOPCO.FnAfterPost = function (data) {
			//送件提交後事件              
        };
		TOPCO.FnAfterRecedeApply = function (data) {
			//退件給申請人事件  
		};	
		TOPCO.FnAfterRecedeOther = function (data) {
			//退件給非申請人事件
        };

        //必填欄位
        validateMsg = {

            CheckPrepFoodValue: '<%= PageLangs.Get("eform216_CheckPrepFoodValue", "需求類別必填")%>',
            chooseCASValue: '<%= PageLangs.Get("eform216_chooseCASValue", "請選擇CAS需求")%>',
            dtpArrivalDateValue: '<%= PageLangs.Get("eform216_ArrivalDateValue", "原料到貨日必填")%>',
            txtFinProdNameValue: '<%= PageLangs.Get("eform216_FinProdNameValue", "成品名稱必填")%>',
            txtFinProdSpecValue: '<%= PageLangs.Get("eform216_FinProdSpecValue", "成品規格必填")%>',
            ddlPriceUnitIDValue: '<%= PageLangs.Get("eform216_PriceUnitIDValue", "計價單位必填")%>',
            txtProdNameValue: '<%= PageLangs.Get("eform216_ProdNameValue", "產品名稱必填")%>',
            txtProductSpecValue: '<%= PageLangs.Get("eform216_ProductSpecValue", "產品規格必填")%>',
            ddlCustMatIDValue: '<%= PageLangs.Get("eform216_CustMatIDValue", "客供原料必填")%>',
            ddlCustPackIDValue: '<%= PageLangs.Get("eform216_CustPackIDValue", "客供包材必填")%>',
            txtReqQtyValue: '<%= PageLangs.Get("eform216_ReqQtyValue", "需求數量必填")%>',
            ddlProdTempZoneIDValue: '<%= PageLangs.Get("eform216_ProdTempZoneIDValue", "產品溫層必填")%>',
            ddlCustLabelIDValue: '<%= PageLangs.Get("eform216_CustLabelIDValue", "客供標籤必填")%>',
            ddlEightNutriIDValue: '<%= PageLangs.Get("eform216_EightNutriIDValue", "八大營養標示代送檢驗必填必填")%>',
            chkPrepOEMProdBasedValue: '<%= PageLangs.Get("eform216_PrepOEMProdBasedValue", "期望加工與生產方式(含主產出與副產品)必填")%>',
            dtpExpCompleteDateValue: '<%= PageLangs.Get("eform216_ExpCompleteDateValue", "期望完成日必填")%>',
            txtAquaProdDescValue: '<%= PageLangs.Get("eform216_AquaProdDescValue", "請填寫:期望加工與生產方式-說明")%>',
            dtpCOMPAREDateValue: '<%= PageLangs.Get("eform216_COMPAREDateValue", "最晚交期日不可早於期望完成日")%>',


            txtReqSalesTargetValue: '<%= PageLangs.Get("eform216_ReqSalesTargetValue", "銷售對象必填")%>',
            txtReqSalesScheduleValue: '<%= PageLangs.Get("eform216_ReqSalesScheduleValueValue", "預計銷售日程必填")%>',
            txtCustRawMatValue: '<%= PageLangs.Get("eform216_CustRawMatValue", "客供原料必填")%>',
            txtCustMatNameValue: '<%= PageLangs.Get("eform216_CustMatNameValueValue", "原料名稱必填")%>',
            txtCustArrivalDateValue: '<%= PageLangs.Get("eform216_txtCustArrivalDateValue", "客供原料到貨日必填")%>',
            ddlCustTempZoneIDValue: '<%= PageLangs.Get("eform216_CustTempZoneIDValue", "溫層必填")%>',
            txtCustQtyValue: '<%= PageLangs.Get("eform216_CustQtyValue", "數量必填")%>',
            
        };

        valueText = {
            checkboxalert: '<%= PageLangs.Get("eform216_checkboxalert", "需求類別只能選一項")%>',
            checkOEMValueChangealert1Value: '<%= PageLangs.Get("eform216_checkboxalert2", "需求類型只能選一項")%>',
        };
        </script>
    </form>
</body>
</html>
