<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UcHtmlText.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_UcHtmlText" %>
<span id="<%= TargetId %>" class="text-start ml-1 mt-1 text-break"></span>
<script type="text/javascript">
    TOPCO.FnsReady.push(function () {
        var tableName = '<%= TableName %>';
        var colName = '<%= ColName %>';
        var text = '';
        var count = agent.FormTablesByName[tableName].Rows.length;

        try {
            for (var i = 0; i < count; i++) {
                text = agent.FormTablesByName[tableName].Rows[i][colName];
                text = text.replaceAll(' ', '&nbsp;');
                text = text.replaceAll('\r\n', '<br/>');
                text = text.replaceAll('\n', '<br/>');
                text = text.replaceAll('\n\r', '<br/>');
                text = text.replaceAll('\r', '<br/>');
                $("span[id=<%= TargetId %>]").eq(i).html(text);
            }
        } catch (e) {

        }
    });
</script>
