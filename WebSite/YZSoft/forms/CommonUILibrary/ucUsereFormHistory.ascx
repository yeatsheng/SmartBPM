<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UcUsereFormHistory.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_ucUsereFormHistory" %>
<%@ Register Assembly="XFormDesigner.Framework" Namespace="XFormDesigner.Framework.Web.UI" TagPrefix="aspxform" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>

<div class="row TBborder" id="divUsereFormHistory">
    <div class="col-2 Title bg-gray">
        <%=PageLangs.Get("EForm_EFormHistory", "附加表單")%>
    </div>
    <div class="col-10 ContentB BrText">
        <cc1:AutoComplete ID="atcAttachForm" runat="server" ValueField="FormInstID" TextField="Folio" SearchField="FormInstID,Folio" OnClientSelectedValueChanged="UsereFormHistoryOnChange" OnClientTextDelValue="UsereFormHistoryOntTextDelValue"></cc1:AutoComplete>
        <aspxform:XHyperLink ID="linkAttach" runat="server" Visible="false" Target="_blank"></aspxform:XHyperLink>
    </div>
    <aspxform:XTextBox ID="hidAttachFormUrl" runat="server" HiddenInput="true"></aspxform:XTextBox>
</div>
<style>
    #divUsereFormHistory table.tbAuto{
        display: block !important;
    }
</style>
<script>
    isShowOptionFiles = '<%= IsShowOptionFiles %>'.toLowerCase() == 'true';
    isAttachOptionFiles = '<%= IsAttachOptionFiles %>'.toLowerCase() == 'true';
    function UsereFormHistoryOnChange(e, row, text) {
        $('#<%= hidAttachFormUrl.ClientID %> input').val(row['ITEMCLIENT']);
        
        if (window['<%= OnClientSelectedValueChanged %>'] !== undefined) window['<%= OnClientSelectedValueChanged %>'](e, row, text);

        showOptionFiles(e, row, text);
    }
    function UsereFormHistoryOntTextDelValue(target) {
        var $target = $(target);

        if ($target.val() != '') return;

        $target.closest('table').find('input').val('');
        $target.closest('div').parent().find('#divFormAttach').remove();
    }

    function setAttachLink(val, constructor, dom) {
        var $a = $(dom).find('a');

        if (val.indexOf('/EFNET/') === 0) val = '<%= EasyFlowURL  %>' + val + '&UserId=<%= LoginUser.UserID %>&Key=<%= EasyFlowId %>';

        var text = agent.FormTablesByName.APP_EFORM_COMMON.Rows[0]['AttachFormName'];

        if (text === undefined) return false;

        if (text.indexOf(agent.FormTablesByName.APP_EFORM_COMMON.Rows[0]['AttachForm']) < 0) {
            text += ('(' + agent.FormTablesByName.APP_EFORM_COMMON.Rows[0]['AttachForm'] + ')');
        }

        $a.attr('href', val);
        $a.html(text);

        return false;
    }

    function showOptionFiles(e, row, text) {

        $('#divUsereFormHistory #divFormAttach').remove();

        if (isShowOptionFiles !== true) return;
        if (row == null || row == undefined || row.ITEMCLIENT == '') return;
        var postData = {
            Url: row.ITEMCLIENT,
            FromFormId: YZSoft.TOPCO.FORMID
        };
        TOPCO.showLoading(true);
        $.ajax({
            type: 'Post',
            url: '../../Handlers/Shared.ashx?method=GetFormFilesInfo',
            async: true,
            data: JSON.stringify(postData),
            success: function (result) {

                function afterShowUpFilesFunc(data) {
                    try {
                        if (this['<%= AfterShowUpFiles %>'] !== undefined) this['<%= AfterShowUpFiles %>'](data);
                    } catch (e) {

                    }
                }

                try {
                   
                    var data = TOPCO.jsonStringToObj(result);
                    if (data.success !== undefined && !data.success) {
                        alert(data.errorMessage);

                        afterShowUpFilesFunc(undefined);
                        return;
                    }
                  
                    var $div = $('<div id="divFormAttach" class="text-start w-100"></div>');
                    for (var i = 0; i < data.length; i++) {
                        var row = data[i];
                        var $a = $('<div>').addClass('yz-xform-field-attachments-item')
                            .append('<a href="' + row.DownLoadUrl + '" target="_blank" class="pl-1" data-from="' + row.From + '" data-fileid="' + row.FileID + '">' + row.FileName + '<span class="size">' + row.Uploader + '</span></a>    ');

                        $div.append($a);
                    }

                    $('#divUsereFormHistory div.ContentB').append($div);

                    afterShowUpFilesFunc(data);

                } catch (e) {
                    TOPCO.log(TOPCO.LogLevel.Information, e.stack);
                    return;
                }

                TOPCO.showLoading(false);
            },
            error: function (jqXHR, textStatus, errorThrown) {
                TOPCO.log(TOPCO.LogLevel.Information, errorThrown);
                returnData = null;
                afterShowUpFilesFunc(undefined);
                TOPCO.showLoading(false);
                return;
            }
        });
    }


    TOPCO.FnsReady.push(function () {
        var attachFormUrl = agent.FormTablesByName.APP_EFORM_COMMON.Rows[0]['AttachFormUrl'];
        if (attachFormUrl === undefined || attachFormUrl == '') return;

        var row = {
            ITEMCLIENT: attachFormUrl
        };

        showOptionFiles(null, row, null);
    });
</script>
