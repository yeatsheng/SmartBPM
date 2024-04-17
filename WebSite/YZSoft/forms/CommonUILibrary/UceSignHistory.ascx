<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UceSignHistory.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_UceSignHistory" %>
<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>

<script type="text/javascript">
    TOPCO.RecedeStep = '<%= RecedeStep %>';
</script>
<div class="row TBborder" id="divSignHistory" runat="server">
    <div class="col-2 Title bg-gray">
        <%= PageLangs.Get("EForm_SignHistory","簽核歷程") %>
    </div>
    <div class="col-10 ContentB BrText TBContent">
        <table class="SignTraceDefault" style="display: table;">
            <thead>
                <tr class="HeaderRow">
                    <td class="NoColumn" style="display: none;"></td>
                    <td class="StepNameColumn" style="display: none;"></td>
                    <td class="SignColumn">
                        <div><%= PageLangs.Get("sign","簽名") %></div>
                    </td>
                    <td class="ActionColumn">
                        <div><%= PageLangs.Get("action","動作") %></div>
                    </td>
                    <td class="DateColumn">
                        <div><%= PageLangs.Get("historydate","日期") %></div>
                    </td>
                    <td class="CommentsColumn">
                        <div><%= PageLangs.Get("Memo","備註") %></div>
                    </td>
                </tr>
            </thead>
            <tbody>
                <asp:Repeater ID="rpSigns" runat="server">
                    <ItemTemplate>
                        <tr class="DataRow<%# string.IsNullOrEmpty(Convert.ToString(DataBinder.Eval(Container.DataItem, "FinishAt"))) ? " Running table-warning" : "" %>">
                            <td class="NoCell" style="display: none;"><%# DataBinder.Eval(Container.DataItem, "rid") %></td>
                            <td class="StepNameCell" style="display: none;"><%# DataBinder.Eval(Container.DataItem, "NodeName") %></td>
                            <td class="SignCell">
                                <%# DataBinder.Eval(Container.DataItem, "SignName") %>
                                <%# ((bool)DataBinder.Eval(Container.DataItem, "IsShowAgentExtraSignName")) ? string.Format("<span class=\"Owner\">{0}</span>",DataBinder.Eval(Container.DataItem, "ExtraSignName")) : "" %>
                                <%# ((bool)DataBinder.Eval(Container.DataItem, "IsShowCoSignExtraSignName")) ? string.Format("<div>{0}</div>",DataBinder.Eval(Container.DataItem, "ExtraSignName")) :"" %>                                                               
                            </td>
                            <td class="ActionCell <%# Convert.ToString(DataBinder.Eval(Container.DataItem, "IsReject")) == "Y" ? "reject" : "" %>">
                                <%# DataBinder.Eval(Container.DataItem, "SelAction") %>
                                <div><%# DataBinder.Eval(Container.DataItem, "ExtraSelAction") %></div>
                            </td>
                            <td class="DateCell"><%# DataBinder.Eval(Container.DataItem, "FormatFinishAt") %></td>
                            <td class="CommentsCell"><%# Convert.ToString(DataBinder.Eval(Container.DataItem, "Comments")).Replace("\n", "<br>") %></td>
                        </tr>
                    </ItemTemplate>
                </asp:Repeater>
            </tbody>
        </table>
    </div>
</div>