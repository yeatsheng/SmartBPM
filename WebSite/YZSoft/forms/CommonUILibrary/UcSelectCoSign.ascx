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
            <%--<div class="col-2 ContentB">
                <!-- Button trigger modal -->
                <button class="btn btn-secondary" id="btnShowModal" runat="server" type="button" data-bs-toggle="modal" data-bs-target="#coSignModal" onclick="chooseCosign();">
                    <%=PageLangs.Get("EForm_CoSign_Select","選擇") %>
                </button>
            </div>--%>
            <div class="col-12">
                <p id="pHint" runat="server" class="TableText font-red"><%=PageLangs.Get("EForm_CoSign_Remark_2","可直接輸入員工編號或中英文姓名，並於視窗中選擇您欲會簽人員。") %></p>
            </div>            
        </div>
        <!-- Modal -->
        <div tabindex="-1" class="modal fade" id="coSignModal" aria-hidden="true" aria-labelledby="coSignModalLabel">
            <div class="modal-dialog modal-dialog-centered" style="min-width: 670px;">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="coSignModalLabel">
                            <%=PageLangs.Get("EForm_CoSignList_StaffSelection","員工選擇") %> 
                        </h5>
                    </div>
                    <div class="modal-body">
                        <table style="width: 300px; height: 385px;">
                            <tr>
                                <td style="height: 28px; vertical-align: middle; width: 100%; text-align: center; background-color: buttonface;"
                                    class="tdBorder">
                                    <%=PageLangs.Get("EForm_CosignList_Staff", "員工")%>
                                </td>
                                <td style="vertical-align: middle; width: 100%; text-align: center; height: 28px;"></td>
                                <td style="vertical-align: middle; width: 100%; text-align: center; height: 28px; background-color: buttonface;"
                                    class="tdBorder">
                                    <%=PageLangs.Get("EForm_CoSignList_SelectStaff", "選擇人員")%> 
                                </td>
                            </tr>
                            <tr>
                                <td rowspan="2" style="vertical-align: middle; width: 100%; text-align: center" align="center"
                                    valign="middle" class="tdBorder">
                                    <input type="text" id="txtFilter" runat="server" onkeyup="filter(this);" style="width: 250px" />
                                    <asp:ListBox ID="lbSource" runat="server" Height="285px" Width="250px" DataTextField="empdata"
                                        DataValueField="empno" SelectionMode="Multiple" ondblclick="addCoSign(this)"></asp:ListBox>
                                </td>
                                <td style="vertical-align: middle; width: 100%; height: 130px; text-align: center">
                                    <button type="button" class="btn btn-primary" onclick="addCoSign();"><%=PageLangs.Get("EForm_CoSignList_Add", "加入->")%></button>
                                </td>
                                <td style="vertical-align: middle; width: 100%; text-align: center" rowspan="2" align="center"
                                    valign="middle" class="tdBorder">
                                    <asp:ListBox ID="lbSelected" runat="server" Height="307px" Width="250px" DataTextField="empdata"
                                        DataValueField="empno" SelectionMode="Multiple" ondblclick="removeCoSign(this)"></asp:ListBox>
                                </td>
                            </tr>
                            <tr>
                                <td style="height: 127px; vertical-align: middle; width: 100%; text-align: center;">
                                    <button type="button" class="btn btn-danger" onclick="removeCoSign();"><%=PageLangs.Get("EForm_CoSignList_Del", "<-刪除")%></button>
                            </tr>
                        </table>
                    </div>
                    <div class="modal-footer">
                        <button class="btn btn-secondary" type="button" data-bs-dismiss="modal"><%=PageLangs.Get("Close","關閉") %></button>
                        <button class="btn btn-primary" type="button" onclick="chkSelect();"><%=PageLangs.Get("EForm_CoSignList_Confirm","確定") %></button>
                    </div>
                </div>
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
                <aspxform:XLabel ID="XLabel1" XDataBind="BPMFORMDBConnString:APP_EFORM_COSIGN.CosignUser" runat="server" Text=""></aspxform:XLabel>
            </td>
            <td>
                <aspxform:XLabel ID="XLabel2" XDataBind="BPMFORMDBConnString:APP_EFORM_COSIGN.CosignUserName" runat="server" Text=""></aspxform:XLabel>
            </td>
        </tr>
    </tbody>
</table>
