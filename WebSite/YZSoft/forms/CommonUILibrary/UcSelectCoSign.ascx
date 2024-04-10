<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UcSelectCoSign.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_UcSelectCoSign" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.MultiAutoComplete" TagPrefix="cc1" %>
<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>

<%if (!ReadOnly)
    {  %>
<script type="text/javascript">

    this['<%= this.ClientID %>_onChange'] = function (target, row, text) {
        var grid = agent.findGridFromTableName('', '<%= XDataBindTable %>');
        var index = grid.Blocks.length - 1;

        if (index < 0) {
            grid.appendBlock(0);
            index++;
        }

        if (row === undefined) {
            //重新解析字串重塞
            var sourceText = $(target.currentTarget).val();

            //沒有任何會簽人員，清空BPM控件
            if (sourceText == '') {
                grid.deleteBlocks(0, grid.Blocks.length);
                return false;
            }

            var empnos = getEmpnosFromText(sourceText);
            for (var i = 0; i < grid.Blocks.length;) {

                var block = grid.Blocks[i];

                if (empnos.indexOf(block.Eles[1].getValue()) < 0) {
                    grid.deleteBlocks(i, 1);
                    continue;
                }

                i++;
            }

            return false;
        }

        if (grid.Blocks.filter(function (b) { return b['Eles'][1].getValue() == row['EMPNO'] }).length > 0) {
            var $macCosign = $('#<%= macCoSign.ClientID %>');
            var arr = $macCosign.val().split(';');
            arr.pop();
            arr.pop();
            var distinctEmp = arr.join(';');

            if (!distinctEmp.endsWith(';')) distinctEmp += ';';

            $macCosign.val(distinctEmp);

            return false;
        }

        //新增資料
        if (grid.Blocks[index].Eles[1].getValue() != '') {
            grid.appendBlock(0);
            index++;
        }

        grid.Blocks[index].Eles[1].setValue(row["EMPNO"]);
        grid.Blocks[index].Eles[2].setValue(row["EMPNAMEC"]);

        return false;

        function getEmpnosFromText(sourceText) {
            var reg = new RegExp('"(.*)"\((.*)\)');
            var emps = sourceText.split(';');
            var empnos = [];

            emps.forEach(function (emp) {
                var ms = emp.match(reg);

                if (ms == null) return;

                empnos.push(ms[2].replace('(', '').replace(')', ''));//不知道為啥JS正則後沒有濾掉括號
            });
            return empnos;
        }
    };
    this['<%= this.ClientID%>_addCoSign'] = function (obj) {
        var $lbSource = $('#<%= this.ClientID%>_lbSource');
        var $lbSelected = $('#<%= this.ClientID%>_lbSelected');
        var selectedOptions = $lbSource.find('option:selected');
        for (var i = 0; i < selectedOptions.length; i++) {
            var $option = $(selectedOptions[i]);
            var val = $option.val();
            var text = $option.text();

            if ($lbSelected.find('option[value="' + val + '"]').length > 0) continue;

            $lbSelected.append(new Option(text, val));
            $option.hide();
        }
    };
    this['<%= this.ClientID%>_removeCoSign'] = function (obj) {
        var $lbSelected = $('#<%= this.ClientID%>_lbSelected');
        var options = $lbSelected.find('option:selected');
        for (var i = 0; i < options.length; i++) {
            var $option = $(options[i]);
            $option.remove();
            $('#<%= this.ClientID%>_lbSource option[value="' + $option.val() + '"]').show();
        }
    };
    this['<%= this.ClientID%>_chkSelect'] = function () {
        var $modal = $('#<%= this.ClientID%>_coSignModal');
        var $lbSelected = $('#<%= this.ClientID%>_lbSelected');
        var $macCoSign = $('#<%= this.ClientID%>_macCoSign');
        var selectedOptions = $lbSelected.find('option');
        var grid = agent.findGridFromTableName('', '<%= XDataBindTable%>');
        var $lbSource = $('#<%= this.ClientID%>_lbSource');
        var macCosignValue = '';

        if (grid === undefined) return;

        //將這次新增的人員加入
        for (var i = 0; i < selectedOptions.length; i++) {
            var $option = $(selectedOptions[i]);
            var empno = $option.val();
            var matchData = window['<%= this.ClientID %>_coSignDialogData'].filter(function (f) { return f.EmpNo == empno; });
            var empname = '';
            if (matchData.length > 0) empname = matchData[0].EmpName;

            if ($macCoSign.val().indexOf(empno) >= 0) continue;

            grid.appendBlock(0);
            grid.Blocks[grid.Blocks.length - 1].Eles[0].setValue(i + 1);
            grid.Blocks[grid.Blocks.length - 1].Eles[1].setValue(empno);
            grid.Blocks[grid.Blocks.length - 1].Eles[2].setValue(empname);
        }

        //移除未加入的人員
        for (var i = 0; i < grid.Blocks.length; i++) {
            var empno = grid.Blocks[i].Eles[1].getValue();
            var $option = $lbSource.find('option[value="' + empno + '"]');

            if ($option.length === 0 || $option.is(':visible') === false) continue;
            grid.deleteBlocks(i, 1);
        }

        for (var i = 0; i < grid.Blocks.length; i++) {
            var empno = grid.Blocks[i].Eles[1].getValue();
            var empname = grid.Blocks[i].Eles[2].getValue();
            macCosignValue += '"' + empname + '"(' + empno + ');';
        }

        $macCoSign.val(macCosignValue);
        $modal.modal('hide');
    };
    this['<%= this.ClientID%>_onCoSignTextSelect'] = function (obj) {
        IsCoSignTextSelectAll = ($(event.target).val().length == (event.target.selectionEnd - event.target.selectionStart));
    };
    this['<%= this.ClientID %>_clearCosignUsers'] = function () {
        var coSignUserGrid = agent.findGridFromTableName('', '<%= XDataBindTable %>');
        if (coSignUserGrid === undefined) return;
        coSignUserGrid.clearBlocks();
        $('#<%= this.ClientID %>_macCoSign').val('');
    };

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

        for (var i = 0; i < empnos.length; i++) {
            var empno = empnos[i];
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

        $('#<%= this.ClientID%>_macCoSign').keyup(function (event) {

            if (typeof (IsCoSignTextSelectAll) !== 'undefined' && IsCoSignTextSelectAll === true) {
                IsCoSignTextSelectAll = false;
                window['<%= this.ClientID %>_clearCosignUsers']();
                return true;
            }

            if (event.keyCode != 8) return true;

            var textVal = $(this).val();
            if (textVal.endsWith(';') || textVal == '') {
                var users = textVal.split(';');
                var isIllegal = true;
                for (var i = 0; i < users.length; i++) {
                    if (users[i] == "") continue;
                    if ((users[i].match(/"/g) || []).length != 2 || (users[i].match(/\(/g) || []).length != 1 || (users[i].match(/\)/g) || []).length != 1) {
                        isIllegal = false;
                        break;
                    }
                }

                if (!isIllegal) return true;

                window['<%= this.ClientID %>_clearCosignUsers']();
                users = users.filter(function (u) {
                    return u !== '';
                });

                var $macCoSign = $('#<%= this.ClientID%>_macCoSign');
                var grid = agent.findGridFromTableName('', '<%= XDataBindTable %>');
                var cosigns = '';
                for (var i = 0; i < users.length; i++) {
                    var user = users[i];
                    var name = user.substring(user.indexOf('"') + 1, user.lastIndexOf('"'));
                    var empno = user.substring(user.indexOf('(') + 1, user.length - 1);

                    grid.appendBlock(0);
                    grid.Blocks[i].Eles[1].setValue(empno);
                    grid.Blocks[i].Eles[2].setValue(name);

                    cosigns += user + ';';
                }

                $macCoSign.val(cosigns);
            }

            return true;
        });

        $('#<%= this.ClientID%>_txtFilter').keyup(function () {
            var $lbSource = $('#<%= this.ClientID%>_lbSource');
            var $target = $(this);
            $lbSource.find('option').hide();

            var matchOptions = $lbSource.find('option');
            if ($target.val().trim() != "") {
                matchOptions = $lbSource.find('option').filter(function (index, option) { return option.text.indexOf($target.val()) >= 0 || option.value.indexOf($target.val()) >= 0 });
            }
            var selectOptions = $('#<%= this.ClientID%>_lbSelected option');
            for (var i = 0; i < selectOptions.length; i++) {
                var $selectOptions = $(selectOptions[i]);
                matchOptions = matchOptions.filter(function (index, option) { return option.value != $selectOptions.val() });
            }

            $(matchOptions).show();
        });

        $('#<%= this.ClientID%>_btnShowModal').attr('data-bs-target',"#<%= this.ClientID%>_coSignModal");
        $('#<%= this.ClientID%>_btnShowModal').click(function () {
            var $lbSource = $('#<%= this.ClientID%>_lbSource');
            var $lbSelected = $('#<%= this.ClientID%>_lbSelected');
            var blanks = agent.findGridFromTableName('', '<%= XDataBindTable %>').Blocks;
            var empnos = [];
            for (var i = 0; i < blanks.length; i++) {
                var empno = blanks[i].Eles[1].getValue();
                if (empno == '') continue;
                empnos.push(empno);
            }

            $lbSelected.find('option').remove();
            var $options = $lbSource.find('option');
            $options.show();
            $options.prop('selected', false);

            if (empnos.length == 0) return;

            var options = $lbSource.find('option');
            var matchOptions = options.filter(function (index, option) { return empnos.indexOf(option.value) >= 0 });

            for (var i = 0; i < matchOptions.length; i++) {
                $lbSelected.append(new Option(matchOptions[i].text, matchOptions[i].value));
                $(matchOptions[i]).hide();
            }
        });

        $('#<%= this.ClientID%>_macCoSign').attr('onselect', '<%= this.ClientID%>_onCoSignTextSelect(this);');
    });
</script>
<% } %>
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
<%if (!ReadOnly)
    {  %>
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
                            <button type="button" class="btn btn-primary" onclick="<%= this.ClientID%>_addCoSign();"><%=PageLangs.Get("EForm_CoSignList_Add", "加入->")%></button>
                        </td>
                        <td style="vertical-align: middle; width: 100%; text-align: center" rowspan="2" align="center"
                            valign="middle" class="tdBorder">
                            <asp:ListBox ID="lbSelected" runat="server" Height="307px" Width="250px" DataTextField="DisplayText"
                                DataValueField="EmpNo" SelectionMode="Multiple"></asp:ListBox>
                        </td>
                    </tr>
                    <tr>
                        <td style="height: 127px; vertical-align: middle; width: 100%; text-align: center;">
                            <button type="button" class="btn btn-danger" onclick="<%= this.ClientID%>_removeCoSign();"><%=PageLangs.Get("EForm_CoSignList_Del", "<-刪除")%></button>
                    </tr>
                </table>
            </div>
            <div class="modal-footer">
                <button class="btn btn-primary" type="button" onclick="<%= this.ClientID%>_chkSelect();"><%=PageLangs.Get("EForm_CoSignList_Confirm", "確定") %></button>
            </div>
        </div>
    </div>
</div>
<%} %>
