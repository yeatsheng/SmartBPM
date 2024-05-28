<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UcFileDownload.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_UcFileDownload" %>

<div name="attFileDownloadID" class="yz-xform-field-cnt yz-xform-attachments-cnt yz-xform-attachments-bahavior-normal" filetypes="*.*" maximumfilesize="15MB" style="width: 100%;" xform_eletype_index="55" xform_xele_index="55">
    <div class="yz-xform-field-wrap">
        <input type="text" class="yz-xform-field-attachments-input" style="display: none;"><div class="yz-xform-field-attachments-items">
            <asp:Repeater ID="rptFile" runat="server">
                <ItemTemplate>
                    <div uploadid="" fileid="<%#Eval("FileID") %>" class="yz-xform-field-attachments-item yz-xform-field-attachments-item-newadded yz-xform-field-attachments-item-lastitem" style="background-position: 14117px 0px;">
                        <a href="../../../../YZSoft.Services.REST/Attachment/Download.ashx?method=Download&fileid=<%#Eval("FileID") %>" class="link" style="background-image: url(../../../../YZSoft/attachment/ext/txt.png)"><span class="flag"></span><%#Eval("Name") %></a><div></div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </div>
</div>
       

<style>
</style>
<script>    
</script>
