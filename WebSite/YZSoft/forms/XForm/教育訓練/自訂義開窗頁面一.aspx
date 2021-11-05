<%@ Page Language="C#" %>
<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>
<script runat="server">

    // Insert page code here
    //
    
    
    protected void Page_Load(object sender, EventArgs e){
        this.UserAccs.Text = this.Request.Params["UserAccs"];
    }

</script>
<html xmlns:XForm="xmlns:xform">
<head runat="server">
    <meta http-equiv="X-UA-Compatible" content="IE=Edge" />
    <title>BPM Form</title>
    <style>
    BODY {FONT-SIZE: 12px; FONT-FAMILY: verdana}
    TABLE {border-collapse: collapse; FONT-SIZE: 12px; FONT-FAMILY: verdana}
    P {PADDING-RIGHT: 0px; PADDING-LEFT: 0px; PADDING-BOTTOM: 0px; MARGIN: 0px; PADDING-TOP: 0px; FONT-SIZE: 12px; FONT-FAMILY: verdana}
    TD {padding:1px}
    TD.NoPadding {PADDING-RIGHT: 0px; PADDING-LEFT: 0px; PADDING-BOTTOM: 0px; PADDING-TOP: 0px}
    /*INPUT {height: 15px}*/
    INPUT.UL {BORDER-RIGHT: medium none; BORDER-TOP: medium none; BORDER-LEFT: medium none; BORDER-BOTTOM: #33ff33 1px solid}
    TEXTAREA {FONT-SIZE:12px}
    input {vertical-align:middle;/*margin-right:-3px*/}
    </style>
    <script type="text/javascript">
    function OnMultiOK(){
        var rv = new Array();
        rv.push({ Account: 'AAA1', DisplayName: 'AAA1D', HRID: 3 });
        rv.push({ Account: 'AAA2', DisplayName: 'AAA2D', HRID: 4 });

        CloseWindow('ok', rv);
    }
   </script>
</head>
<body>
    <form runat="server">
        <!-- Insert content here -->
        <table width="790" align="center" style="BORDER-TOP: medium none; BORDER-RIGHT: medium none; BORDER-BOTTOM: medium none; BORDER-LEFT: medium none" border="0" cellspacing="0" cellpadding="0">
            <tbody>
                <tr>
                    <td width="75" height="20" style="BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid">
                        主表傳入值</td>
                    <td width="713" style="BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid; BORDER-BOTTOM: black 1px solid; BORDER-LEFT: medium none">
                        <asp:TextBox id="UserAccs" runat="server" width="100%"></asp:TextBox>
                    </td>
                </tr>
            </tbody>
        </table>
        <div align="center">
            <aspxform:XButton id="XButton1" runat="server" OnClientClick="OnMultiOK()" Text="OK"></aspxform:XButton>
        </div>
    </form>
</body>
</html>
