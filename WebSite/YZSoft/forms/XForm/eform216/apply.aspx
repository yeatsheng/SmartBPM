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
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcHtmlText.ascx" TagName="ucHtmlText" TagPrefix="uc3" %>
<script runat="server">
    protected void Page_Load(object sender, EventArgs e)
    {//
        var masterTable = "FRM216";
        var d1Table = "FRM216_D1";
        var d2Table = "FRM216_D2";
        var d3Table = "FRM216_D3";
        var d4Table = "FRM216_D4";
        var d5Table = "FRM216_D5";
        var d6Table = "FRM216_D6";
        var srv = new FRM216Service(_dbSrv);
        var formName = PageLangs.Get("EFormName_216", "業務加工需求申請單");
        Title = formName;
        uceFormHeader.FormName = formName;
        var bpStation = GetBPstation();
        hidBpStation.Value = bpStation;

        lblReqDept.Text = LoginUser.UserDeptName;
        hidReqDeptID.Text = LoginUser.UserDeptNo;
        lblReqCompany.Text = LoginUser.CoAbbv;
        hidReqCompanyID.Text = LoginUser.CoCode;

        //1226
        //自製=>代工
        //加工=>自製
        // 多國語處理
        InitializeLang();
        chkAquaProd.Text = PageLangs.Get("EForm216_chkAquaProd", "水產品");
        chkPrepFood.Text = PageLangs.Get("EForm216_PrepFood", "調理品");
        chkOEM.Text = PageLangs.Get("EForm216_OEM", "代工");
        chkprocessing.Text = PageLangs.Get("EForm216_OEM1", "自製");

        //水產加工
        chkAquaProdBased.Text = PageLangs.Get("EForm216_ProdBased", "依過去製程");
        chkAquaProdClickDesc.Text = PageLangs.Get("EForm216_ProdClickDesc", "說明：");
        //調理品加工
        chkPrepProdBased.Text = PageLangs.Get("EForm216_ProdBased", "依過去製程");
        chkPrepProdClickDesc.Text = PageLangs.Get("EForm216_ProdClickDesc", "說明：");
        //調理品代工
        chkPrepOEMProdBased.Text = PageLangs.Get("EForm216_ProdBased", "依過去製程");
        chkPrepOEMProdClickDesc.Text = PageLangs.Get("EForm216_ProdClickDesc", "說明：");
        if (Request["did"] != null)//草稿
        {
            //rblAreaId.Enabled = false;//出差地區
        }


        if (Request["tid"] != null)
        {

        }

        #region BPM綁定主表資料欄位
        using (var ee = _dbSrv.CreateExecutionEngine(Topco.DAL.Services.DB.ConnStringEnum.BPMFORMDBConnString))
        {
            //需求單位
            lblReqDept.XDataBind = lblReqDept.GetBPMBindingString(masterTable);
            hidReqDeptID.XDataBind = hidReqDeptID.GetBPMBindingString(masterTable);
            //需求公司別
            lblReqCompany.XDataBind = lblReqCompany.GetBPMBindingString(masterTable);
            hidReqCompanyID.XDataBind = hidReqCompanyID.GetBPMBindingString(masterTable);

            //生產公司別
            ddlProdCompanyID.XDataBind = ddlProdCompanyID.GetBPMBindingString(masterTable);
            hidProdCompany.XDataBind = hidProdCompany.GetBPMBindingString(masterTable);
            ddlProdCompanyID.DataSource = srv.GetProdCompany(ee);
            ddlProdCompanyID.DataBind();
            hidProdCompany.HiddenExpress = string.Format("javascript('ProdCompanyIDValueChange',{0})", ddlProdCompanyID.XDataBind);

            ddlProdDeptID.HiddenExpress = string.Format("javascript('ProdCompanyToProdDeptChange',{0})", ddlProdCompanyID.XDataBind);
            //生產單位
            ddlProdDeptID.XDataBind = ddlProdDeptID.GetBPMBindingString(masterTable);
            hidProdDept.XDataBind = hidProdDept.GetBPMBindingString(masterTable);
            //ddlProdDeptID.DataSource = srv.GetProdDept(ee);
            
            ddlProdDeptID.DataSource = srv.GetProdDept(hidProdCompany.Text);
            ddlProdDeptID.DataBind();
            hidProdDept.HiddenExpress = string.Format("javascript('ProdDeptIDValueChange',{0})", ddlProdDeptID.XDataBind);


            //資料來源
            ddlMatSourceID.XDataBind = ddlMatSourceID.GetBPMBindingString(masterTable);
            hidMatSource.XDataBind = hidMatSource.GetBPMBindingString(masterTable);
            ddlMatSourceID.DataSource = srv.GetMatSource(ee);
            ddlMatSourceID.DataBind();
            hidMatSource.HiddenExpress = string.Format("javascript('MatSourceIDValueChange',{0})", ddlMatSourceID.XDataBind);

            //水產加工CAS需求
            ddlAquaProdCASReqID.XDataBind = ddlAquaProdCASReqID.GetBPMBindingString(masterTable);
            hidAquaProdCASReq.XDataBind = hidAquaProdCASReq.GetBPMBindingString(masterTable);
            ddlAquaProdCASReqID.DataSource = srv.GetAquaProdCASReq(ee);
            ddlAquaProdCASReqID.DataBind();
            hidAquaProdCASReq.HiddenExpress = string.Format("javascript('AquaProdCASReqIDValueChange',{0})", ddlAquaProdCASReqID.XDataBind);

            //計價單位
            ddlPriceUnitID.XDataBind = ddlPriceUnitID.GetBPMBindingString(masterTable);
            hidPriceUnit.XDataBind = hidPriceUnit.GetBPMBindingString(masterTable);
            ddlPriceUnitID.DataSource = srv.GetPriceUnit(ee);
            ddlPriceUnitID.DataBind();
            hidPriceUnit.HiddenExpress = string.Format("javascript('PriceUnitIDValueChange',{0})", ddlPriceUnitID.XDataBind);

            //調理品加工CAS需求
            ddlPrepFoodCASReqID.XDataBind = ddlPrepFoodCASReqID.GetBPMBindingString(masterTable);
            hidPrepFoodCASReq.XDataBind = hidPrepFoodCASReq.GetBPMBindingString(masterTable);
            ddlPrepFoodCASReqID.DataSource = srv.GetPrepFoodCASReq(ee);
            ddlPrepFoodCASReqID.DataBind();
            hidPrepFoodCASReq.HiddenExpress = string.Format("javascript('PrepFoodCASReqIDValueChange',{0})", ddlPrepFoodCASReqID.XDataBind);

            //客供原料
            ddlCustMatID.XDataBind = ddlCustMatID.GetBPMBindingString(masterTable);
            hidCustMat.XDataBind = hidCustMat.GetBPMBindingString(masterTable);
            ddlCustMatID.DataSource = srv.GetCustMat(ee);
            ddlCustMatID.DataBind();
            hidCustMat.HiddenExpress = string.Format("javascript('CustMatIDValueChange',{0})", ddlCustMatID.XDataBind);
            //客供包材
            ddlCustPackID.XDataBind = ddlCustMatID.GetBPMBindingString(masterTable);
            hidCustPack.XDataBind = hidCustPack.GetBPMBindingString(masterTable);
            ddlCustPackID.DataSource = srv.GetCustMat(ee);
            ddlCustPackID.DataBind();
            hidCustPack.HiddenExpress = string.Format("javascript('CustPackIDValueChange',{0})", ddlCustPackID.XDataBind);

            //產品溫層
            ddlProdTempZoneID.XDataBind = ddlProdTempZoneID.GetBPMBindingString(masterTable);
            hidProdTempZone.XDataBind = hidProdTempZone.GetBPMBindingString(masterTable);
            ddlProdTempZoneID.DataSource = srv.GetProdTempZone(ee);
            ddlProdTempZoneID.DataBind();
            hidProdTempZone.HiddenExpress = string.Format("javascript('ProdTempZoneIDValueChange',{0})", ddlProdTempZoneID.XDataBind);

            //客供標籤
            ddlCustLabelID.XDataBind = ddlCustLabelID.GetBPMBindingString(masterTable);
            hidCustLabel.XDataBind = hidCustLabel.GetBPMBindingString(masterTable);
            ddlCustLabelID.DataSource = srv.GetCustLabel(ee);
            ddlCustLabelID.DataBind();
            hidCustLabel.HiddenExpress = string.Format("javascript('CustLabelIDValueChange',{0})", ddlCustLabelID.XDataBind);

            //八大
            ddlEightNutriID.XDataBind = ddlEightNutriID.GetBPMBindingString(masterTable);
            hidEightNutri.XDataBind = hidEightNutri.GetBPMBindingString(masterTable);
            ddlEightNutriID.DataSource = srv.GetEightNutri(ee);
            ddlEightNutriID.DataBind();
            hidEightNutri.HiddenExpress = string.Format("javascript('EightNutriValueChange',{0})", ddlEightNutriID.XDataBind);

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

            //外箱標籤
            ddlForeignLabelID.XDataBind = ddlForeignLabelID.GetBPMBindingString(masterTable);
            hidForeignLabel.XDataBind = hidForeignLabel.GetBPMBindingString(masterTable);
            ddlForeignLabelID.DataSource = srv.GetForeignLabelID(ee);
            ddlForeignLabelID.DataBind();
            hidForeignLabel.HiddenExpress = string.Format("javascript('ForeignLabelIDValueChange',{0})", ddlForeignLabelID.XDataBind);

            //d1
            ddlReqPriceUnitID.XDataBind = ddlReqPriceUnitID.GetBPMBindingString(d1Table);
            hidReqPriceUnit.XDataBind = hidReqPriceUnit.GetBPMBindingString(d1Table);
            ddlReqPriceUnitID.DataSource = srv.GetPriceUnit(ee);
            ddlReqPriceUnitID.DataBind();
            hidReqPriceUnit.HiddenExpress = string.Format("javascript('ReqPriceUnitIDValueChange',{0})", ddlReqPriceUnitID.XDataBind);

            //d2
            ddlRawTempZoneID.XDataBind = ddlRawTempZoneID.GetBPMBindingString(d2Table);
            hidRawTempZone.XDataBind = hidRawTempZone.GetBPMBindingString(d2Table);
            ddlRawTempZoneID.DataSource = srv.GetProdTempZone(ee);
            ddlRawTempZoneID.DataBind();
            hidRawTempZone.HiddenExpress = string.Format("javascript('RawTempZoneIDValueChange',{0})", ddlRawTempZoneID.XDataBind);

            //d3
            ddlCustTempZoneID.XDataBind = ddlCustTempZoneID.GetBPMBindingString(d3Table);
            hidCustTempZone.XDataBind = hidCustTempZone.GetBPMBindingString(d3Table);
            ddlCustTempZoneID.DataSource = srv.GetProdTempZone(ee);
            ddlCustTempZoneID.DataBind();
            hidCustTempZone.HiddenExpress = string.Format("javascript('CustTempZoneIDValueChange',{0})", ddlCustTempZoneID.XDataBind);

        }


        dtpExpCompleteDate.XDataBind = dtpExpCompleteDate.GetBPMBindingString(masterTable);
        dtpLastDelivDate.XDataBind = dtpLastDelivDate.GetBPMBindingString(masterTable);
        chkAquaProd.XDataBind = chkAquaProd.GetBPMBindingString(masterTable);
        chkPrepFood.XDataBind = chkPrepFood.GetBPMBindingString(masterTable);
        chkOEM.XDataBind = chkOEM.GetBPMBindingString(masterTable);
        chkprocessing.XDataBind = chkprocessing.GetBPMBindingString(masterTable);
        dtpArrivalDate.XDataBind = dtpArrivalDate.GetBPMBindingString(masterTable);//原料到貨日
        chkAquaProdBased.XDataBind = chkAquaProdBased.GetBPMBindingString(masterTable);
        chkAquaProdClickDesc.XDataBind = chkAquaProdClickDesc.GetBPMBindingString(masterTable);
        txtAquaProdDesc.XDataBind = txtAquaProdDesc.GetBPMBindingString(masterTable);
        txtAquaProdRemark.XDataBind = txtAquaProdRemark.GetBPMBindingString(masterTable);
        txtFinProdName.XDataBind = txtFinProdName.GetBPMBindingString(masterTable);
        txtFinProdSpec.XDataBind = txtFinProdSpec.GetBPMBindingString(masterTable);
        chkPrepProdBased.XDataBind = chkPrepProdBased.GetBPMBindingString(masterTable);
        chkPrepProdClickDesc.XDataBind = chkPrepProdClickDesc.GetBPMBindingString(masterTable);
        txtPrepProdDesc.XDataBind = txtPrepProdDesc.GetBPMBindingString(masterTable);
        txtPrepProdRemark.XDataBind = txtPrepProdRemark.GetBPMBindingString(masterTable);
        txtProdName.XDataBind = txtProdName.GetBPMBindingString(masterTable);
        txtProductSpec.XDataBind = txtProductSpec.GetBPMBindingString(masterTable);

        txtReqQty.XDataBind = txtReqQty.GetBPMBindingString(masterTable);
        chkPrepOEMProdBased.XDataBind = chkPrepOEMProdBased.GetBPMBindingString(masterTable);
        chkPrepOEMProdClickDesc.XDataBind = chkPrepOEMProdClickDesc.GetBPMBindingString(masterTable);
        txtPrepOEMProdDesc.XDataBind = txtPrepOEMProdDesc.GetBPMBindingString(masterTable);
        txtOthProcConds.XDataBind = txtOthProcConds.GetBPMBindingString(masterTable);

        txtInnerBagSize.XDataBind = txtInnerBagSize.GetBPMBindingString(masterTable);//內袋大小
        txtInnerBagColor.XDataBind = txtInnerBagColor.GetBPMBindingString(masterTable);//內袋顏色
        txtLabelPos.XDataBind = txtLabelPos.GetBPMBindingString(masterTable);
        txtInnerPackRemark.XDataBind = txtInnerPackRemark.GetBPMBindingString(masterTable);
        txtForeignPackSize.XDataBind = txtForeignPackSize.GetBPMBindingString(masterTable);
        txtPackingMethod.XDataBind = txtPackingMethod.GetBPMBindingString(masterTable);
        txtRegNumber.XDataBind = txtRegNumber.GetBPMBindingString(masterTable);
        txtForeignLabelPos.XDataBind = txtForeignLabelPos.GetBPMBindingString(masterTable);
        txtForeignPackRemark.XDataBind = txtForeignPackRemark.GetBPMBindingString(masterTable);

        txtPaymentTerms.XDataBind = txtPaymentTerms.GetBPMBindingString(masterTable);
        txtDownPayment.XDataBind = txtDownPayment.GetBPMBindingString(masterTable);
        txtFinalPayTerms.XDataBind = txtFinalPayTerms.GetBPMBindingString(masterTable);
        txtProdStartDate.XDataBind = txtProdStartDate.GetBPMBindingString(masterTable);
        //txtShippingCost.XDataBind = txtShippingCost.GetBPMBindingString(masterTable);
        txtDefAgreement.XDataBind = txtDefAgreement.GetBPMBindingString(masterTable);
        //txtShipAddress.XDataBind = txtShipAddress.GetBPMBindingString(masterTable);//D6收貨地址
        txtLogisticsCo.XDataBind = txtLogisticsCo.GetBPMBindingString(masterTable);
        txtReceiverName.XDataBind = txtReceiverName.GetBPMBindingString(masterTable);
        //txtReceiverPhone.XDataBind = txtReceiverPhone.GetBPMBindingString(masterTable);


        hidAquaProd.HiddenExpress = string.Format("javascript('AquaProdValueChange',{0})", chkAquaProd.XDataBind);//水產品
        hidPrepFood.HiddenExpress = string.Format("javascript('PrepFoodValueChange',{0})", chkPrepFood.XDataBind);//調理品

        hidOEM.HiddenExpress = string.Format("javascript('OEMValueChange',{0})", chkOEM.XDataBind);//代工
        hidprocessing.HiddenExpress = string.Format("javascript('processingValueChange',{0})", chkprocessing.XDataBind);//加工


        #endregion

        #region BPM綁定明細表資料欄位
        tableD5.SetGridAttr(d5Table);
        txtCLabel.XDataBind = txtCLabel.GetBPMBindingString(d5Table);
        txtCLabelName.XDataBind = txtCLabelName.GetBPMBindingString(d5Table);
        txtCLabelSize.XDataBind = txtCLabelSize.GetBPMBindingString(d5Table);
        txtCLabelMaterial.XDataBind = txtCLabelMaterial.GetBPMBindingString(d5Table);
        txtCustPackQty.XDataBind = txtCustPackQty.GetBPMBindingString(d5Table);
        txtCLabelQty.XDataBind = txtCLabelQty.GetBPMBindingString(d5Table);
        txtCuLabelArrivalDate.XDataBind = txtCuLabelArrivalDate.GetBPMBindingString(d5Table);
        txtCLabelRemark.XDataBind = txtCLabelRemark.GetBPMBindingString(d5Table);

        tableD1.SetGridAttr(d1Table);
        txtReqPartNum.XDataBind = txtReqPartNum.GetBPMBindingString(d1Table);
        txtReqFinProdName.XDataBind = txtReqFinProdName.GetBPMBindingString(d1Table);
        txtReqSpec.XDataBind = txtReqSpec.GetBPMBindingString(d1Table);
        txtRegWeightRange.XDataBind = txtRegWeightRange.GetBPMBindingString(d1Table);
        txtReqFinQty.XDataBind = txtReqFinQty.GetBPMBindingString(d1Table);
        txtReqAccRange.XDataBind = txtReqAccRange.GetBPMBindingString(d1Table);
        txtReqSalesTarget.XDataBind = txtReqSalesTarget.GetBPMBindingString(d1Table);
        txtReqSalesSchedule.XDataBind = txtReqSalesSchedule.GetBPMBindingString(d1Table);
        txtRemark.XDataBind = txtRemark.GetBPMBindingString(d1Table);

        tableD2.SetGridAttr(d2Table);
        txtRawMat.XDataBind = txtRawMat.GetBPMBindingString(d2Table);
        txtRawMatName.XDataBind = txtRawMatName.GetBPMBindingString(d2Table);
        txtRawspec.XDataBind = txtRawspec.GetBPMBindingString(d2Table);
        //ddlRawTempZoneID.XDataBind = ddlRawTempZoneID.GetBPMBindingString(d2Table);
        //hidRawTempZone.XDataBind = hidRawTempZone.GetBPMBindingString(d2Table);
        //ddlRawTempZoneID.DataSource = srv.GetProdTempZone();
        //ddlRawTempZoneID.DataBind();
        txtRawQty.XDataBind = txtRawQty.GetBPMBindingString(d2Table);
        txtRawResQty.XDataBind = txtRawResQty.GetBPMBindingString(d2Table);
        txtRawArrivalDate.XDataBind = txtRawArrivalDate.GetBPMBindingString(d2Table);
        txtRawRemark.XDataBind = txtRawRemark.GetBPMBindingString(d2Table);

        tableD3.SetGridAttr(d3Table);
        txtCustRawMat.XDataBind = txtCustRawMat.GetBPMBindingString(d3Table);
        txtCustMatName.XDataBind = txtCustMatName.GetBPMBindingString(d3Table);
        txtCustspec.XDataBind = txtCustspec.GetBPMBindingString(d3Table);
        txtCustQty.XDataBind = txtCustQty.GetBPMBindingString(d3Table);
        txtCustResQty.XDataBind = txtCustResQty.GetBPMBindingString(d3Table);
        txtCustArrivalDate.XDataBind = txtCustArrivalDate.GetBPMBindingString(d3Table);
        txtCustRemark.XDataBind = txtCustRemark.GetBPMBindingString(d3Table);

        tableD4.SetGridAttr(d4Table);
        txtCustPackD4.XDataBind = txtCustPackD4.GetBPMBindingString(d4Table);
        txtCustPackD4Name.XDataBind = txtCustPackD4Name.GetBPMBindingString(d4Table);
        txtCustPackSize.XDataBind = txtCustPackSize.GetBPMBindingString(d4Table);
        txtCustPackMaterial.XDataBind = txtCustPackMaterial.GetBPMBindingString(d4Table);
        txtCustQtyD4.XDataBind = txtCustQtyD4.GetBPMBindingString(d4Table);
        txtCustPackQtyD4.XDataBind = txtCustPackQtyD4.GetBPMBindingString(d4Table);
        txtCustPackArrivalDate.XDataBind = txtCustPackArrivalDate.GetBPMBindingString(d4Table);
        txtCustPackRemark.XDataBind = txtCustPackRemark.GetBPMBindingString(d4Table);

        tableD6.SetGridAttr(d6Table);
        txtShipAddress.XDataBind = txtShipAddress.GetBPMBindingString(d6Table);
        txtDeliveryQty.XDataBind = txtDeliveryQty.GetBPMBindingString(d6Table);
        txtDeliveryDate.XDataBind = txtDeliveryDate.GetBPMBindingString(d6Table);
        txtReceiverName.XDataBind = txtReceiverName.GetBPMBindingString(d6Table);
        txtReceiverPhone.XDataBind = txtReceiverPhone.GetBPMBindingString(d6Table);
        txtLogisticsCo.XDataBind = txtLogisticsCo.GetBPMBindingString(d6Table);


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
    <title><%=PageLangs.Get("EFormName_216", "業務加工需求申請單")%></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css?20220713001">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js?20220624001"></script>
     <script src="../../scripts/eForm/eform216.js?20231226001"></script>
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
            <header class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR1" runat="server" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    <br />

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_ReqDept", "需求單位")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                       <aspxform:XLabel ID="lblReqDept" runat=server text=""></aspxform:XLabel>
                            <aspxform:XTextBox ID="hidReqDeptID" runat="server" HiddenInput="true" style="text-align:Left;display: none;"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_ExpCompleteDate", "期望完成日")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XDateTimePicker ID="dtpExpCompleteDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_ReqCompany", "需求公司別")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblReqCompany" runat=server text=""></aspxform:XLabel>  
                            <aspxform:XTextBox ID="hidReqCompanyID" runat="server" HiddenInput="true" style="text-align:Left;display: none;"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_LastDelivDate", "最晚交期日")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XDateTimePicker ID="dtpLastDelivDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_ProdCompany", "生產公司別")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XDropDownList ID="ddlProdCompanyID" runat="server" DataTextField="DisplayValue" DataValueField="StoredValue"></aspxform:XDropDownList> 
                            <aspxform:XTextBox ID="hidProdCompany" runat="server" HiddenInput="true" style="text-align:Left;display: none;"></aspxform:XTextBox>   
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_ProdDept", "生產單位")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XDropDownList ID="ddlProdDeptID" runat="server" DataTextField="DisplayValue" DataValueField="StoredValue"></aspxform:XDropDownList>
                             <aspxform:XTextBox ID="hidProdDept" runat="server" HiddenInput="true"></aspxform:XTextBox>  
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_category", "需求類別")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XCheckBox ID="chkAquaProd" runat="server" checkedValue="1" class="form-check-input" />
                             <aspxform:XCheckBox ID="chkPrepFood" runat="server" checkedValue="1" class="form-check-input" />
                           <aspxform:XTextBox ID="hidAquaProd" runat="server" HiddenInput="true" style="text-align:Left;display: none;"></aspxform:XTextBox>   
                           <aspxform:XTextBox ID="hidPrepFood" runat="server" HiddenInput="true" style="text-align:Left;display: none;"></aspxform:XTextBox>   

                        </div>
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_type", "需求類型")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XCheckBox ID="chkprocessing" runat="server" checkedValue="1" class="form-check-input" />
                            <aspxform:XCheckBox ID="chkOEM" runat="server" checkedValue="1" class="form-check-input" />
                            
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
                            <aspxform:XDropDownList ID="ddlMatSourceID" runat="server" DataTextField="DisplayValue" DataValueField="StoredValue"></aspxform:XDropDownList>
                         <aspxform:XTextBox ID="hidMatSource" runat="server" HiddenInput="true"></aspxform:XTextBox>  
                        </div>
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_ArrivalDate", "原料到貨日")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XDateTimePicker ID="dtpArrivalDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_CASneed", "CAS需求")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                                <aspxform:XDropDownList ID="ddlAquaProdCASReqID" runat="server" DataTextField="DisplayValue" DataValueField="StoredValue"></aspxform:XDropDownList>
                             <aspxform:XTextBox ID="hidAquaProdCASReq" runat="server" HiddenInput="true"></aspxform:XTextBox>                          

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
                            <aspxform:XCheckBox ID="chkAquaProdBased" runat="server" checkedValue="1" class="form-check-input" />
                             <aspxform:XCheckBox ID="chkAquaProdClickDesc" runat="server" checkedValue="1" class="form-check-input" />
                        <div class="w200-btn">
                               <aspxform:XTextBox ID="txtAquaProdDesc" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_Remark", "備註")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtAquaProdRemark" runat="server" Rows="3" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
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
                            <aspxform:XTextBox ID="txtFinProdName" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_FinProdSpec", "成品規格")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtFinProdSpec" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>                         
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_PriceUnit", "計價單位")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XDropDownList ID="ddlPriceUnitID" runat="server" DataTextField="DisplayValue" DataValueField="StoredValue"></aspxform:XDropDownList>
                             <aspxform:XTextBox ID="hidPriceUnit" runat="server" HiddenInput="true"></aspxform:XTextBox>  
                        </div>
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_CASneed", "CAS需求")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XDropDownList ID="ddlPrepFoodCASReqID" runat="server" DataTextField="DisplayValue" DataValueField="StoredValue"></aspxform:XDropDownList>
                             <aspxform:XTextBox ID="hidPrepFoodCASReq" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_Remark1", "期望加工與生產方式(含主產出與副產品)")%>
                        </div>
                        <div class="col-10 ContentA AlignL">
                            <aspxform:XCheckBox ID="chkPrepProdBased" runat="server" checkedValue="1" class="form-check-input" />
                             <aspxform:XCheckBox ID="chkPrepProdClickDesc" runat="server" checkedValue="1" class="form-check-input" />
                        <div class="w200-btn">
                               <aspxform:XTextBox ID="txtPrepProdDesc" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>
                    </div>
                        <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_Remark", "備註")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtPrepProdRemark" runat="server" Rows="3" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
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
                            <aspxform:XTextBox ID="txtProdName" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_ProductSpec", "產品規格")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtProductSpec" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div> 
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_CustMatID", "客供原料")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XDropDownList ID="ddlCustMatID" runat="server" DataTextField="DisplayValue" DataValueField="StoredValue"></aspxform:XDropDownList>
                             <aspxform:XTextBox ID="hidCustMat" runat="server" HiddenInput="true"></aspxform:XTextBox>   
                        </div>
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_CustPack", "客供包材")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XDropDownList ID="ddlCustPackID" runat="server" DataTextField="DisplayValue" DataValueField="StoredValue"></aspxform:XDropDownList>
                             <aspxform:XTextBox ID="hidCustPack" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>  
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_ReqQty", "需求數量")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtReqQty" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_ProdTempZone", "產品溫層")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XDropDownList ID="ddlProdTempZoneID" runat="server" DataTextField="DisplayValue" DataValueField="StoredValue"></aspxform:XDropDownList>
                             <aspxform:XTextBox ID="hidProdTempZone" runat="server" HiddenInput="true"></aspxform:XTextBox>   
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_CustLabel", "客供標籤")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XDropDownList ID="ddlCustLabelID" runat="server" DataTextField="DisplayValue" DataValueField="StoredValue"></aspxform:XDropDownList>
                             <aspxform:XTextBox ID="hidCustLabel" runat="server" HiddenInput="true"></aspxform:XTextBox> 
                        </div>
                        <div class="col-6 ContentA AlignL">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_Details1", "詳如下方【客供原物料】說明")%>                    
                        </div>
                        
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm216_EightNutri", "八大營養標示代送檢驗")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XDropDownList ID="ddlEightNutriID" runat="server" DataTextField="DisplayValue" DataValueField="StoredValue"></aspxform:XDropDownList>
                             <aspxform:XTextBox ID="hidEightNutri" runat="server" HiddenInput="true"></aspxform:XTextBox> 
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
                            <aspxform:XCheckBox ID="chkPrepOEMProdBased" runat="server" checkedValue="1" class="form-check-input" />
                             <aspxform:XCheckBox ID="chkPrepOEMProdClickDesc" runat="server" checkedValue="1" class="form-check-input" />
                        <div class="w200-btn">
                               <aspxform:XTextBox ID="txtPrepOEMProdDesc" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_TripPurpose", "其他加工條件")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtOthProcConds" runat="server" Rows="3" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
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
                                <th class="tg-0pky table-warning"><span class="font-red">*</span> <%= PageLangs.Get("eform216_ReqSalesSchedule1","預計銷售日程(填寫預計銷售完畢時間)") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("EForm216_Remark","備註") %></th>
                            </tr>

                        </thead>
                        <tbody>
                            <tr>
                                <td >
                                    <aspxform:XGridLineNo ID="xgdDocSeq" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo></td>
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
                                    <aspxform:XTextBox ID="txtRemark" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="text-start" style="background-color:white">
                                    <button class="btn btn-secondary" type="button" onclick="delD1Row(this);" ><%=PageLangs.Get("Delete", "刪除") %></button>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                        <div class="col-2 tr-box" id ="divAddedRevisions" >
                                <button class="btn btn-secondary text-start" runat="server" id="btnAdd" type="button" onclick="addD1Row();"><%= PageLangs.Get("eform216_AddedRevisions","新增") %></button>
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
                                <th class="tg-0pky table-warning"> <%= PageLangs.Get("eform216_RawMatName","原料名稱") %></th>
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
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtRawMat" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                 <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtRawMatName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                 <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtRawspec" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="tg-0pky table-light" style="background-color:white; width:10%;">
                                    <aspxform:XDropDownList ID="ddlRawTempZoneID" runat="server" DataTextField="DisplayValue" DataValueField="StoredValue"></aspxform:XDropDownList>
                                 <aspxform:XTextBox ID="hidRawTempZone" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                </td>

                                 <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtRawQty" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                 <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtRawResQty" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtRawArrivalDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtRawRemark" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="text-start" style="background-color:white">
                                    <button class="btn btn-secondary" type="button" onclick="delD2Row(this);" ><%=PageLangs.Get("Delete", "刪除") %></button>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                        <div class="col-2 tr-box" id ="divAdd_change21" >
                                <button class="btn btn-secondary text-start" runat="server" id="btnAddD2" type="button" onclick="addD2Row();"><%= PageLangs.Get("Add","新增") %></button>
                            </div>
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
                                <th class="tg-0pky table-warning" style="color: red;"><span class="font-red">*</span><%= PageLangs.Get("eform216_CustRawMat","客供原料") %></th>
                                <th class="tg-0pky table-warning"><span class="font-red">*</span><%= PageLangs.Get("eform216_CustMatName","原料名稱") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_Remark","規格") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_CustTempZone","溫層") %></th>
                                <th class="tg-0pky table-warning"><span class="font-red">*</span><%= PageLangs.Get("eform216_CustQty","數量") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform216_CustResQty","預備量(≧5%)") %></th>
                                <th class="tg-0pky table-warning"><span class="font-red">*</span><%= PageLangs.Get("eform216_CustArrivalDate","到貨日") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("EForm216_Remark","備註") %></th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td >
                                    <aspxform:XGridLineNo ID="XGridLineNoD3" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo></td>
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtCustRawMat" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                 <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtCustMatName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                 <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtCustspec" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="tg-0pky table-light" style="background-color: white; width: 10%;">
                                    <aspxform:XDropDownList ID="ddlCustTempZoneID" runat="server" DataTextField="DisplayValue" DataValueField="StoredValue"></aspxform:XDropDownList>
                                 <aspxform:XTextBox ID="hidCustTempZone" runat="server" HiddenInput="true"></aspxform:XTextBox>                                </td>

                                 <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtCustQty" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                 <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtCustResQty" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtCustArrivalDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtCustRemark" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="text-start" style="background-color:white">
                                    <button class="btn btn-secondary" type="button" onclick="delD3Row(this);" ><%=PageLangs.Get("Delete", "刪除") %></button>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                        <div class="col-2 tr-box" id ="divAdd_change31">
                                <button class="btn btn-secondary text-start" runat="server" id="btnAddD3" type="button" onclick="addD3Row();"><%= PageLangs.Get("Add","新增") %></button>
                            </div>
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
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtCustPackD4" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                 <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtCustPackD4Name" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                 <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtCustPackSize" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtCustPackMaterial" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>

                                 <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtCustQtyD4" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                 <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtCustPackQtyD4" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtCustPackArrivalDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtCustPackRemark" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="text-start" style="background-color:white">
                                    <button class="btn btn-secondary" type="button" onclick="delD4Row(this);" ><%=PageLangs.Get("Delete", "刪除") %></button>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                        <div class="col-2 tr-box" id ="divAdd_change32">
                                <button class="btn btn-secondary text-start" runat="server" id="btnAddD4" type="button" onclick="addD4Row();"><%= PageLangs.Get("Add","新增") %></button>
                            </div>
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
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtCLabel" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtCLabelName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                 <td class="tg-0pky table-light" style="background-color:white">
                                     <aspxform:XTextBox ID="txtCLabelSize" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                 <td class="tg-0pky table-light" style="background-color:white">
                                     <aspxform:XTextBox ID="txtCLabelMaterial" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                 
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtCustPackQty" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                 <td class="tg-0pky table-light" style="background-color:white">
                                     <aspxform:XTextBox ID="txtCLabelQty" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtCuLabelArrivalDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtCLabelRemark" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="text-start" style="background-color:white">
                                    <button class="btn btn-secondary" type="button" onclick="delD5Row(this);" ><%=PageLangs.Get("Delete", "刪除") %></button>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                        <div class="col-2 tr-box" id ="divAdd_change33">
                                <button class="btn btn-secondary text-start" runat="server" id="btnAddD5" type="button" onclick="addD5Row();"><%= PageLangs.Get("Add","新增") %></button>
                            </div>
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
                    <div class="row TBborder">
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


                        <%--一行兩格格式--%>
                    <%--<div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_VisitCompany", "定量/定包")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="XTextBox17" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "外箱包材")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="XTextBox18" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_VisitCompany", "外箱大小")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="XTextBox70" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "裝箱方式")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="XTextBox71" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_VisitCompany", "箱入數")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="XTextBox72" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "外箱標籤")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="XTextBox73" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_VisitCompany", "標籤位置")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="XTextBox74" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_VisitCustomer", "內袋包裝備註")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="XTextBox75" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>  --%>               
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
                            <aspxform:XTextBox ID="txtPaymentTerms" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_DownPayment", "訂金")%>
                        </div>
                        <div class="col-2 ContentA AlignL">
                            <aspxform:XTextBox ID="txtDownPayment" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_FinalPayTerms", "尾款條件")%>
                        </div>
                        <div class="col-2 ContentA AlignL">
                            <aspxform:XTextBox ID="txtFinalPayTerms" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_ProdStartDate", "生產起算日")%>
                        </div>
                        <div class="col-2 ContentA AlignL">
                            <aspxform:XTextBox ID="txtProdStartDate" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_ShippingCost", "運費")%>
                        </div>
                        <div class="col-2 ContentA AlignL">
                            <aspxform:XTextBox ID="txtShippingCost" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm216_DefAgreement", "瑕疵品協議")%>
                        </div>
                        <div class="col-2 ContentA AlignL">
                            <aspxform:XTextBox ID="txtDefAgreement" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                </div>

                    <div class="table-responsive-sm" id="div_change33" style="display:block;">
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


                    <div class="mt-4">
                        <!-- 各表單內容 -->
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" HasOption="true"></uc3:ucSelectCoSign>
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="false" />
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server" />
                        <uc3:uceFormComment ID="uceFormComment" runat="server" />
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                        <uc3:uceFormApply ID="uceFormApply" runat="server" />
                    </div>
                </div>
            </section>
            <footer>
            </footer>
            <div>
                <input type="hidden" id="hidBpStation" runat="server">
            </div>

            <div>
                <input type="hidden" id="Hidden5" runat="server">
                <input type="hidden" id="Hidden6" runat="server">
                <input type="hidden" id="Hidden7" runat="server">
                <input type="hidden" id="Hidden8" runat="server">
                <input type="hidden" id="Hidden9" runat="server">
            </div>
            <div>
            </div>
        </div>
        <uc3:loading ID="Loading" runat="server"></uc3:loading>

    </form>
    <script type="text/javascript">
        debugger;
        TOPCO.FnBeforeDraft = function (data) {
        //暫存前事件
        return DoTransaction(data);
        }
    
        TOPCO.FnBeforeSubmit = function (data) {
            //送件前事件
            return DoTransaction(data);
        }
        TOPCO.FnsReady.push(function () {
            TOPCO.lockRejectForm(); //退件後會將所有欄位(BPM控件)設定為唯讀
        });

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
</body>
</html>
