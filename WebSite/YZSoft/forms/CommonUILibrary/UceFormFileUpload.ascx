<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UceFormFileUpload.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_UceFormFileUpload" %>
<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>

<div class="row TBborder" id="divFormFileUpload">
    <div class="col-2 Title bg-gray">
        <%= LabelName %>
    </div>
    <div class="col-10 ContentB BrText">
        <aspxform:XAttachments ID="attAttachFiles" runat="server" Width="100%"></aspxform:XAttachments>
        <p class="TableText font-red"><%= UnderHint %></p>
    </div>
</div>
<style>
    .yz-xform-attachments-cnt.yz-xform-attachments-bahavior-normal {
        display: block;
    }
</style>
<script>
    if (TOPCO.ShowUploaderInfo === undefined) TOPCO.ShowUploaderInfo = {};

    TOPCO.HandlerUploadDelBtn = {};
    TOPCO.HandlerUploadDelBtn["<%= this.ID %>"] = function (files, target) {
        var isHideDelBtn = "<%= HideDelBtn %>".toLowerCase() == true.toString();
       
        TOPCO.showAllAttachDel(!isHideDelBtn, "<%= this.ID %>");

        if (TOPCO.FnAttachmentsReady !== undefined) TOPCO.FnAttachmentsReady(files, target);
    };

    TOPCO.ShowUploaderInfo["<%= this.ID %>"] = function (files, target) {
        isShowUploader = "<%= IsShowUploader %>".toLowerCase() == true.toString();
        isShowUploadTime = "<%= IsShowUploadTime %>".toLowerCase() == true.toString();

        if (files === undefined || files.length === 0) return;
        if (isShowUploader === false && isShowUploadTime === false) return;

        var tid = TOPCO.getUrlParams().tid;

        if (isNaN(tid)) return;

        var postData = {
            taskid: tid,
            bindTable: "<%= BindTable %>",
            bindColumn: "<%= BindColumn %>"
        };
        $.ajax({
            type: 'Post',
            url: '../../Handlers/Shared.ashx?method=AttachFileInfo',
            async: true,
            data: JSON.stringify(postData),
            success: function (result) {
                try {
                    var data = TOPCO.jsonStringToObj(result);
                    if (data.success !== undefined && !data.success) {
                        alert(data.errorMessage);
                        return;
                    }
                    for (var i = 0; i < data.length; i++) {
                        var info = data[i];
                        var $target = $('div[fileid="' + info.FileID + '"] a span.size');
                        if (isShowUploadTime === true) $target.after(' <small class="lastUpdate">' + info.LastUpdate + '</small>');
                        if (isShowUploader === true) $target.after(' <span class="uploader"><i class="fa fa-user"></i> ' + info.OwnerName + '</span>');
                    }
                } catch (e) {
                    return;
                }
            },
            error: function (jqXHR, textStatus, errorThrown) {
                returnData = null;
                return;
            }
        });
    };
</script>
