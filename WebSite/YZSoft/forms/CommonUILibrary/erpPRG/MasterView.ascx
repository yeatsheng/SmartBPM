<%@ Control Language="C#" AutoEventWireup="true" CodeFile="MasterView.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_erpPRG_MasterView" %>

<div class="row TBborder">
    <div class="col-12 Title bg-gray LineR"><%= PageLangs.Get("PurchasingReason", "請購事由") %></div>
</div>
<div class="row TBborder">
    <div class="col-12 ContentB BrText LineR">
        <asp:Label ID="lblPAYMT3" runat="server"></asp:Label>
    </div>
</div>
<br />

<div class="row TBborder">
    <div class="col-12 Title bg-gray LineR"><%= PageLangs.Get("RequisitionInfo", "請購單資訊") %></div>
</div>
<div class="row TBborder">
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("RequisitionNo", "請購單號") %></div>
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblDOC_NO" runat="server"></asp:Label>
    </div>
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("CostCenter", "成本中心") %></div>
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblDoc_DeptName" runat="server"></asp:Label>
    </div>
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("PurposeofPurchase", "請購目的") %></div>
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblADD_CAUSE" runat="server"></asp:Label>
        <asp:Label ID="lblADD_CAUSE_Value" runat="server" Visible="false"></asp:Label>
    </div>
</div>
<div class="row TBborder">
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("DomesticForeignRequisition", "國內/外請購") %></div>
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblPU_TYPE" runat="server"></asp:Label>
        <asp:Label ID="lblPU_TYPE_Value" runat="server" Visible="false"></asp:Label>
    </div>
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("EnterIntoContract", "合約已訂立") %></div>
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblCONT_YN" runat="server"></asp:Label>
    </div>
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("ContractNo", "合約號碼") %></div>
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblCONT_NO" runat="server"></asp:Label>
    </div>
</div>
<div class="row TBborder">
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("Currency", "幣別") %></div>
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblCURR" runat="server"></asp:Label>
    </div>
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("ExchangeRate", "匯率") %></div>
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblEXRATE" runat="server"></asp:Label>
    </div>
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("DeliveryMethod", "交貨方式") %></div>
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblDELIVERY_TYPE" runat="server"></asp:Label>
    </div>
</div>
<div class="row TBborder">
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("PurchaseAmtOfOriCurr", "請購原幣金額 (未稅)") %></div>
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblCURRAMT1" runat="server"></asp:Label>
    </div>
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("PurchaseAmtInLocalCurr", "請購本幣金額 (未稅)") %></div>
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblAmt1" runat="server"></asp:Label>
        <asp:Label ID="lblAmt1_Value" runat="server" Visible="false"></asp:Label>
    </div>
    <div class="col-4 ContentA AlignL"></div>
</div>
<div class="row TBborder">
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("InvoiceDeliveryAddress", "發票寄送地址") %></div>
    <div class="col-10 ContentA AlignL">
        <asp:Label ID="lblINV_ADDR" runat="server"></asp:Label>
    </div>
</div>
<div class="row TBborder">
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("ReceivingStaff", "執收人") %></div>
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblINV_EMPNO" runat="server"></asp:Label>
    </div>
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("Receiving", "執收") %></div>
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblINV_TEL" runat="server"></asp:Label>
    </div>
    <div class="col-4 ContentA AlignL"></div>
</div>
<div class="row TBborder">
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("DeliveryAddress", "送貨地址") %></div>
    <div class="col-10 ContentA AlignL">
        <asp:Label ID="lblCHECK_ADDR" runat="server"></asp:Label>
    </div>
</div>
<div class="row TBborder">
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("SupervisingAndAcceptingPerson", "監造驗收人") %></div>
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblCHECK_EMPNO" runat="server"></asp:Label>
    </div>
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("SupervisionAndAcceptance", "監造驗收") %></div>
    <div class="col-2 ContentA AlignL">
        <asp:Label ID="lblCHECK_TEL" runat="server"></asp:Label>
    </div>
    <div class="col-4 ContentA AlignL"></div>
</div>
<div class="row TBborder">
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("ProjNo", "專案編號") %></div>
    <div class="col-10 ContentA AlignL">
        <asp:Label ID="lblPROJ_NAME" runat="server"></asp:Label>
    </div>
</div>
<br />
<div class="row TBborder">
    <div class="col-12 Title bg-gray LineR"><%= PageLangs.Get("MaterialInfo", "料件資訊") %></div>
</div>
<table class="table table-bordered">
    <thead class="table-warning">
        <tr>
            <th class="align-middle" rowspan="2"><%= PageLangs.Get("DocSeq", "項次") %></th>
            <th class=""><%= PageLangs.Get("ReferenceManufacturer", "參考廠商") %></th>
            <th class="" colspan="2"><%= PageLangs.Get("MaterialNo", "料件編號") %></th>
            <th class="" colspan="2"><%= PageLangs.Get("ProductName", "品名") %></th>
            <th class="align-middle" rowspan="2"><%= PageLangs.Get("Spec", "規格") %></th>
            <th class="align-middle" rowspan="2"><%= PageLangs.Get("Unit", "單位") %></th>
        </tr>
        <tr>
            <th class=""><%= PageLangs.Get("RequisitionQty", "請購數量") %></th>
            <th class=""><%= PageLangs.Get("BudgetUnitPrice", "預算單價") %>(<%= lblCURR.Text %>)</th>
            <th class=""><%= PageLangs.Get("TotalBudget", "預算總價") %>(<%= lblCURR.Text %>)</th>
            <th class=""><%= PageLangs.Get("RequiredDate", "需求日期") %></th>
            <th class=""><%= PageLangs.Get("PurchasedAMT", "已採購量") %></th>
        </tr>
    </thead>
    <tbody>
        <asp:Repeater ID="rptDetail" runat="server" OnItemDataBound="rptDetail_ItemDataBound">
            <ItemTemplate>
                <tr class="<%# DataBinder.Eval(Container.DataItem, "TrClass") %>">
                    <td class="align-middle" rowspan="2">
                        <asp:Label ID="lblDOC_SEQ" runat="server"></asp:Label>
                    </td>
                    <td class="">
                        <asp:Label ID="lblABBV" runat="server"></asp:Label>
                    </td>
                    <td class="" colspan="2">
                        <asp:Label ID="lblITEMNO" runat="server"></asp:Label>
                    </td>
                    <td class="" colspan="2">
                        <asp:Label ID="lblMEMO1" runat="server"></asp:Label>
                    </td>
                    <td class="align-middle" rowspan="2">
                        <asp:Label ID="lblMEMO2" runat="server"></asp:Label>
                    </td>
                    <td class="align-middle" rowspan="2">
                        <asp:Label ID="lblEXUNIT" runat="server"></asp:Label>
                    </td>
                </tr>
                <tr class="<%# DataBinder.Eval(Container.DataItem, "TrClass") %>">
                    <td class="">
                        <asp:Label ID="lblQTY" runat="server"></asp:Label>
                    </td>
                    <td class="">
                        <asp:Label ID="lblCURRPRICE1" runat="server"></asp:Label>
                    </td>
                    <td class="">
                        <asp:Label ID="lblCURRAMT1" runat="server"></asp:Label>
                    </td>
                    <td class="">
                        <asp:Label ID="lblPD_DATE" runat="server"></asp:Label>
                    </td>
                    <td class="">
                        <asp:Label ID="lblQTY1" runat="server"></asp:Label>
                    </td>
                </tr>
            </ItemTemplate>
        </asp:Repeater>
    </tbody>
</table>
<br />
<div class="row TBborder" id="divRequisitionerDetails">
    <div class="col-12 Title bg-gray LineR"><%= PageLangs.Get("RequisitionerDetails", "請購人詳細資訊") %></div>
</div>
<table class="table table-bordered">
    <tr>
        <td class="table-light"><%= PageLangs.Get("Filler", "填單人員") %></td>
        <td class="">
            <asp:Label ID="lblADD_EMPNO" runat="server"></asp:Label>
        </td>
        <td class="table-light"><%= PageLangs.Get("Telephone", "電話") %></td>
        <td class="">
            <asp:Label ID="lblADD_TEL" runat="server"></asp:Label>
        </td>
        <td class="table-light"><%= PageLangs.Get("Extension", "分機") %></td>
        <td class="">
            <asp:Label ID="lblADD_EXT_NO" runat="server"></asp:Label>
        </td>
        <td class="table-light"><%= PageLangs.Get("Dept", "部門") %></td>
        <td class="">
            <asp:Label ID="lblADD_DEPTNO" runat="server"></asp:Label>
        </td>
    </tr>
    <tr>
        <td class="table-light"><%= PageLangs.Get("Requisitioner", "請購人員") %></td>
        <td class="">
            <asp:Label ID="lblREQ_EMPNO" runat="server"></asp:Label>
        </td>
        <td class="table-light"><%= PageLangs.Get("Telephone", "電話") %></td>
        <td class="">
            <asp:Label ID="lblREQ_TEL" runat="server"></asp:Label>
        </td>
        <td class="table-light"><%= PageLangs.Get("Extension", "分機") %></td>
        <td class="">
            <asp:Label ID="lblREQ_EXT_NO" runat="server"></asp:Label>
        </td>
        <td class="table-light"><%= PageLangs.Get("Dept", "部門") %></td>
        <td class="">
            <asp:Label ID="lblREQ_DEPTNO" runat="server"></asp:Label>
        </td>
    </tr>
    <tr>
        <td class="table-light"><%= PageLangs.Get("ProcurementStaff", "採購人員") %></td>
        <td class="">
            <asp:Label ID="lblSIGN_EMPNO" runat="server"></asp:Label>
        </td>
        <td class="table-light"><%= PageLangs.Get("Telephone", "電話") %></td>
        <td class="">
            <asp:Label ID="lblSIGN_TEL" runat="server"></asp:Label>
        </td>
        <td class="table-light"><%= PageLangs.Get("Extension", "分機") %></td>
        <td class="">
            <asp:Label ID="lblSIGN_EXT_NO" runat="server"></asp:Label>
        </td>
        <td class="table-light"><%= PageLangs.Get("Dept", "部門") %></td>
        <td class="">
            <asp:Label ID="lblSIGN_DEPTNO" runat="server"></asp:Label>
        </td>
    </tr>
</table>
<br />
<div class="row TBborder">
    <div class="col-12 Title bg-gray LineR"><%= PageLangs.Get("Memo", "備註") %></div>
</div>
<div class="row TBborder">
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("Memo", "備註") %></div>
    <div class="col-10 ContentA AlignL">
        <asp:Label ID="lblMEMO" runat="server"></asp:Label>
    </div>
</div>
<div class="row TBborder">
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("Memo1", "備註1") %></div>
    <div class="col-10 ContentA AlignL">
        <asp:Label ID="lblPAYMT1" runat="server"></asp:Label>
    </div>
</div>
<div class="row TBborder">
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("Memo2", "備註2") %></div>
    <div class="col-10 ContentA AlignL">
        <asp:Label ID="lblPAYMT2" runat="server"></asp:Label>
    </div>
</div>
