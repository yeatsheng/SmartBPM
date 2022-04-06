<%@ Page Language="C#" Inherits="BaseForm" %>

<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>
<script runat="server">
    protected void Page_Load(object sender, EventArgs e)
    {

    }
</script>
<html xmlns:xform="xmlns:xform">
<head runat="server">
    <meta http-equiv="X-UA-Compatible" content="IE=Edge" />
    <title>員工選擇</title>
    <script type="text/javascript">
        function OnMultiOK() {
            var rv = new Array();
            rv.push({ Account: 'AAA1', DisplayName: 'AAA1D', HRID: 3 });
            rv.push({ Account: 'AAA2', DisplayName: 'AAA2D', HRID: 4 });

            CloseWindow('ok', rv);
        }
    </script>
</head>
<body>
    <form runat="server">
        <asp:HiddenField ID="hCoSign" runat="server" />
        <table style="width: 178px; height: 385px; vertical-align: middle; text-align: center;">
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
                    <asp:TextBox ID="txtFilter" runat="server" onpropertychange="filter(this);" Width="250px"></asp:TextBox>
                    <asp:ListBox ID="ListBox1" runat="server" Height="285px" Width="250px" DataTextField="empdata"
                        DataValueField="empno" SelectionMode="Multiple" ondblclick="addCoSign()"></asp:ListBox>
                </td>
                <td style="vertical-align: middle; width: 100%; height: 130px; text-align: center">
                    <asp:Button ID="btnADD" runat="server" Text="加入->" OnClientClick="addCoSigns(); return false;" />
                </td>
                <td style="vertical-align: middle; width: 100%; text-align: center" rowspan="2" align="center"
                    valign="middle" class="tdBorder">
                    <asp:ListBox ID="ListBox2" runat="server" Height="307px" Width="250px" DataTextField="empdata"
                        DataValueField="empno" SelectionMode="Multiple" ondblclick="removeCoSign()"></asp:ListBox>
                </td>
            </tr>
            <tr>
                <td style="height: 127px; vertical-align: middle; width: 100%; text-align: center;">
                    <asp:Button ID="btnDEL" runat="server" Text="<-刪除" OnClientClick="removeCoSigns(); return false;" /></td>
            </tr>
            <tr style="height: 10px">
                <td style="height: 31px; text-align: right">
                    <asp:Button ID="ButtonConfirm" runat="server" Text="確定" OnClientClick="keepCoSign()" Height="28px" Width="80px" /></td>
                <td style="height: 31px"></td>
                <td style="height: 31px; text-align: left">
                    <asp:Button ID="btnClose" runat="server" Text="取消" Height="28px" Width="80px" OnClientClick="window.close(); return false;" />
                </td>
            </tr>
        </table>
    </form>
</body>
</html>
