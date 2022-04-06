<%@ Page Language="C#" %>

<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>
<script runat="server">

    // Insert page code here
    //

    protected void Page_Load(object sender, EventArgs e)
    {

    }

</script>
<html xmlns:xform="xmlns:xform">
<head runat="server">
    <meta http-equiv="X-UA-Compatible" content="IE=Edge" />
    <title>BPM Form</title>
    <style>
        BODY {
            FONT-SIZE: 12px;
            FONT-FAMILY: verdana;
        }

        TABLE {
            border-collapse: collapse;
            FONT-SIZE: 12px;
            FONT-FAMILY: verdana;
        }

        P {
            PADDING-RIGHT: 0px;
            PADDING-LEFT: 0px;
            PADDING-BOTTOM: 0px;
            MARGIN: 0px;
            PADDING-TOP: 0px;
            FONT-SIZE: 12px;
            FONT-FAMILY: verdana;
        }

        TD {
            PADDING-RIGHT: 0px;
            PADDING-LEFT: 2px;
            PADDING-BOTTOM: 0px;
        }

            TD.NoPadding {
                PADDING-RIGHT: 0px;
                PADDING-LEFT: 0px;
                PADDING-BOTTOM: 0px;
                PADDING-TOP: 0px;
            }

        INPUT {
            HEIGHT: 20px;
        }

            INPUT.UL {
                BORDER-RIGHT: medium none;
                BORDER-TOP: medium none;
                BORDER-LEFT: medium none;
                BORDER-BOTTOM: #33ff33 1px solid;
            }

        TEXTAREA {
            FONT-SIZE: 12px;
        }
    </style>

</head>


<body>
    <form runat="server">
        <p align="center">
            <!-- Insert content here -->
            &nbsp; 
        </p>

        <table width="800" align="center" style="border-top: medium none; border-right: medium none; border-bottom: medium none; border-left: medium none" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td width="800" style="border-top: medium none; border-right: medium none; border-bottom: medium none; border-left: medium none">
                        <aspxform:XButton ID="Custom_Delegation_XButton" runat="server" Text="選擇代申請人員" OnClientClick="YZSoft.TOPCO.Custom_Delegation_Function(this)"></aspxform:XButton>
                        &nbsp;&nbsp; 
                        <aspxform:XButton ID="Custom_Approve_XButton" runat="server" Text="簽核" OnClientClick="YZSoft.TOPCO.Custom_Approve_Function(this)"></aspxform:XButton>
                        <aspxform:XDropDownList ID="Custom_PostButtonList_XDropDownList" runat="server"></aspxform:XDropDownList>
                        &nbsp;&nbsp;<aspxform:XButton ID="Custom_RecedeRestart_XButton" runat="server" Text="退回申請人" OnClientClick="YZSoft.TOPCO.Custom_RecedeRestart_Function(this)"></aspxform:XButton>
                        &nbsp; 
                        <aspxform:XButton ID="Custom_PostSaveDraft_XButton" runat="server" Text="存為草稿" OnClientClick="YZSoft.TOPCO.Custom_PostSaveDraft_Function(this)"></aspxform:XButton>
                        <aspxform:XButton ID="Custom_Save_XButton" runat="server" Text="存檔" OnClientClick="YZSoft.TOPCO.Custom_Save_Function(this)"></aspxform:XButton>
                        <aspxform:XButton ID="Custom_RecedeBack_XButton" runat="server" Text="退回某節點" OnClientClick="YZSoft.TOPCO.Custom_RecedeBack_Function(this)"></aspxform:XButton>
                        &nbsp;<aspxform:XButton ID="Custom_Print_XButton" runat="server" Text="列印" OnClientClick="YZSoft.TOPCO.Custom_Print_Function(this)"></aspxform:XButton>
                        &nbsp; 
                        <aspxform:XButton ID="Custom_Comments_XButton" runat="server" Text="意見欄" OnClientClick="YZSoft.TOPCO.Custom_Comments_Function(this)"></aspxform:XButton>
                        <aspxform:XButton ID="Custom_Pickback_XButton" runat="server" Text="撤回" OnClientClick="YZSoft.TOPCO.Custom_Pickback_Function(this)"></aspxform:XButton>
                    </td>
                </tr>
            </tbody>
        </table>
        <br>
        <p align="center">
            <aspxform:XSignTrace ID="XSignTrace1" runat="server" BorderColor="#dcdcdc" BorderWidth="1" Width="650px"></aspxform:XSignTrace>
        </p>
    </form>
    <script>
        //agent.on({
        //    beforeSubmit: function (event, action, validationGroup, params) {
        //        alert('檢核未過測試');
        //        return false;
        //    }
        //});
    </script>
</body>
</html>
