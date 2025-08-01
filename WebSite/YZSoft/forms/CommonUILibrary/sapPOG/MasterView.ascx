<%@ Control Language="C#" AutoEventWireup="true" CodeFile="MasterView.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_sapPOG_MasterView" %>

<div class="row TBborder">
    <div class="col-12 Title bg-gray LineR"><%= PageLangs.Get("PurchaseOrderInfo", "\u63a1\u8cfc\u55ae\u8cc7\u8a0a") %></div> <!-- 採購單資訊 -->
</div>
<div class="row TBborder" style="display:none;">
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("Company", "\u516c\u53f8\u5225") %></div> <!-- 公司別 -->
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblBUKRS" runat="server"></asp:Label>
    </div>
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("SAPPurchaseOrderNo", "\u63a1\u8cfc\u55ae\u865f") %></div> <!-- 採購單號 -->
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblEBELN" runat="server"></asp:Label>
    </div>
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("Version", "\u7248\u6b21") %></div> <!-- 版次 -->
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblZVERSION" runat="server"></asp:Label>
    </div>
</div>
<div class="row TBborder">
    <%--<div class="col-2 Title bg-gray"><%= PageLangs.Get("PurchaseOrderNo", "\u63a1\u8cfc\u55ae\u865f") %></div> <!-- 採購單號 -->
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblBSART" runat="server"></asp:Label>
    </div>--%>
      <div class="col-2 Title bg-gray"><%= PageLangs.Get("SAPPurchaseOrderNo", "\u63a1\u8cfc\u55ae\u865f") %></div> <!-- 採購單號 -->
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="Label1" runat="server"></asp:Label>
    </div>
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("DocumentDate", "\u63a1\u8cfc\u65e5\u671f") %></div> <!-- 採購日期 -->
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblBEDAT" runat="server"></asp:Label>
    </div>
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("ProjectCode", "\u5c08\u6848\u4ee3\u78bc") %></div> <!-- 專案代碼 -->
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblPROJECT_CODE" runat="server"></asp:Label>
    </div>
</div>
<div class="row TBborder">
<div class="col-2 Title bg-gray"><%= PageLangs.Get("Supplier", "\u4f9b\u61c9\u5546") %></div> <!-- 供應商 -->
    <div class="col-10 ContentA AlignL">
        <asp:Label ID="lblLIFNR" runat="server"></asp:Label>
    </div>
</div>
<div class="row TBborder">
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("PurchaseOrg", "\u63a1\u8cfc\u7d93\u8fa6") %></div> <!-- 採購經辦 -->
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblEKORG" runat="server"></asp:Label>
    </div>
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("PurchaseGroup", "\u63a1\u8cfc\u7fa4\u7d44") %></div> <!-- 採購群組 -->
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblEKGRP" runat="server"></asp:Label>
    </div>
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("ReceiptNumber", "\u9a57\u6536\u55ae\u865f") %></div> <!-- 驗收單號 -->
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblWAERS" runat="server"></asp:Label>
    </div>
</div>
<br />

<div class="row TBborder">
    <div class="col-12 Title bg-gray LineR"><%= PageLangs.Get("AmountInfo", "\u91d1\u984d\u8cc7\u8a0a") %></div> <!-- 金額資訊 -->
</div>
<div class="row TBborder">
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("Currency", "\u4ea4\u6613\u5e63\u5225") %></div> <!-- 交易幣別 -->
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblWAERS_AMOUNT" runat="server"></asp:Label>
    </div>
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("ExchangeRate", "\u532f\u7387") %></div> <!-- 匯率 -->
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblWKURS" runat="server"></asp:Label>
    </div>
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("TaxType", "\u7a05\u5225") %></div> <!-- 稅別 -->
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblTAX_TYPE" runat="server"></asp:Label>
    </div>
</div>
<div class="row TBborder">
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("OriginalCurrencyAmountExclTax", "\u539f\u5e63\u672a\u7a05\u91d1\u984d") %></div> <!-- 原幣未稅金額 -->
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblNETWR" runat="server"></asp:Label>
    </div>
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("TaxAmountOriginal", "\u7a05\u984d\u0028\u539f\u0029") %></div> <!-- 稅額(原) -->
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblZ_TAX" runat="server"></asp:Label>
    </div>
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("OriginalCurrencyAmountInclTax", "\u539f\u5e63\u542b\u7a05\u91d1\u984d") %></div> <!-- 原幣含稅金額 -->
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblZ_NETWR" runat="server"></asp:Label>
    </div>
</div>
<div class="row TBborder">
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("OtherAmountExclTax", "\u5176\u4ed6\u672a\u7a05\u0028\u539f\u0029") %></div> <!-- 其他未稅(原) -->
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblOTHER_EXCL_TAX" runat="server"></asp:Label>
    </div>
    <%--<div class="col-2 Title bg-gray"><%= PageLangs.Get("OtherTaxAmount", "\u7a05\u984d\u0028\u539f\u0029") %></div> <!-- 稅額(原) -->
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblOTHER_TAX" runat="server"></asp:Label>
    </div>--%>
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("TotalAmountInclTax", "\u539f\u5e63\u542b\u7a05\u7e3d\u91d1\u984d") %></div> <!-- 原幣含稅總金額 -->
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblTOTAL_INCL_TAX" runat="server"></asp:Label>
    </div>
</div>
<div class="row TBborder">
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("InternationalTradeTerms", "\u8cbf\u6613\u689d\u4ef6") %></div> <!-- 貿易條件 -->
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblINCO1" runat="server"></asp:Label>
    </div>
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("InternationalTradeLocation", "\u8cbf\u6613\u689d\u4ef6\u5730\u9ede") %></div> <!-- 貿易條件地點 -->
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblINCO2_L" runat="server"></asp:Label>
    </div>
    <div class="col-2 Title bg-gray"></div>
    <div class="col-2 ContentA AlignL"></div>
</div>
<div class="row TBborder">
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("CollectionMethod", "\u7d66\u6536\u65b9\u5f0f") %></div> <!-- 給收方式 -->
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblCOLLECTION_METHOD" runat="server"></asp:Label>
    </div>
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("PaymentTerms", "\u4ed8\u6b3e\u689d\u4ef6") %></div> <!-- 付款條件 -->
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblZTERM" runat="server"></asp:Label>
    </div>
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("PaymentTermsNote", "\u4ed8\u6b3e\u689d\u4ef6\u5099\u8a3b") %></div> <!-- 付款條件備註 -->
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblPAYMENT_TERMS_NOTE" runat="server"></asp:Label>
    </div>
</div>
<div class="row TBborder">
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("PaymentNote", "\u4ed8\u6b3e\u5099\u8a3b") %></div> <!-- 付款備註 -->
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblPAYMENT_NOTE" runat="server"></asp:Label>
    </div>
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("PaymentMethod", "\u4ed8\u6b3e\u65b9\u5f0f") %></div> <!-- 付款方式 -->
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblZWELS" runat="server"></asp:Label>
    </div>
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("PaymentDate", "\u4ed8\u6b3e\u65e5\u671f") %></div> <!-- 付款日期 -->
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblZ_DATE" runat="server"></asp:Label>
    </div>
</div>
<br />

<div class="row TBborder">
    <div class="col-12 Title bg-gray LineR"><%= PageLangs.Get("ApprovalComments", "\u5be9\u6838\u610f\u898b") %></div> <!-- 審核意見 -->
</div>
<div class="row TBborder">
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("ChangeDescription", "\u8b8a\u66f4\u8aaa\u660e") %></div> <!-- 變更說明 -->
    <div class="col-10 ContentA AlignL">
        <asp:Label ID="lblCHANGDSC" runat="server"></asp:Label>
    </div>
</div>
<div class="row TBborder">
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("SubmissionComments", "\u5448\u6838\u610f\u898b") %></div> <!-- 呈核意見 -->
    <div class="col-10 ContentA AlignL">
        <asp:Label ID="lblTEXT02" runat="server"></asp:Label>
    </div>
</div>
<br />

<div class="row TBborder">
    <div class="col-12 Title bg-gray LineR"><%= PageLangs.Get("MaterialInfo", "\u6599\u4ef6\u8cc7\u8a0a") %></div> <!-- 料件資訊 -->
</div>
<table class="table table-bordered">
    <thead class="table-active">
        <tr>
            <th class="align-middle" rowspan="2"><%= PageLangs.Get("ItemNo", "\u9805\u6b21") %></th> <!-- 項次 -->
            <th class="" colspan="6"><%= PageLangs.Get("MaterialDescSpec", "\u54c1\u540d\u898f\u683c") %></th> <!-- 品名規格 -->
            <th class=""><%= PageLangs.Get("Unit4", "\u55ae\u4f4d") %></th> <!-- 單位 -->
        </tr>
        <tr>
            <th class=""><%= PageLangs.Get("ReqQty", "\u8acb\u8cfc\u6578\u91cf") %></th> <!-- 請購數量 -->
            <th class=""><%= PageLangs.Get("RefSupplier", "\u53c3\u8003\u4f9b\u61c9\u5546") %></th> <!-- 參考供應商 -->
            <th class=""><%= PageLangs.Get("ReqUnitPriceNTD", "\u8acb\u8cfc\u55ae\u50f9\u0028\u004e\u0054\u0044\u0029") %></th> <!-- 請購單價(NTD) -->
            <th class=""><%= PageLangs.Get("ReqTotalPriceNTD", "\u8acb\u8cfc\u7e3d\u50f9\u0028\u004e\u0054\u0044\u0029") %></th> <!-- 請購總價(NTD) -->
            <th class=""><%= PageLangs.Get("ReqDate", "\u9700\u6c42\u65e5\u671f") %></th> <!-- 需求日期 -->
            <th class=""><%= PageLangs.Get("PurchasedQty", "\u5df2\u63a1\u6578\u91cf") %></th> <!-- 已採數量 -->
            <th class=""><%= PageLangs.Get("PurchaseOrderNo", "\u8acb\u8cfc\u55ae\u865f") %></th> <!-- 請購單號 -->
        </tr>
    </thead>
    <tbody>
        <asp:Repeater ID="rptDetail" runat="server" OnItemDataBound="rptDetail_ItemDataBound">
            <ItemTemplate>
                <tr class="">
                    <td class="align-middle" rowspan="2">
                        <asp:Label ID="lblEBELP" runat="server"></asp:Label>
                    </td>
                    <td class="" colspan="6">
                        <asp:Label ID="lblMATNR" runat="server"></asp:Label> - 
                        <asp:Label ID="lblTXZ01" runat="server"></asp:Label> - 
                        <asp:Label ID="lblTEXT03" runat="server"></asp:Label>
                    </td>
                    <td class="">
                        <asp:Label ID="lblMEINS4" runat="server"></asp:Label>
                    </td>
                </tr>
                <tr class="">
                    <td class="">
                        <asp:Label ID="lblMENGE" runat="server"></asp:Label>
                    </td>
                    <td class="">
                        <asp:Label ID="lblREF_PRICE" runat="server"></asp:Label>
                    </td>
                    <td class="">
                        <asp:Label ID="lblNETPR" runat="server"></asp:Label>
                    </td>
                    <td class="">
                        <asp:Label ID="lblTOTAL_PRICE" runat="server"></asp:Label>
                    </td>
                    <td class="">
                        <asp:Label ID="lblEEIND" runat="server"></asp:Label>
                    </td>
                    <td class="">
                        <asp:Label ID="lblMENGE_GR" runat="server"></asp:Label>
                    </td>
                    <td class="">
                        <asp:Label ID="lblEBELN" runat="server"></asp:Label>
                    </td>
                </tr>
            </ItemTemplate>
        </asp:Repeater>
    </tbody>
</table>
<br />

<div class="row TBborder" style="display:none;">
    <div class="col-12 Title bg-gray LineR"><%= PageLangs.Get("PurchasingPersonnelAssignment", "\u6307\u6d3e\u63a1\u8cfc\u4eba\u54e1") %></div> <!-- 指派採購人員 -->
</div>
<table class="table table-bordered" style="display:none;">
    <tr>
        <td class="table-light"><%= PageLangs.Get("Requester", "\u8acb\u8cfc\u4eba") %></td> <!-- 請購人 -->
        <td class="">
            <asp:Label ID="lblAFNAM" runat="server"></asp:Label>
        </td>
        <td class="table-light"><%= PageLangs.Get("PurchasedQuantity", "\u5df2\u63a1\u6578\u91cf") %></td> <!-- 已採數量 -->
        <td class="">
            <asp:Label ID="lblMENGE_GR" runat="server"></asp:Label>
        </td>
    </tr>
</table>
