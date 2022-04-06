using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using XFormDesigner.Framework.Web.UI;

public partial class YZSoft_forms_CommonUILibrary_eform141_UcDynamicControls : System.Web.UI.UserControl
{
    private Literal BRControl { get { return new Literal { Text = "<br/>&nbsp;&nbsp;&nbsp;&nbsp;" }; } }
    public UcDynamicControlModel Model { get; set; }
    public string CoCode { get; set; }
    public bool ChkAccess { get; set; }
    public DynamicControlVisibleType VisibleType { get; set; }

    protected void Page_Load(object sender, EventArgs e)
    {
        
    }

    public void Bind()
    {
        if (Model == null) return;

        var chk = new CheckBox();
        chk.ID = string.Format("{0}_CheckBox_0", Model.ItemID.Value);
        chk.Text = Model.ItemName;
        chk.Checked = Model.ItemResult.HasValue ? Model.ItemResult.Value : false;
        chk.Enabled = false;
        Panel.Controls.Add(chk);

        var itemTypes = Model.ItemType.ToUpper().Split(',');
        foreach (var item in itemTypes)
        {
            if (item.StartsWith("LABEL"))
            {
                AddLabel();
                continue;
            }
            if (item.StartsWith("SINGLESELECT"))
            {
                AddSingleSelect(item);
                continue;
            }
            if (item.StartsWith("TEXTBOX"))
            {
                AddTextBox(item);
                continue;
            }
            if (item.StartsWith("USERCONTROL"))
            {
                AddUserControl();
                continue;
            }
            if (item.StartsWith("LINK"))
            {
                AddLink();
                continue;
            }
        }
    }

    private void AddLabel()
    {
        var labelCount = Convert.ToInt32(Model.LabelCount);

        #region LabelCount
        var hf = new HiddenField();
        hf.Value = Model.LabelCount.ToString();
        Panel.Controls.Add(hf);
        #endregion

        for (int i = 1; i <= labelCount; i++)
        {
            var descColName = string.Format("Label{0}Desc", i);
            var desc = Convert.ToString(Model.GetType().GetProperty(descColName).GetValue(Model, null));
            var labelInfo = GetControlInfo(desc);

            if (!string.IsNullOrEmpty(labelInfo.LeftOutStr))
            {
                var lblLeft = new Label();
                lblLeft.Text = labelInfo.LeftOutStr;
                Panel.Controls.Add(lblLeft);
            }

            #region Label{0}Desc
            var labelDesc = new Label();
            labelDesc.ID = string.Format("{0}_{1}", descColName, i);
            labelDesc.Text = desc;
            labelDesc.Text += string.IsNullOrEmpty(labelDesc.Text) ? string.Empty : ":";
            Panel.Controls.Add(labelDesc);
            #endregion

            #region Label{0}Value
            var labelValue = new Label();
            var valueColName = string.Format("Label{0}Value", i);
            labelValue.ID = string.Format("{0}_{1}", valueColName, i);
            Panel.Controls.Add(labelValue);
            #endregion

            if (!string.IsNullOrEmpty(labelInfo.RightOutStr))
            {
                var lblRight = new Label();
                lblRight.Text = labelInfo.RightOutStr;
                Panel.Controls.Add(lblRight);
            }
        }
    }
    private void AddSingleSelect(string typeName)
    {
        var suffix = typeName.Replace("SINGLESELECT", "");
        if (!string.IsNullOrEmpty(suffix)) suffix = "_" + suffix;

        var countName = string.Format("SingleSelectCount{0}", suffix);
        var descName = string.Format("SingleSelectDesc{0}", suffix);
        var valueName = string.Format("SelectValue{0}", suffix);
        var count = Convert.ToInt32(Model.GetType().GetProperty(countName).GetValue(Model, null));
        var desc = Convert.ToString(Model.GetType().GetProperty(descName).GetValue(Model, null));
        var value = Convert.ToInt32(Model.GetType().GetProperty(valueName).GetValue(Model, null));

        #region SingleSelectCount{0}
        var hfCount = new HiddenField();
        hfCount.Value = count.ToString();
        #endregion

        #region SingleSelectDesc{0}
        if (count > 0 && !string.IsNullOrEmpty(desc))
        {
            var label = new Label();
            label.Text = desc;
            Panel.Controls.Add(label);
        }
        #endregion

        #region SelectValue{0}
        var rbl = new RadioButtonList();
        rbl.RepeatDirection = RepeatDirection.Horizontal;
        rbl.CssClass = "s9lh14ls1";
        rbl.Enabled = false;
        #endregion

        for (int i = 0; i < count; i++)
        {
            var textName = string.Format("SingleSelect{0}Desc{1}", (i + 1), suffix);
            var text = Convert.ToString(Model.GetType().GetProperty(textName).GetValue(Model, null));
            rbl.Items.Add(new ListItem
            {
                Text = text,
                Value = i.ToString(),
                Selected = value == i,
            });

            #region SingleSelect{0}Desc{1}{0}
            var hfDesc = new HiddenField();
            hfDesc.Value = text;
            #endregion
        }

        Panel.Controls.Add(rbl);
    }
    private void AddTextBox(string typeName)
    {
        var suffix = typeName.Replace("TEXTBOX", "");
        if (!string.IsNullOrEmpty(suffix)) suffix = "_" + suffix;

        var countName = string.Format("InputCount{0}", suffix);
        var count = Convert.ToInt32(Model.GetType().GetProperty(countName).GetValue(Model, null));

        #region InputCount{0}
        var hfCount = new HiddenField();
        hfCount.Value = count.ToString();
        Panel.Controls.Add(hfCount);
        #endregion

        for (int i = 0; i < count; i++)
        {
            var sizeName = string.Format("Input{0}Size{1}", (i + 1), suffix);
            var descName = string.Format("Input{0}Desc{1}", (i + 1), suffix);
            var valueName = string.Format("Input{0}Value{1}", (i + 1), suffix);
            var desc = Convert.ToString(Model.GetType().GetProperty(descName).GetValue(Model, null));
            var size = Convert.ToString(Model.GetType().GetProperty(sizeName).GetValue(Model, null));
            var tbInfo = GetControlInfo(desc);

            #region Input{0}Size{1}
            var hfSize = new HiddenField();
            hfSize.Value = size;
            Panel.Controls.Add(hfSize);
            #endregion

            #region Input{0}Desc{1}
            var hfDesc = new HiddenField();
            hfDesc.Value = desc;
            Panel.Controls.Add(hfDesc);
            #endregion

            #region Input{0}Value{1}
            var tb = new TextBox();
            tb.ID = string.Format("{0}_TextBox{1}_{2}", Model.ItemID.Value, suffix, i);
            tb.Enabled = false;
            tb.TextMode = TextBoxMode.SingleLine;
            #endregion

            switch (size)
            {
                case "Small":
                    tb.Width = Unit.Pixel(40);
                    break;
                case "Normal":
                    tb.Width = Unit.Pixel(70);
                    break;
                case "Medium":
                    tb.Width = Unit.Pixel(140);
                    break;
                case "Large":
                    tb.Rows = 3;
                    tb.Width = Unit.Pixel(200);
                    tb.TextMode = TextBoxMode.MultiLine;
                    Panel.Controls.Add(BRControl);
                    break;
            }

            if (!string.IsNullOrEmpty(tbInfo.Type) && tbInfo.Type.ToUpper() == "DATETIME")
            {
                var dp = new XDateTimePicker();
                dp.Enabled = false;
                Panel.Controls.Add(dp);
            }

            var lblDesc = new Label();
            lblDesc.Text = tbInfo.Title == "~" ? tbInfo.Title : tbInfo.Title + ":";

            if (tbInfo.NewLine) Panel.Controls.Add(BRControl);

            Panel.Controls.Add(lblDesc);
            Panel.Controls.Add(tb);
        }
    }
    private void AddUserControl()
    {
        #region UserControlCount
        var hfCount = new HiddenField();
        hfCount.Value = Model.UserControlCount.ToString();
        Panel.Controls.Add(hfCount);
        #endregion

        for (int i = 1; i <= Model.UserControlCount; i++)
        {

            var descName = string.Format("UserControl{0}Desc", i);
            var desc = Convert.ToString(Model.GetType().GetProperty(descName).GetValue(Model, null));
            var info = GetControlInfo(desc);

            if (info.NewLine) Panel.Controls.Add(BRControl);

            #region UserControl{0}Desc
            var lbl = new Label();
            lbl.ID = "lblTitle_" + i;
            lbl.Text = info.Title + ":";
            Panel.Controls.Add(lbl);
            #endregion

            #region UserControl{0}Type
            var typeName = string.Format("UserControl{0}Type", i);
            var type = Convert.ToString(Model.GetType().GetProperty(typeName).GetValue(Model, null));
            var hfType = new HiddenField();
            hfType.Value = type;
            Panel.Controls.Add(hfType);
            #endregion

            #region UserControl{0}Value、UserControl{0}Text
            if (type == "ucSelectEmp_Frm141")
            {
                var uc = LoadControl("../UcSelectEmp.ascx") as YZSoft_forms_CommonUILibrary_UcSelectEmp;
                var valueName = string.Format("UserControl{0}Value", i);
                var textName = string.Format("UserControl{0}Text", i);
                uc.ID = string.Format("{0}_ucSelectEmp_Frm141_{1}", Model.ItemID, i);
                Panel.Controls.Add(uc);
            }
            #endregion
        }
    }
    private void AddLink()
    {
        var isDetaulLink = !string.IsNullOrEmpty(Model.DetailLinkUrl);
        var link = new HyperLink();
        link.ID = isDetaulLink ? "DetailLink" : "UpdateLink";
        link.Text = isDetaulLink ? Model.DetailLinkDesc : Model.UpdateLinkDesc;
        link.Style.Add("color", "blue");
        Panel.Controls.Add(link);

        #region Link Desc
        var hfDesc = new HiddenField();
        var descName = isDetaulLink ? "DetailLinkDesc" : "UpdateLinkDesc";
        hfDesc.Value = link.Text;
        Panel.Controls.Add(hfDesc);
        #endregion

        #region Link URL
        var hfURL = new HiddenField();
        var urlName = isDetaulLink ? "DetailLinkUrl" : "UpdateLinkUrl";
        hfURL.Value = isDetaulLink ? Model.DetailLinkUrl : Model.UpdateLinkUrl;
        Panel.Controls.Add(hfURL);
        #endregion
    }
    private ControlInfo GetControlInfo(string text)
    {
        try
        {
            if (!string.IsNullOrEmpty(text)) return JsonConvert.DeserializeObject<ControlInfo>(text);
        }
        catch (Exception)
        {

        }
        return new ControlInfo { Title = text };
    }
}

class ControlInfo
{
    public string Title { get; set; }
    public string Type { get; set; }
    public string DefaultValue { get; set; }
    public bool NewLine { get; set; }
    public string Enabled { get; set; }
    public string LeftOutStr { get; set; }
    public string RightOutStr { get; set; }
}