<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UcSelectCoSign.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_UcSelectCoSign" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.MultiAutoComplete" TagPrefix="cc1" %>
<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>

<script type="text/javascript">

    this['<%= this.ClientID %>_onChange'] = function (target, row, text) { UcSelectCoSignOnChange(target, row, text); }
    this['<%= this.ClientID%>_addCoSign'] = function (obj) { UcSelectCoSignAddCoSign(obj); };
    this['<%= this.ClientID%>_removeCoSign'] = function (obj) { UcSelectCoSignRemoveCoSign(obj); };
    this['<%= this.ClientID%>_chkSelect'] = function (obj) { UcSelectCoSignChkSelect(obj); };
    this['<%= this.ClientID%>_onCoSignTextSelect'] = function (obj) { UcSelectCoSignOnCoSignTextSelect(); };
    this['<%= this.ClientID %>_clearCosignUsers'] = function (obj) { UcSelectCoSignClearCosignUsers(obj); };

    TOPCO.FnsReady.push(function () {

        if (agent.FormTablesByName['<%= XDataBindTable %>'] === undefined) return;

        var rows = agent.FormTablesByName['<%= XDataBindTable %>'].Rows;
        var grid = agent.findGridFromTableName('', '<%= XDataBindTable %>');
        var emps = '';

        if (rows.length === 0 && grid !== undefined) grid.clearBlocks();

        var empnos = rows.map(r => r.CosignUser);

        if (agent.FormTablesByName['<%= XDataBindTableCosignByAdd %>'].Rows[0].IsCosignByAdd !== true
            && TOPCO.getUrlParams().tid !== undefined) {
            var result = TOPCO.ajax('../../Handlers/Shared.ashx?method=OrderEmp'
                , { empnos: empnos.join(';') });

            if (result != null) empnos = result.empnos.split(';');
        }

        var destinationUserColName = '<%= AssignDestinationUserColName %>';
        var destinationUsers = [];

        if (agent.FormTables[2].Rows[0][destinationUserColName] != undefined) destinationUsers = agent.FormTables[2].Rows[0][destinationUserColName].split(';');

        for (var i = 0; i < empnos.length; i++) {
            var empno = empno = destinationUsers.length > 0 ? destinationUsers[i] : empnos[i];            
            var matchInfo = rows.filter(function (f) { return f['CosignUser'] == empno });

            if (matchInfo.length === 0) continue;

            emps += ('"' + matchInfo[0].CosignUserName + '"(' + matchInfo[0].CosignUser + ');');
        }

        var $divCoSign = $('#divCoSign_<%= this.ClientID %>');
        var $textarea = $divCoSign.find('textarea');

        if ($textarea.length > 0) {
            $textarea.val(emps);
            return;
        }

        $divCoSign.addClass("text-start");
        $divCoSign.html('<div class="col-12 ContentA AlignL text-start" style="padding-left: 15px;">' + emps.replaceAll('"', '') + '</div>');
    });

    $(document).ready(function () {

        $('#<%= this.ClientID%>_macCoSign').keyup(function (event) { UcSelectCoSignOnKeyUpMacCoSign(event); });
        $('#<%= this.ClientID%>_txtFilter').keyup(function (event) { UcSelectCoSignOnKeyUpTxtFilter(event); });
        $('#<%= this.ClientID%>_btnShowModal').attr('data-bs-target',"#<%= this.ClientID%>_coSignModal");
        $('#<%= this.ClientID%>_btnShowModal').click(function (event) {
            UcSelectCoSignOnClickBtnShowModal(event);
        });
        $('#<%= this.ClientID%>_macCoSign').attr('onselect', '<%= this.ClientID%>_onCoSignTextSelect(this);');
    });
</script>
<div class="row TBborder" id="divSelectCoSign">
    <div class="col-2 Title bg-gray">
        <%= TitleName %>
    </div>
    <div class="col-10 ContentB BrText">
        <div id="divCoSign_<%= this.ClientID %>" class="w-100">
            <div class="w-100 d-flex flex-column align-items-end flex-md-row align-items-md-center">
                <div class="w-100">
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
                <div class="text-left pl-0" id="divBtn" runat="server" visible="false">
                    <button class="btn btn-secondary" id="btnShowModal" runat="server" type="button" data-bs-toggle="modal"><%= DialogBtnText %></button>
                </div>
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
<table id="tableCoSign" runat="server" class="d-none">
    <tbody>
        <tr>
            <td>
                <aspxform:XGridLineNo ID="XGridLineNo1" BorderWidth="1" runat="server" Width="100%" TextAlign="Center" BorderStyle="None"></aspxform:XGridLineNo>
            </td>
            <td>
                <aspxform:XLabel ID="lblCosignUser" runat="server" Text=""></aspxform:XLabel>
            </td>
            <td>
                <aspxform:XLabel ID="lblCosignUserName" runat="server" Text=""></aspxform:XLabel>
            </td>
        </tr>
    </tbody>
</table>
<!-- Modal -->
<div tabindex="-1" class="modal fade" id="<%= this.ClientID%>_coSignModal" aria-hidden="true" aria-labelledby="coSignModalLabel" data-bs-backdrop="static">
    <div class="modal-dialog modal-dialog-centered" style="min-width: 670px;">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="coSignModalLabel"><%=PageLangs.Get("EForm_CoSignList_StaffSelection", "員工選擇") %> </h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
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
                            <input type="text" id="txtFilter" runat="server" style="width: 250px" placeholder="請輸入查詢的員工資料" />
                            <asp:ListBox ID="lbSource" runat="server" Height="285px" Width="250px" DataTextField="DisplayText"
                                DataValueField="EmpNo" SelectionMode="Multiple"></asp:ListBox>
                        </td>
                        <td style="vertical-align: middle; width: 100%; height: 130px; text-align: center">
                            <button type="button" class="btn btn-primary" onclick="<%= this.ClientID%>_addCoSign(this);"><%=PageLangs.Get("EForm_CoSignList_Add", "加入->")%></button>
                        </td>
                        <td style="vertical-align: middle; width: 100%; text-align: center" rowspan="2" align="center"
                            valign="middle" class="tdBorder">
                            <asp:ListBox ID="lbSelected" runat="server" Height="307px" Width="250px" DataTextField="DisplayText"
                                DataValueField="EmpNo" SelectionMode="Multiple"></asp:ListBox>
                        </td>
                    </tr>
                    <tr>
                        <td style="height: 127px; vertical-align: middle; width: 100%; text-align: center;">
                            <button type="button" class="btn btn-danger" onclick="<%= this.ClientID%>_removeCoSign(this);"><%=PageLangs.Get("EForm_CoSignList_Del", "<-刪除")%></button>
                    </tr>
                </table>
            </div>
            <div class="modal-footer">
                <button class="btn btn-primary" type="button" onclick="<%= this.ClientID%>_chkSelect(this);"><%=PageLangs.Get("EForm_CoSignList_Confirm", "確定") %></button>
            </div>
        </div>
    </div>
</div>
