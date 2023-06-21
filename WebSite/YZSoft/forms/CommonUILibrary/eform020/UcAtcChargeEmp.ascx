<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UcAtcChargeEmp.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_eform020_UcAtcChargeEmp" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>

<cc1:AutoComplete ID="atcChargeEmp" TextField="newFiled" ValueField="empno"
    runat="server" SearchField="deptabbv,empno,empnamec" Width="20%" OnClientSelectedValueChanged="atcChargeEmpValueChange">
    <Columns>
        <cc1:AutoCompleteColumn BaseFieldName="deptabbv" HorizontalAlign="Center" Width="100px" Title="部門名稱" />
        <cc1:AutoCompleteColumn BaseFieldName="empno" HorizontalAlign="Center" Width="120px" Title="員工編號" />
        <cc1:AutoCompleteColumn BaseFieldName="empnamec" HorizontalAlign="Center" Width="120px" Title="員工姓名" />
    </Columns>
</cc1:AutoComplete>
