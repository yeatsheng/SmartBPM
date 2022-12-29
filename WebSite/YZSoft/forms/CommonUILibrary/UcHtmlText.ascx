<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UcHtmlText.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_UcHtmlText" %>
<span id="<%= TargetId %>" class="text-start"></span>
<script type="text/javascript">
    TOPCO.FnsReady.push(function () {
        var $div = $('#<%= TargetId %>');
        var tableName = '<%= TableName %>';
        var colName = '<%= ColName %>';
        var text = '';

        try {
            text = agent.FormTablesByName[tableName].Rows[0][colName];
            text = text.replaceAll('\r\n', '<br/>');
            text = text.replaceAll('\n', '<br/>');
        } catch (e) {

        }

        $('#<%= TargetId %>').html(text);
    });
</script>
