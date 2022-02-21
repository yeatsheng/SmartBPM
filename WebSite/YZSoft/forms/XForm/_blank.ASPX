<%@ Page Language="C#" %>
<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>
<script runat="server">

    // Insert page code here
    //

</script>
<html xmlns:XForm="xmlns:xform">
<head runat="server">
    <meta http-equiv="X-UA-Compatible" content="IE=Edge" />

</head>
<body>
    <form runat="server">
        <h1>BPM控件<br />
        </h1>
        <table border="1" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td>
                        Label:
                    </td>
                    <td>
                        <aspxform:XLabel id="XLabel1" runat="server" text="Label"></aspxform:XLabel>
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td>
                        TextBox:
                    </td>
                    <td>
                        <aspxform:XTextBox id="XTextBox1" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                    </td>
                    <td>
                    </td>
                </tr>
                <tr>
                    <td>
                        DateTimePicker:
                    </td>
                    <td>
                        <aspxform:XDateTimePicker id="XDateTimePicker1" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XDateTimePicker>
                    </td>
                    <td>
                        <p>
                            這個控件如果放在table內時，必須要額外設定table屬性cellspacing="0" cellpadding="0"，不然會歪掉
                        </p>
                    </td>
                </tr>
                <tr>
                    <td>
                        CheckBox:
                    </td>
                    <td>
                        <aspxform:XCheckBoxList id="XCheckBoxList1" runat="server" RepeatDirection="Horizontal">
                            <asp:ListItem>Test1</asp:ListItem>
                            <asp:ListItem>Test2</asp:ListItem>
                            <asp:ListItem>Test3</asp:ListItem>
                        </aspxform:XCheckBoxList>
                    </td>
                    <td>
                        <p>
                            水平
                        </p>
                    </td>
                </tr>
                <tr>
                    <td>
                        CheckBox:
                    </td>
                    <td>
                        <aspxform:XCheckBoxList id="XCheckBoxList2" runat="server">
                            <asp:ListItem>Test1</asp:ListItem>
                            <asp:ListItem>Test2</asp:ListItem>
                            <asp:ListItem>Test3</asp:ListItem>
                        </aspxform:XCheckBoxList>
                    </td>
                    <td>
                        <p>
                            垂直
                        </p>
                    </td>
                </tr>
                <tr>
                    <td>
                        Radio:
                    </td>
                    <td>
                        <aspxform:XRadioButtonList id="XRadioButtonList1" runat="server" RepeatDirection="Horizontal">
                            <asp:ListItem>Test1</asp:ListItem>
                            <asp:ListItem>Test2</asp:ListItem>
                            <asp:ListItem>Test3</asp:ListItem>
                        </aspxform:XRadioButtonList>
                    </td>
                    <td>
                        <p>
                            水平
                        </p>
                    </td>
                </tr>
                <tr>
                    <td>
                        Radio:
                    </td>
                    <td>
                        <aspxform:XRadioButtonList id="XRadioButtonList2" runat="server">
                            <asp:ListItem>Test1</asp:ListItem>
                            <asp:ListItem>Test2</asp:ListItem>
                            <asp:ListItem>Test3</asp:ListItem>
                        </aspxform:XRadioButtonList>
                    </td>
                    <td>
                        <p>
                            垂直
                        </p>
                    </td>
                </tr>
                <tr>
                    <td>
                        DropDownList:
                    </td>
                    <td>
                        <aspxform:XDropDownList id="XDropDownList1" runat="server">
                            <asp:ListItem>Test1</asp:ListItem>
                            <asp:ListItem>Test2</asp:ListItem>
                            <asp:ListItem>Test3</asp:ListItem>
                        </aspxform:XDropDownList>
                    </td>
                    <td>
                        <p>
                        </p>
                    </td>
                </tr>
                 <tr>
                    <td>
                        Attachments:
                    </td>
                    <td>
                        <aspxform:XAttachments runat="server" FileTypes='*.doc;*.docx;*.xls;*.xlsx;*.pdf;*.png;*.jpg;*.jpeg;*.gif' FileTypesDescription='Word,Excel,Pdf' width='100%'></aspxform:XAttachments>
                    </td>
                    <td>
                        <p>
                        </p>
                    </td>
                </tr>
                 <tr>
                    <td>
                        SignTrace:
                    </td>
                    <td>
                       <aspxform:XSignTrace Width="650px" BorderWidth="1" BorderColor="#dcdcdc" runat="server"></aspxform:XSignTrace>
                    </td>
                    <td>
                        <p>
                        </p>
                    </td>
                </tr>
            </tbody>
        </table>
    </form>
</body>
</html>
