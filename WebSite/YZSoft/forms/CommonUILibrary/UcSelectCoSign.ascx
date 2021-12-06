<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UcSelectCoSign.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_UcSelectCoSign" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.MultiAutoComplete" TagPrefix="cc1" %>
<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>
<table class="s9lh14ls1" cellspacing="0" cellpadding="5" style="width:100%;">
    <tbody>
        <tr>
            <td style="width:80px;">■ <%= PageLangs.Get("EForm_CoSign","會簽人員") %></td>
            <td>
                <table cellspacing="0" cellpadding="0" border="0" id="tbCoSign">
                    <tbody>
                        <tr>
                            <td>
                                <cc1:MultiAutoComplete ID="macCoSign" ValueField="empno" TextField="empnamec" SearchField="empno,empnamec,empnamee"
                                    runat="server" Width="410px" Height="56px" TextMode="MultiLine" Style="word-break: break-all"
                                    Separator=";">
                                    <Columns>
                                        <cc1:MultiAutoCompleteColumn BaseFieldName="empno" Title="編號" Width="70px" />
                                        <cc1:MultiAutoCompleteColumn BaseFieldName="empnamec" Title="中文姓名" Width="150px" />
                                        <cc1:MultiAutoCompleteColumn BaseFieldName="empnamee" Title="英文姓名" Width="150px" />
                                    </Columns>
                                </cc1:MultiAutoComplete>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <span class="s9lh14ls1" style="color: maroon"><%=PageLangs.Get("EForm_CoSign_Remark_2","可直接輸入員工編號或中英文姓名，並於視窗中選擇您欲會簽人員。") %></span>
                            </td>
                        </tr>
                    </tbody>
                </table>
            </td>
        </tr>
    </tbody>
</table>
<table xdatasource="DataSource:TOPCO_BPM;TableName:APP_EFORM_COSIGN" dynamicarea="0,1" style="display:none;">
    <tbody>
        <tr>
            <td>
                <aspxform:XGridLineNo ID="XGridLineNo1" BorderWidth="1" runat="server" Width="100%" TextAlign="Center" BorderStyle="None"></aspxform:XGridLineNo>
            </td>
            <td>
                <aspxform:XLabel ID="XLabel1" XDataBind="TOPCO_BPM:APP_EFORM_COSIGN.CosignUser" runat="server" Text=""></aspxform:XLabel>
            </td>
            <td>
                <aspxform:XLabel ID="XLabel2" XDataBind="TOPCO_BPM:APP_EFORM_COSIGN.CosignUserName" runat="server" Text=""></aspxform:XLabel>
            </td>
        </tr>
    </tbody>
</table>


