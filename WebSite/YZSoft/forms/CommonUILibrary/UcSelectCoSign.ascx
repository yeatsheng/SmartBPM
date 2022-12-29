<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UcSelectCoSign.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_UcSelectCoSign" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.MultiAutoComplete" TagPrefix="cc1" %>
<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>

<div class="row TBborder" id="divSelectCoSign">
    <div class="col-2 Title bg-gray">
        <%= TitleName %>
    </div>
    <div class="col-10 ContentB BrText">
        <div class="row w-100" id="divCoSign">
            <div class="col-12">
                <!--控件對應-->
                <cc1:MultiAutoComplete ID="macCoSign" ValueField="empno" TextField="empnamec" SearchField="empno,empnamec,empnamee"
                    runat="server" Height="60px" TextMode="MultiLine" Style="word-break: break-all"
                    Separator=";">
                    <Columns>
                        <cc1:MultiAutoCompleteColumn BaseFieldName="empno" Title="編號" Width="70px" />
                        <cc1:MultiAutoCompleteColumn BaseFieldName="empnamec" Title="中文姓名" Width="150px" />
                        <cc1:MultiAutoCompleteColumn BaseFieldName="empnamee" Title="英文姓名" Width="150px" />
                    </Columns>
                </cc1:MultiAutoComplete>
            </div>
            <div class="col-12" id="divChooseOption" runat="server" visible="false">
                <aspxform:XCheckBox ID="chkIsCosignByAdd" runat="server" />
            </div>
            <div class="col-12">
                <p id="pHint" runat="server" class="TableText font-red"><%=PageLangs.Get("EForm_CoSign_Remark_2","可直接輸入員工編號或中英文姓名，並於視窗中選擇您欲會簽人員。") %></p>
            </div>            
        </div>
    </div>
</div>
<table xdatasource="DataSource:BPMFORMDBConnString;TableName:APP_EFORM_COSIGN" dynamicarea="0,1" class="d-none">
    <tbody>
        <tr>
            <td>
                <aspxform:XGridLineNo ID="XGridLineNo1" BorderWidth="1" runat="server" Width="100%" TextAlign="Center" BorderStyle="None"></aspxform:XGridLineNo>
            </td>
            <td>
                <aspxform:XLabel ID="lblCosignUser" XDataBind="BPMFORMDBConnString:APP_EFORM_COSIGN.CosignUser" runat="server" Text=""></aspxform:XLabel>
            </td>
            <td>
                <aspxform:XLabel ID="lblCosignUserName" XDataBind="BPMFORMDBConnString:APP_EFORM_COSIGN.CosignUserName" runat="server" Text=""></aspxform:XLabel>
            </td>
        </tr>
    </tbody>
</table>
