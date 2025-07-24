<%@ Control Language="C#" AutoEventWireup="true" CodeFile="MasterView.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_sapPOG_MasterView" %>

<div class="row TBborder">
    <div class="col-12 Title bg-gray LineR"><%= PageLangs.Get("PurchaseOrderInfo", "\u63a1\u8cfc\u55ae\u8cc7\u8a0a") %></div> <!-- 採購單資訊 -->
</div>
<div class="row TBborder" style="display:none;">
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("Company", "\u516c\u53f8\u5225") %></div> <!-- 公司別 -->
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblBUKRS" runat="server"></asp:Label>
    </div>
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("SAPPurchaseOrderNo", "\u0053\u0041\u0050\u63a1\u8cfc\u55ae\u865f\u78bc") %></div> <!-- SAP採購單號碼 -->
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblEBELN" runat="server"></asp:Label>
    </div>
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("Version", "\u7248\u6b21") %></div> <!-- 版次 -->
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblZVERSION" runat="server"></asp:Label>
    </div>
</div>
<div class="row TBborder">
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("PurchaseDocType", "\u63a1\u8cfc\u6587\u4ef6\u985e\u578b") %></div> <!-- 採購文件類型 -->
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblBSART" runat="server"></asp:Label>
    </div>
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("DocumentDate", "\u6587\u4ef6\u65e5\u671f") %></div> <!-- 文件日期 -->
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblBEDAT" runat="server"></asp:Label>
    </div>
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("Supplier", "\u4f9b\u61c9\u5546") %></div> <!-- 供應商 -->
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblLIFNR" runat="server"></asp:Label>
    </div>
</div>
<div class="row TBborder">
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("PurchaseOrg", "\u63a1\u8cfc\u7d44\u7e54") %></div> <!-- 採購組織 -->
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblEKORG" runat="server"></asp:Label>
    </div>
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("PurchaseGroup", "\u63a1\u8cfc\u7fa4\u7d44") %></div> <!-- 採購群組 -->
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblEKGRP" runat="server"></asp:Label>
    </div>
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("Currency", "\u5e63\u5225") %></div> <!-- 幣別 -->
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblWAERS" runat="server"></asp:Label>
    </div>
</div>
<br />

<div class="row TBborder">
    <div class="col-12 Title bg-gray LineR"><%= PageLangs.Get("AmountInfo", "\u91d1\u984d\u8cc7\u8a0a") %></div> <!-- 金額資訊 -->
</div>
<div class="row TBborder">
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("PaymentTerms", "\u4ed8\u6b3e\u689d\u4ef6") %></div> <!-- 付款條件 -->
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblZTERM" runat="server"></asp:Label>
    </div>
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("ExchangeRate", "\u4ea4\u6362\u7387") %></div> <!-- 匣率 -->
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblWKURS" runat="server"></asp:Label>
    </div>
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("OriginalCurrencyAmountExclTax", "\u539f\u5e63\u672a\u7a05\u91d1\u984d") %></div> <!-- 原幣未稅金額 -->
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblNETWR" runat="server"></asp:Label>
    </div>
</div>
<div class="row TBborder">
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("TaxAmount", "\u7a05\u984d") %></div> <!-- 稅額 -->
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblZ_TAX" runat="server"></asp:Label>
    </div>
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("OriginalCurrencyAmountInclTax", "\u539f\u5e63\u542b\u7a05\u91d1\u984d") %></div> <!-- 原幣含稅金額 -->
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblZ_NETWR" runat="server"></asp:Label>
    </div>
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("InternationalTradeTerms", "\u570b\u8cbf\u689d\u4ef6") %></div> <!-- 國貿條件 -->
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblINCO1" runat="server"></asp:Label>
    </div>
</div>
<div class="row TBborder">
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("InternationalTradeLocation", "\u570b\u8cbf\u689d\u4ef6\u5730\u9ede") %></div> <!-- 國貿條件地點 -->
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblINCO2_L" runat="server"></asp:Label>
    </div>
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("PaymentMethod", "\u4ed8\u6b3e\u65b9\u5f0f") %></div> <!-- 付款方式 -->
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblZWELS" runat="server"></asp:Label>
    </div>
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("PaymentDate", "\u4ed8\u6b3e\u65e5") %></div> <!-- 付款日 -->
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
            <th class="align-middle" rowspan="2"><%= PageLangs.Get("SAPPurchaseOrderNo", "\u0053\u0041\u0050\u63a1\u8cfc\u55ae\u865f\u78bc") %></th> <!-- SAP採購單號碼 -->
            <th class="align-middle" rowspan="2"><%= PageLangs.Get("SAPPurchaseOrderItem", "\u0053\u0041\u0050\u63a1\u8cfc\u55ae\u9805\u76ee") %></th> <!-- SAP採購單項目 -->
            <th class="align-middle" rowspan="2"><%= PageLangs.Get("MaterialDescription", "\u6599\u865f\u8aaa\u660e") %></th> <!-- 料號說明 -->
            <th class="align-middle" rowspan="2"><%= PageLangs.Get("Specification", "\u898f\u683c") %></th> <!-- 規格 -->
            <th class=""><%= PageLangs.Get("PurchaseOrderQty", "\u63a1\u8cfc\u55ae\u6578\u91cf") %></th> <!-- 採購單數量 -->
            <th class=""><%= PageLangs.Get("OrderUnit", "\u8a02\u8cfc\u55ae\u4f4d") %></th> <!-- 訂購單位 -->
            <th class=""><%= PageLangs.Get("DeliveryDate", "\u4ea4\u8ca8\u65e5\u671f") %></th> <!-- 交貨日期 -->
            <th class=""><%= PageLangs.Get("PurchaseUnitPrice", "\u63a1\u8cfc\u55ae\u50f9") %></th> <!-- 採購單價 -->
        </tr>
        <tr>
            <th class=""><%= PageLangs.Get("MaterialGroup", "\u7269\u6599\u7fa4\u7d44") %></th> <!-- 物料群組 -->
            <th class=""><%= PageLangs.Get("CostCenter", "\u6210\u672c\u4e2d\u5fc3") %></th> <!-- 成本中心 -->
            <th class=""><%= PageLangs.Get("GeneralLedgerAccount", "\u7e3d\u5e33\u79d1\u76ee") %></th> <!-- 總帳科目 -->
            <th class=""><%= PageLangs.Get("TaxCode", "\u7a05\u78bc") %></th> <!-- 稅碼 -->
        </tr>
    </thead>
    <tbody>
        <asp:Repeater ID="rptDetail" runat="server" OnItemDataBound="rptDetail_ItemDataBound">
            <ItemTemplate>
                <tr class="<%# DataBinder.Eval(Container.DataItem, "TrClass") %>">
                    <td class="align-middle" rowspan="2">
                        <asp:Label ID="lblEBELN" runat="server"></asp:Label>
                    </td>
                    <td class="align-middle" rowspan="2">
                        <asp:Label ID="lblEBELP" runat="server"></asp:Label>
                    </td>
                    <td class="align-middle" rowspan="2">
                        <asp:Label ID="lblTXZ01" runat="server"></asp:Label>
                    </td>
                    <td class="align-middle" rowspan="2">
                        <asp:Label ID="lblTEXT03" runat="server"></asp:Label>
                    </td>
                    <td class="">
                        <asp:Label ID="lblMENGE" runat="server"></asp:Label>
                    </td>
                    <td class="">
                        <asp:Label ID="lblMEINS" runat="server"></asp:Label>
                    </td>
                    <td class="">
                        <asp:Label ID="lblEEIND" runat="server"></asp:Label>
                    </td>
                    <td class="">
                        <asp:Label ID="lblNETPR" runat="server"></asp:Label>
                    </td>
                </tr>
                <tr class="<%# DataBinder.Eval(Container.DataItem, "TrClass") %>">
                    <td class="">
                        <asp:Label ID="lblMATKL" runat="server"></asp:Label>
                    </td>
                    <td class="">
                        <asp:Label ID="lblKOSTL" runat="server"></asp:Label>
                    </td>
                    <td class="">
                        <asp:Label ID="lblSAKTO" runat="server"></asp:Label>
                    </td>
                    <td class="">
                        <asp:Label ID="lblMWSKZ" runat="server"></asp:Label>
                    </td>
                </tr>
            </ItemTemplate>
        </asp:Repeater>
    </tbody>
</table>
<br />

<div class="row TBborder">
    <div class="col-12 Title bg-gray LineR"><%= PageLangs.Get("PurchasingPersonnelAssignment", "\u6307\u6d3e\u63a1\u8cfc\u4eba\u54e1") %></div> <!-- 指派採購人員 -->
</div>
<table class="table table-bordered">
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
