<%@ Page Language="C#" %>

<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>
<script runat="server">

    // Insert page code here
    //
    protected void btn_Click(object sender, EventArgs e)
    {
        var xtb = new XTextBox();
        xtb.XDataBind = "示範_客戶主檔.客戶等級";
        xtb.BorderColor = System.Drawing.Color.Black;
        xtb.BorderWidth = new Unit(1);
        Panel1.Controls.Add(xtb);
    }
</script>
<html xmlns:xform="xmlns:xform">
<head runat="server">
    <meta http-equiv="X-UA-Compatible" content="IE=Edge" />
    <title>BPM Form</title>
    <style>
        BODY {
            FONT-SIZE: 12px;
            FONT-FAMILY: verdana
        }

        TABLE {
            border-collapse: collapse;
            FONT-SIZE: 12px;
            FONT-FAMILY: verdana
        }

        P {
            PADDING-RIGHT: 0px;
            PADDING-LEFT: 0px;
            PADDING-BOTTOM: 0px;
            MARGIN: 0px;
            PADDING-TOP: 0px;
            FONT-SIZE: 12px;
            FONT-FAMILY: verdana
        }

        TD {
            padding: 1px
        }

            TD.NoPadding {
                PADDING-RIGHT: 0px;
                PADDING-LEFT: 0px;
                PADDING-BOTTOM: 0px;
                PADDING-TOP: 0px
            }
        /*INPUT {height: 15px}*/
        INPUT.UL {
            BORDER-RIGHT: medium none;
            BORDER-TOP: medium none;
            BORDER-LEFT: medium none;
            BORDER-BOTTOM: #33ff33 1px solid
        }

        TEXTAREA {
            FONT-SIZE: 12px
        }

        input {
            vertical-align: middle; /*margin-right:-3px*/
        }
    </style>
</head>
<body>
    <form runat="server">
        <!-- Insert content here -->
        <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
        <asp:UpdatePanel ID="UpdatePanel2" runat="server">
            <ContentTemplate>
                <table>
                    <tr>
                        <td>
                            <aspxform:XLabel ID="XLabel1" runat="server" Text="客戶名稱"></aspxform:XLabel>
                        </td>
                        <td>
                            <aspxform:XTextBox ID="XTextBox1" runat="server" BorderColor="#DCDCDC" BorderWidth="1" XDataBind="示範_客戶主檔.客戶名稱"></aspxform:XTextBox>
                        </td>
                        <td>
                            <asp:Button runat="server" ID="btn" Text="動態插入客戶等級" OnClick="btn_Click" />
                        </td>
                    </tr>
                    <tr>
                        <td colspan="3">

                            <asp:Panel ID="Panel1" runat="server">
                            </asp:Panel>

                        </td>
                    </tr>
                </table>
            </ContentTemplate>
        </asp:UpdatePanel>
    </form>
    <fieldset>
        <legend>問題敘述</legend>
        <ol>
            <li>先在『客戶資料』欄位輸入任意資料，例如：1</li>
            <li>點下按鈕『動態插入客戶等級』 => 『客戶資料』欄位被清空</li>
            <li>只在『客戶等級』欄位輸入任意資料，例如：a</li>
            <li>按下送審或暫存，傳送的XML資料內，被清空的『客戶資料』的值變成了1，然後『客戶等級』沒資料</li>
        </ol>
    </fieldset>
</body>
</html>
