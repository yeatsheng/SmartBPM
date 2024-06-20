<%@ Control Language="C#" AutoEventWireup="true" CodeFile="MasterView.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_erpPJPSC_MasterView" %>


<div class="row TBborder">
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("PROJ_DSC", "工程案名") %></div>
    <div class="col-4 ContentA AlignL">
        <asp:Label ID="lblPROJ_DSC" runat="server"></asp:Label>
    </div>
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("DOC_DEPT", "部門簡稱") %></div>
    <div class="col-4 ContentA AlignL">
        <asp:Label ID="lblDOC_DEPT" runat="server"></asp:Label>
    </div>
</div>
<div class="row TBborder">
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("SU_ABBV_C", "供應商") %></div>
    <div class="col-4 ContentA AlignL">
        <asp:Label ID="lblSU_ABBV_C" runat="server"></asp:Label>
    </div>
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("CUST_PONO", "下包合約編號") %></div>
    <div class="col-4 ContentA AlignL">
        <asp:Label ID="lblCUST_PONO" runat="server"></asp:Label>
    </div>
</div>
<div class="row TBborder">
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("SDOC_TYPE_NO", "採購單號") %></div>
    <div class="col-4 ContentA AlignL">
        <asp:Label ID="lblSDOC_TYPE_NO" runat="server"></asp:Label>
    </div>
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("PD_DATE", "預定交貨日") %></div>
    <div class="col-4 ContentA AlignL">
        <asp:Label ID="lblPD_DATE" runat="server"></asp:Label>
    </div>
</div>
<div class="row TBborder">
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("CHECK_DATE", "實際交貨日") %></div>
    <div class="col-4 ContentA AlignL">
        <asp:Label ID="lblCHECK_DATE" runat="server"></asp:Label>
    </div>
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("CHECK_DATE1", "驗貨日期") %></div>
    <div class="col-4 ContentA AlignL">
        <asp:Label ID="lblCHECK_DATE1" runat="server"></asp:Label>
    </div>
</div>
<div class="row TBborder">
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("DEST", "驗貨地點") %></div>
    <div class="col-10 ContentA AlignL">
        <asp:Label ID="lblDEST" runat="server"></asp:Label>
    </div>
</div>
<table class="table table-bordered">
    <thead class="table-warning">
        <tr>
            <th rowspan="2" class="align-middle"><%= PageLangs.Get("DOC_SEQ.", "項次") %></th>
            <th rowspan="2" class="align-middle"><%= PageLangs.Get("ITEM_DESC_MEMO", "採購品名及規格") %></th>
            <th rowspan="2" class="align-middle"><%= PageLangs.Get("QTY", "採購數量") %></th>
            <th rowspan="2" class="align-middle"><%= PageLangs.Get("BATCH_NO", "批號") %></th>
            <th colspan="4" class="align-middle"><%= PageLangs.Get("REAL_QTY", "實交數量") %></th>
            <th rowspan="2" class="align-middle">
                <p><%= PageLangs.Get("CHECK_QTY", "數量檢查") %></p>
                <p><%= PageLangs.Get("erpPJPSC_HINT_1", "(短溢收數)") %></p>
            </th>
            <th rowspan="2" class="align-middle">
                <p><%= PageLangs.Get("CHECK_SPEC", "規格檢查") %></p>
                <p>(OK/NG)</p>
            </th>
            <th rowspan="2" class="align-middle">
                <p><%= PageLangs.Get("CHECK_FLAW", "瑕疵檢查") %></p>
                <p>(OK/NG)</p>
            </th>
        </tr>
        <tr>
            <th class="" class="align-middle"><%= PageLangs.Get("BATCH_QTY1", "第一批") %></th>
            <th class="" class="align-middle"><%= PageLangs.Get("BATCH_QTY2", "第二批") %></th>
            <th class="" class="align-middle"><%= PageLangs.Get("BATCH_QTY3", "第三批") %></th>
            <th class="" class="align-middle"><%= PageLangs.Get("BATCH_QTY_COUNT", "合計") %></th>
        </tr>
    </thead>
    <tbody>
        <asp:Repeater ID="rptDetail" runat="server">
            <ItemTemplate>
                <tr>
                    <td class="align-middle" rowspan="2"><%# DataBinder.Eval(Container.DataItem, "DOC_SEQ") %></td>
                    <td class="align-middle text-start"><%# DataBinder.Eval(Container.DataItem, "ITEM_DESC") %></td>
                    <td class="align-middle text-end"><%# DataBinder.Eval(Container.DataItem, "QTY") %></td>
                    <td class="align-middle"><%# DataBinder.Eval(Container.DataItem, "BATCH_NO") %></td>
                    <td class="align-middle text-end"><%# DataBinder.Eval(Container.DataItem, "BATCH_QTY1") %></td>
                    <td class="align-middle text-end"><%# DataBinder.Eval(Container.DataItem, "BATCH_QTY2") %></td>
                    <td class="align-middle text-end"><%# DataBinder.Eval(Container.DataItem, "BATCH_QTY3") %></td>
                    <td class="align-middle text-end"><%# DataBinder.Eval(Container.DataItem, "BATCH_QTY_COUNT") %></td>
                    <td class="align-middle text-end"><%# DataBinder.Eval(Container.DataItem, "CHECK_QTY") %></td>
                    <td class="align-middle"><%# DataBinder.Eval(Container.DataItem, "CHECK_SPEC_DESC") %></td>
                    <td class="align-middle"><%# DataBinder.Eval(Container.DataItem, "CHECK_FLAW_DESC") %></td>
                </tr>
                <tr>
                    <td colspan="10" class="text-start"><%# DataBinder.Eval(Container.DataItem, "HTML_ITEM_MEMO") %></td>
                </tr>
            </ItemTemplate>
        </asp:Repeater>
    </tbody>
</table>
<div class="row TBborder">
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("CHECK_RESULT", "判定") %></div>
    <div class="col-10 ContentA AlignL">
        <asp:Label ID="lblCHECK_RESULT" runat="server"></asp:Label>
    </div>
</div>
<div class="row TBborder">
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("COMMENTS", "意見") %></div>
    <div class="col-10 ContentA AlignL">
        <asp:Label ID="lblCOMMENTS" runat="server"></asp:Label>
    </div>
</div>
<div class="row TBborder">
    <div class="col-2 Title bg-gray"><%= PageLangs.Get("MEMO", "備註") %></div>
    <div class="col-10 ContentA AlignL text-start">
        <%= HtmlMemo %>
    </div>
</div>
