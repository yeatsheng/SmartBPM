<%@ WebHandler Language="C#" Class="eForm012" %>

using System;
using System.Data;
using System.Web;
using System.Web.UI;
using Topco.DAL.Services.DB;
using System.Collections.Generic;
using Newtonsoft.Json;
using Topco.DAL.Services.Encrypt;
using System.Linq;
using System.Text;
using System.IO;
using Topco.DAL;
using Topco.Utility.Services;
using Topco.WebUserControls.AutoComplete;


public class eForm012 : YZServiceHandler
{

    private readonly IDbService _dbSrv;
    private readonly IEncryptService _encryptSrv;
    private readonly IConfigService _configSrv;
    private readonly IBPMClientService _bpmClientSrv;
    private readonly ILogService _logSrv;
    private readonly IMsgService _msgSrv;
    private readonly FRM012Service _frmSrv;
    private readonly ProcessService _processSrv;

    public eForm012()
    {
        _dbSrv = new DbService();
        _encryptSrv = new EncryptService();
        _configSrv = new ConfigService();
        _bpmClientSrv = new BPMClientService();
        _logSrv = new LogService();
        _msgSrv = new MsgService();
        _frmSrv = new FRM012Service(_dbSrv);
        _processSrv = new ProcessService();
    }

    public object DoTransaction(HttpContext context)//控制流程，另一檔案FRM012DestinationUser裡控制
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form012Data>(); //Form012Data強行別的class去接，formData可以接到全部的資料，表、名稱、欄位
        var result = new FRM012DestinationUser(); //關卡相關
        var bpStation = GetBPstation(); //GetBPstation會告訴你當前再哪關卡
        result.BpStation = bpStation;
        //result.HasReceiver = formData.FRM012.HasReceiver;

        switch (bpStation)
        {
            //case "H":
            //case "A":
            //case "J":
            //case "K":
            //case "B":
            //case "F":
            //case "G":
            //case "I":
            //case "Finish":
            //    break;
            //default:
            //    //result.MisAdminBpRoleId = _frmSrv.GetMisAdminBpRoleId(formData);
            //    //result.DestinationUserH = _frmSrv.GetAllUsersInStationH(formData);
            //    //result.DestinationUserA = _frmSrv.GetAllUsersInStationA(formData);
            //    break;
        }

        return result;
    }

    //049範例
    public object GetAcEmp(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cocode = yz.GetString("CoCode");

        var uc = new UserControl();
        var ucAtcSelectEmp = uc.LoadControl("~/YZSoft/forms/CommonUILibrary/eform012/UcAtcSelectEmp.ascx");//載入對應的控件
        var ucType = ucAtcSelectEmp.GetType();//取得對應控件的型態
        var html = string.Empty;

        ucType.GetProperty("CoCode").SetValue(ucAtcSelectEmp, cocode, null);//設定控件的屬性
        ucAtcSelectEmp.DataBind();//控件綁定

        using (var myTextWriter = new StringWriter(new StringBuilder()))
        using (var myWriter = new HtmlTextWriter(myTextWriter))
        {
            ucAtcSelectEmp.RenderControl(myWriter);//輸出控件html格式
            html = myTextWriter.ToString();
        }

        return html;
    }




    class ApplyTypeContentResult : Result
    {
        public string attacklistvisible { get; set; }
        public string coSignuservisible { get; set; }
        public string fileuploadvisible { get; set; }
        public string bproleid { get; set; }
        public string bpchainid { get; set; }
        public string remark { get; set; }
        public string content { get; set; }
    }

    class BPRoleUserResult : Result
    {
        public string roleNo { get; set; }
    }

    class ApplyTypeValueResult : Result
    {
        public string attacklistvisible { get; set; }
        public string coSignuservisible { get; set; }
        public string fileuploadvisible { get; set; }
        public string bproleid { get; set; }
        public string bpchainid { get; set; }
        public string content { get; set; }
        public string notetitlekey { get; set; }
        public List<ApplyTypeValue> applytypevalues { get; set; }
    }

    public class ApplyTypeContent
    {
        public int Row_Idx { get; set; }
        public string EditStation { get; set; }
        public string InvisibleStation { get; set; }
        public List<ApplyTypeContentCell> Cell { get; set; }

        public bool IsRequired()
        {
            foreach (ApplyTypeContentCell cell in Cell)
            {
                if (cell.IsHeader.Equals("N"))
                {
                    return cell.IsRequired();
                }
            }

            return false;
        }
    }

    public class ApplyTypeContentCell
    {
        public int Cell_Idx { get; set; }
        public string IsHeader { get; set; }
        public string HasSpan { get; set; }
        public string ColSpan { get; set; }
        public List<ApplyTypeContentControl> Control { get; set; }


        public bool IsRequired()
        {
            foreach (ApplyTypeContentControl control in Control)
            {
                return (!string.IsNullOrEmpty(control.Required) && control.Required.Equals("Y"));
            }

            return false;
        }
    }

    public class ApplyTypeContentControl
    {
        public int Idx { get; set; }
        public string KeyName { get; set; }
        public string TagName { get; set; }
        public string HasTab { get; set; }
        public int TabTime { get; set; }
        public string Enabled { get; set; }
        public string Required { get; set; }
        public string TitleKey { get; set; }

        //CalendarPicker Properties
        public string Date { get; set; }

        //Label, TextBox, CheckBox Properties
        public string Text { get; set; }

        //TextBox Properties
        public int Rows { get; set; }
        public string HasTip { get; set; }
        public string Tip { get; set; }

        //RadioButton Properties
        public string IsCheck { get; set; }

        //DropDownList
        public string SelectedValue { get; set; }

        //RadioButton, DropDownList Properties
        public List<ApplyTypeContentListItem> ListItem { get; set; }
    }

    public class ApplyTypeContentListItem
    {
        public string OptionName { get; set; }
        public string OptionValue { get; set; }
        public string IsCheck { get; set; }
        public string TitleKey { get; set; }
    }

    public class ApplyTypeValue
    {
        public int Row_Idx { get; set; }
        public int Cell_Idx { get; set; }
        public int Idx { get; set; }
        public string TagName { get; set; }
        public string Required { get; set; }
        public string KeyName { get; set; }
        public string Value { get; set; }
        public string HeaderName { get; set; }
        public string EditStation { get; set; }
        public string InvisibleStation { get; set; }

    }
}

