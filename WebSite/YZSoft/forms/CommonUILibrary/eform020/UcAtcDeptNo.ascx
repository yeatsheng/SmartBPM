<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UcAtcDeptNo.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_eform020_UcAtcDeptNo" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>

<cc1:AutoComplete ID="atcDept" TextField="newFiled" ValueField="deptno"
    runat="server" SearchField="deptno,deptabbv,leader,leadername" Width="20%" OnClientSelectedValueChanged="atcDempNoValueChange">
    <Columns>
        <cc1:AutoCompleteColumn BaseFieldName="cocode" HorizontalAlign="Center" Width="100px" Title="公司別" />
        <cc1:AutoCompleteColumn BaseFieldName="deptno" HorizontalAlign="Center" Width="120px" Title="部門編號" />
        <cc1:AutoCompleteColumn BaseFieldName="deptabbv" HorizontalAlign="Center" Width="120px" Title="部門名稱" />
        <cc1:AutoCompleteColumn BaseFieldName="leader" HorizontalAlign="Center" Width="120px" Title="主管工號" />
        <cc1:AutoCompleteColumn BaseFieldName="leadername" HorizontalAlign="Center" Width="120px" Title="主管名稱" />
    </Columns>
</cc1:AutoComplete>
