<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UcAtcCostCentre.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_eform036_UcAtcCostCentre" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>

<cc1:AutoComplete ID="atcCostCentre" runat="server" ValueField="DEPTNO" TextField="DEPTNO_DEPTABBV" SearchField="DEPTNO,DEPTABBV,DEPTNO_DEPTABBV" OnClientSelectedValueChanged="atcCostCentreOnChange">
    <Columns>
        <cc1:AutoCompleteColumn BaseFieldName="DEPTNO" Title="部門代碼" Width="150px" />
        <cc1:AutoCompleteColumn BaseFieldName="DEPTABBV" Title="部門簡稱" Width="250px" />
    </Columns>
</cc1:AutoComplete>
