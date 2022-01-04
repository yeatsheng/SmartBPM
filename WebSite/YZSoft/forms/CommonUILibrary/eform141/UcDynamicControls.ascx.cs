using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using XFormDesigner.Framework.Web.UI;

public partial class YZSoft_forms_CommonUILibrary_eform141_UcDynamicControls : BaseUserControl
{
    private const string BindDB = "TOPCO_BPM";
    private const string BindTable = "FRM141_D1";
    private Literal BRControl { get { return new Literal { Text = "<br/>&nbsp;&nbsp;&nbsp;&nbsp;" }; } }
    public UcDynamicControlModel model { get; set; }
    public string CoCode { get; set; }
    public bool ChkAccess { get; set; }
    public DynamicControlVisibleType VisibleType { get; set; }

    protected void Page_Load(object sender, EventArgs e)
    {
        var chk = new XCheckBox();
        chk.ID = string.Format("{0}_CheckBox_0", model.ItemID.Value);
        chk.Text = model.ItemName;
        chk.XDataBind = chk.GetBPMBindingString(BindDB, BindTable, "ItemResult");
        chk.Checked = model.ItemResult.HasValue ? model.ItemResult.Value : false;
        chk.Enabled = false;
        Panel.Controls.Add(chk);

        var itemTypes = model.ItemType.ToUpper().Split(',');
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
        var labelCount = Convert.ToInt32(model.LabelCount);

        #region LabelCount
        var hf = new XTextBox();
        hf.HiddenInput = true;
        hf.Text = model.LabelCount.ToString();
        hf.XDataBind = hf.GetBPMBindingString(BindDB, BindTable, "LabelCount");
        Panel.Controls.Add(hf);
        #endregion

        for (int i = 1; i <= labelCount; i++)
        {
            var descColName = string.Format("Label{0}Desc", i);
            var desc = Convert.ToString(model.GetType().GetProperty(descColName).GetValue(model, null));
            var labelInfo = GetControlInfo(desc);

            if (!string.IsNullOrEmpty(labelInfo.LeftOutStr))
            {
                var lblLeft = new Label();
                lblLeft.Text = labelInfo.LeftOutStr;
                Panel.Controls.Add(lblLeft);
            }

            #region Label{0}Desc
            var labelDesc = new XLabel();
            labelDesc.ID = string.Format("{0}_{1}", descColName, i);
            labelDesc.Text = desc;
            labelDesc.XDataBind = labelDesc.GetBPMBindingString(BindDB, BindTable, descColName);
            labelDesc.Text += string.IsNullOrEmpty(labelDesc.Text) ? string.Empty : ":";
            Panel.Controls.Add(labelDesc);
            #endregion

            #region Label{0}Value
            var labelValue = new XLabel();
            var valueColName = string.Format("Label{0}Value", i);
            labelValue.ID = string.Format("{0}_{1}", valueColName, i);
            labelValue.XDataBind = labelValue.GetBPMBindingString(BindDB, BindTable, valueColName);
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
        var count = Convert.ToInt32(model.GetType().GetProperty(countName).GetValue(model, null));
        var desc = Convert.ToString(model.GetType().GetProperty(descName).GetValue(model, null));
        var value = Convert.ToInt32(model.GetType().GetProperty(valueName).GetValue(model, null));

        #region SingleSelectCount{0}
        var hfCount = new XTextBox();
        hfCount.HiddenInput = true;
        hfCount.Text = count.ToString();
        hfCount.XDataBind = hfCount.GetBPMBindingString(BindDB, BindTable, countName);
        #endregion

        #region SingleSelectDesc{0}
        if (count > 0 && !string.IsNullOrEmpty(desc))
        {
            var label = new XLabel();
            label.Text = desc;
            label.XDataBind = label.GetBPMBindingString(BindDB, BindTable, descName);
            Panel.Controls.Add(label);
        }
        #endregion

        #region SelectValue{0}
        var rbl = new XRadioButtonList();
        rbl.RepeatDirection = RepeatDirection.Horizontal;
        rbl.CssClass = "s9lh14ls1";
        rbl.XDataBind = rbl.GetBPMBindingString(BindDB, BindTable, valueName);
        rbl.Enabled = false;
        #endregion

        for (int i = 0; i < count; i++)
        {
            var textName = string.Format("SingleSelect{0}Desc{1}", (i + 1), suffix);
            var text = Convert.ToString(model.GetType().GetProperty(textName).GetValue(model, null));
            rbl.Items.Add(new ListItem
            {
                Text = text,
                Value = i.ToString(),
                Selected = value == i,
            });

            #region SingleSelect{0}Desc{1}{0}
            var hfDesc = new XTextBox();
            hfDesc.HiddenInput = true;
            hfDesc.Text = text;
            hfDesc.XDataBind = hfDesc.GetBPMBindingString(BindDB, BindTable, textName);
            #endregion
        }

        Panel.Controls.Add(rbl);
    }
    private void AddTextBox(string typeName)
    {
        var suffix = typeName.Replace("TEXTBOX", "");
        if (!string.IsNullOrEmpty(suffix)) suffix = "_" + suffix;

        var countName = string.Format("InputCount{0}", suffix);
        var count = Convert.ToInt32(model.GetType().GetProperty(countName).GetValue(model, null));

        #region InputCount{0}
        var hfCount = new XTextBox();
        hfCount.HiddenInput = true;
        hfCount.Text = count.ToString();
        hfCount.XDataBind = hfCount.GetBPMBindingString(BindDB, BindTable, countName);
        Panel.Controls.Add(hfCount);
        #endregion

        for (int i = 0; i < count; i++)
        {
            var sizeName = string.Format("Input{0}Size{1}", (i + 1), suffix);
            var descName = string.Format("Input{0}Desc{1}", (i + 1), suffix);
            var valueName = string.Format("Input{0}Value{1}", (i + 1), suffix);
            var desc = Convert.ToString(model.GetType().GetProperty(descName).GetValue(model, null));
            var size = Convert.ToString(model.GetType().GetProperty(sizeName).GetValue(model, null));
            var tbInfo = GetControlInfo(desc);

            #region Input{0}Size{1}
            var hfSize = new XTextBox();
            hfSize.HiddenInput = true;
            hfSize.Text = size;
            hfSize.XDataBind = hfSize.GetBPMBindingString(BindDB, BindTable, sizeName);
            Panel.Controls.Add(hfSize);
            #endregion

            #region Input{0}Desc{1}
            var hfDesc = new XTextBox();
            hfDesc.HiddenInput = true;
            hfDesc.Text = desc;
            hfDesc.XDataBind = hfDesc.GetBPMBindingString(BindDB, BindTable, descName);
            Panel.Controls.Add(hfDesc);
            #endregion

            #region Input{0}Value{1}
            var tb = new XTextBox();
            tb.ID = string.Format("{0}_TextBox{1}_{2}", model.ItemID.Value, suffix, i);
            tb.Enabled = false;
            tb.TextMode = TextBoxMode.SingleLine;
            tb.XDataBind = tb.GetBPMBindingString(BindDB, BindTable, valueName);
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

            var lblDesc = new XLabel();
            lblDesc.Text = tbInfo.Title == "~" ? tbInfo.Title : tbInfo.Title + ":";

            if (tbInfo.NewLine) Panel.Controls.Add(BRControl);

            Panel.Controls.Add(lblDesc);
            Panel.Controls.Add(tb);
        }
    }
    private void AddUserControl()
    {
        #region UserControlCount
        var hfCount = new XTextBox();
        hfCount.HiddenInput = true;
        hfCount.Text = model.UserControlCount.ToString();
        hfCount.XDataBind = hfCount.GetBPMBindingString(BindDB, BindTable, "UserControlCount");
        Panel.Controls.Add(hfCount);
        #endregion

        for (int i = 1; i <= model.UserControlCount; i++)
        {

            var descName = string.Format("UserControl{0}Desc", i);
            var desc = Convert.ToString(model.GetType().GetProperty(descName).GetValue(model, null));
            var info = GetControlInfo(desc);

            if (info.NewLine) Panel.Controls.Add(BRControl);

            #region UserControl{0}Desc
            var lbl = new XLabel();
            lbl.XDataBind = lbl.GetBPMBindingString(BindDB, BindTable, descName);
            lbl.ID = "lblTitle_" + i;
            lbl.Text = info.Title + ":";
            Panel.Controls.Add(lbl);
            #endregion

            #region UserControl{0}Type
            var typeName = string.Format("UserControl{0}Type", i);
            var type = Convert.ToString(model.GetType().GetProperty(typeName).GetValue(model, null));
            var hfType = new XTextBox();
            hfType.HiddenInput = true;
            hfType.Text = type;
            hfType.XDataBind = hfType.GetBPMBindingString(BindDB, BindTable, typeName);
            Panel.Controls.Add(hfType);
            #endregion

            #region UserControl{0}Value、UserControl{0}Text
            if (type == "ucSelectEmp_Frm141")
            {
                var uc = LoadControl("../UcSelectEmp.ascx") as YZSoft_forms_CommonUILibrary_UcSelectEmp;
                var valueName = string.Format("UserControl{0}Value", i);
                var textName = string.Format("UserControl{0}Text", i);
                uc.ID = string.Format("{0}_ucSelectEmp_Frm141_{1}", model.ItemID, i);
                uc.XDataBindText = lbl.GetBPMBindingString(BindDB, BindTable, textName);
                uc.XDataBindValue = lbl.GetBPMBindingString(BindDB, BindTable, valueName);
                Panel.Controls.Add(uc);
            }
            #endregion
        }
    }
    private void AddLink()
    {
        var isDetaulLink = !string.IsNullOrEmpty(model.DetailLinkUrl);
        var link = new XHyperLink();
        link.ID = isDetaulLink ? "DetailLink" : "UpdateLink";
        link.Text = isDetaulLink ? model.DetailLinkDesc : model.UpdateLinkDesc;
        link.Style.Add("color", "blue");
        Panel.Controls.Add(link);

        #region Link Desc
        var hfDesc = new XTextBox();
        var descName = isDetaulLink ? "DetailLinkDesc" : "UpdateLinkDesc";
        hfDesc.HiddenInput = true;
        hfDesc.Text = link.Text;
        hfDesc.XDataBind = hfDesc.GetBPMBindingString(BindDB, BindTable, descName);
        Panel.Controls.Add(hfDesc);
        #endregion

        #region Link URL
        var hfURL = new XTextBox();
        var urlName = isDetaulLink ? "DetailLinkUrl" : "UpdateLinkUrl";
        hfURL.HiddenInput = true;
        hfURL.Text = isDetaulLink ? model.DetailLinkUrl : model.UpdateLinkUrl;
        hfURL.XDataBind = hfURL.GetBPMBindingString(BindDB, BindTable, urlName);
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