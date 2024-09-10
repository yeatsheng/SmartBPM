<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UcAtcSelectEmp.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_eform014_UcAtcSelectEmp" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>

<cc1:AutoComplete ID="atcChangeEmpno" runat="server" ValueField="dutyno" TextField="dutyname" SearchField="dutyno,rank,dutyname" OnClientSelectedValueChanged="atcSelectEmpOnChange">
    <Columns>
        <cc1:AutoCompleteColumn BaseFieldName="rank" Title="職等" Width="80px" />
        <cc1:AutoCompleteColumn BaseFieldName="dutyname" Title="職稱" Width="150px" />
    </Columns>
</cc1:AutoComplete>

