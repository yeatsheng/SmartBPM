<%@ Page Language="C#" Inherits="BaseForm" %>

<%@ Register Assembly="XFormDesigner.Framework" Namespace="XFormDesigner.Framework.Web.UI" TagPrefix="aspxform" %>
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var BindTable = "APP_EFORM_COMMON";
        hidCoCode.XDataBind = hidCoCode.GetBPMBindingString(BindTable);
        hidFormInstID.XDataBind = hidFormInstID.GetBPMBindingString(BindTable);
        hidDocType.XDataBind = hidDocType.GetBPMBindingString(BindTable);
    }

</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title></title>
    <meta charset="utf-8" />
    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js"></script>
</head>
<body>
    <form runat="server">
        <aspxform:XTextBox ID="hidCoCode" runat="server" HiddenInput="true"></aspxform:XTextBox>
        <aspxform:XTextBox ID="hidFormInstID" runat="server" HiddenInput="true"></aspxform:XTextBox>
        <aspxform:XTextBox ID="hidDocType" runat="server" HiddenInput="true"></aspxform:XTextBox>
        <script type="text/javascript">
            TOPCO.FnsReady.push(function () {
                var data = agent.FormTablesByName.APP_EFORM_COMMON.Rows[0];                
                var url = '/WebERP2/post.Gate.wgx?plugin=Topco.WebGUI.WebERP.PNP.PurchaseRequest.PurchaseRequest_edit, Topco.WebGUI.WebERP&cocode=' + data.Cocode + '&FormInstSN=' + data.FormInstID + '&sn=' + TOPCO.getUrlParams().pid;

                window.parent.location = url;
            });
        </script>
    </form>
</body>
</html>
