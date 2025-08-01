using System;
using System.Collections.Generic;
using System.Data;
using System.Globalization;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Topco.DAL.Services.DB;

public partial class YZSoft_forms_CommonUILibrary_sapPOG_MasterView : BaseUserControl
{
    private readonly ERPService _erpSrv;
    private readonly SAPPOGService _frmmSrv;
    private readonly IDbService _dbSrv;

    public string CoCode { get; set; }
    public string FormInstID { get; set; }
    public string DocType { get; set; }
    public string TaskID { get; set; }

    public YZSoft_forms_CommonUILibrary_sapPOG_MasterView()
    {
        _erpSrv = new ERPService(LoginUser.Language);
        _dbSrv = new DbService();
        _frmmSrv = new SAPPOGService();
    }

    protected void Page_Load(object sender, EventArgs e)
    {

    }

    public override void DataBind()
    {
        BindMasterData();
        BindDetailData();
    }

    private void BindMasterData()
    {
        var masterData = _frmmSrv.GetMasterData(CoCode, DocType, FormInstID, TaskID);

        this.SetCtrlValue(masterData);

        // 設定採購文件類型顯示
        //string bsartValue = GetPropertyValue(masterData.GetType(), masterData, "BSART");
        //string batxtValue = GetPropertyValue(masterData.GetType(), masterData, "BATXT");
        //if (!string.IsNullOrEmpty(bsartValue))
        //{
        //    lblBSART.Text = string.Format("{0} / {1}", bsartValue, batxtValue);
        //}

        // 設定供應商顯示 - 偵錯版本
        string lifnrValue = GetPropertyValue(masterData.GetType(), masterData, "LIFNR");
        string nameOrg1Value = GetPropertyValue(masterData.GetType(), masterData, "NAME_ORG1");
        
        if (!string.IsNullOrEmpty(nameOrg1Value))
        {
            lblLIFNR.Text = nameOrg1Value;
        }
        else if (!string.IsNullOrEmpty(lifnrValue))
        {
            lblLIFNR.Text = string.Format("供應商編號: {0}", lifnrValue);
        }
        else
        {
            lblLIFNR.Text = "無供應商資料";
        }

        // 設定採購經辦顯示
        string ernamValue = GetPropertyValue(masterData.GetType(), masterData, "ERNAM");
        if (!string.IsNullOrEmpty(ernamValue))
        {
            lblEKORG.Text = ernamValue;
        }

        // 設定採購群組顯示
        string ekgrpValue = GetPropertyValue(masterData.GetType(), masterData, "EKGRP");
        string eknamValue = GetPropertyValue(masterData.GetType(), masterData, "EKNAM");
        if (!string.IsNullOrEmpty(ekgrpValue))
        {
            lblEKGRP.Text = string.Format("{0} / {1}", ekgrpValue, eknamValue);
        }

        // 取得交易幣別（在方法開始處宣告，供後續金額顯示使用）
        string waersValue = GetPropertyValue(masterData.GetType(), masterData, "WAERS");
        
        // 設定驗收單號顯示（使用採購單號）
        string receiptNumber = GetPropertyValue(masterData.GetType(), masterData, "EBELN");
        if (!string.IsNullOrEmpty(receiptNumber))
        {
            lblWAERS.Text = receiptNumber;
        }

        // 設定採購單號顯示
        string ebelNumber = GetPropertyValue(masterData.GetType(), masterData, "EBELN");
        if (!string.IsNullOrEmpty(ebelNumber))
        {
            Label1.Text = ebelNumber;
        }
        
        // 設定交易幣別顯示（金額區塊）
        if (!string.IsNullOrEmpty(waersValue))
        {
            lblWAERS_AMOUNT.Text = waersValue;
        }

        // 設定付款條件顯示
        string ztermValue = GetPropertyValue(masterData.GetType(), masterData, "ZTERM");
        string vtextValue = GetPropertyValue(masterData.GetType(), masterData, "VTEXT");
        if (!string.IsNullOrEmpty(ztermValue))
        {
            lblZTERM.Text = string.Format("{0} / {1}", ztermValue, vtextValue);
            string ztermMarkValue = GetPropertyValue(masterData.GetType(), masterData, "ZTERM_MARK");
            if (!string.IsNullOrEmpty(ztermMarkValue))
            {
                lblPAYMENT_TERMS_NOTE.Text = ztermMarkValue;
            }
        }

        // 設定付款方式顯示
        string zwelsValue = GetPropertyValue(masterData.GetType(), masterData, "ZWELS");
        string zwelsDscValue = GetPropertyValue(masterData.GetType(), masterData, "ZWELS_DSC");
        if (!string.IsNullOrEmpty(zwelsValue))
        {
            lblZWELS.Text = string.Format("{0} / {1}", zwelsValue, zwelsDscValue);
        }

        // 設定貿易條件顯示
        string inco1Value = GetPropertyValue(masterData.GetType(), masterData, "INCO1");
        if (!string.IsNullOrEmpty(inco1Value))
        {
            lblINCO1.Text = inco1Value;
        }
        string inco2LValue = GetPropertyValue(masterData.GetType(), masterData, "INCO2_L");
        if (!string.IsNullOrEmpty(inco2LValue))
        {
            lblINCO2_L.Text = inco2LValue;
        }

        // 格式化金額顯示 - 不顯示小數點
        var netwr = GetDecimalPropertyValue(masterData.GetType(), masterData, "NETWR");
        if (netwr.HasValue)
        {
            lblNETWR.Text = string.Format("{0} {1}", waersValue, netwr.Value.ToString("N0"));
        }

        var ztax = GetDecimalPropertyValue(masterData.GetType(), masterData, "ZTAX");
        if (ztax.HasValue)
        {
            lblZ_TAX.Text = string.Format("{0} {1}", waersValue, ztax.Value.ToString("N0"));
        }

        var znetwrit = GetDecimalPropertyValue(masterData.GetType(), masterData, "ZNETWRIT");
        if (znetwrit.HasValue)
        {
            lblZ_NETWR.Text = string.Format("{0} {1}", waersValue, znetwrit.Value.ToString("N0"));
        }

        // 格式化匯率顯示 - 不顯示小數位
        var wkurs = GetDecimalPropertyValue(masterData.GetType(), masterData, "WKURS");
        if (wkurs.HasValue)
        {
            lblWKURS.Text = wkurs.Value.ToString("N0");
        }

        //// 格式化日期顯示 - 使用內聯方式避免變數作用域問題
        //var bedat = GetDateTimePropertyValue(masterData.GetType(), masterData, "BEDAT");
        //if (bedat.HasValue)
        //    lblBEDAT.Text = bedat.Value.ToString("yyyy/MM/dd").FormatDateDisplay();

        // 格式化日期顯示 yyyy/MM/dd
        string zDateValue = GetPropertyValue(masterData.GetType(), masterData, "Z_DATE");
        if (!string.IsNullOrEmpty(zDateValue))
        {
            DateTime zDate;
            if (zDateValue.Length == 8 && DateTime.TryParseExact(zDateValue, "yyyyMMdd", null, System.Globalization.DateTimeStyles.None, out zDate))
            {
                lblZ_DATE.Text = zDate.ToString("yyyy/MM/dd");
            }
            else if (DateTime.TryParse(zDateValue, out zDate))
            {
                lblZ_DATE.Text = zDate.ToString("yyyy/MM/dd");
            }
            else
            {
                lblZ_DATE.Text = zDateValue;
            }
        }

        string bedatValue = GetPropertyValue(masterData.GetType(), masterData, "BEDAT");
        if (!string.IsNullOrEmpty(bedatValue))
        {
            DateTime bedat;
            if (bedatValue.Length == 8 && DateTime.TryParseExact(bedatValue, "yyyyMMdd", null, System.Globalization.DateTimeStyles.None, out bedat))
            {
                lblBEDAT.Text = bedat.ToString("yyyy/MM/dd");
            }
            else if (DateTime.TryParse(bedatValue, out bedat))
            {
                lblBEDAT.Text = bedat.ToString("yyyy/MM/dd");
            }
            else
            {
                lblBEDAT.Text = bedatValue;
            }
        }

        // lblCRDAT 控制項不存在，暫時註解
        // string crdatValue = GetPropertyValue(masterData.GetType(), masterData, "CRDAT");
        // if (!string.IsNullOrEmpty(crdatValue))
        // {
        //     DateTime crdat;
        //     if (DateTime.TryParse(crdatValue, out crdat))
        //     {
        //         lblCRDAT.Text = crdat.ToString("yyyy/MM/dd");
        //     }
        //     else
        //     {
        //         lblCRDAT.Text = crdatValue;
        //     }
        // }

        // 設定專案代碼 - 使用內聯方式避免變數作用域問題
        if (!string.IsNullOrEmpty(GetPropertyValue(masterData.GetType(), masterData, "PROJECT_CODE")))
            lblPROJECT_CODE.Text = GetPropertyValue(masterData.GetType(), masterData, "PROJECT_CODE");

        // 設定稅別 - 從明細資料取得第一筆的 MWSKZ
        try
        {
            var sapPOGService = new SAPPOGService();
            var detailList = sapPOGService.GetDetailData(CoCode, DocType, FormInstID, TaskID);
            if (detailList != null && detailList.Count > 0)
            {
                string mwskzValue = GetPropertyValue(detailList[0].GetType(), detailList[0], "MWSKZ");
                if (!string.IsNullOrEmpty(mwskzValue))
                {
                    lblTAX_TYPE.Text = mwskzValue;
                }
            }
        }
        catch
        {
            // 如果取得明細資料失敗，不顯示稅別
        }

        //// 設定其他金額欄位 - 使用反射方式避免屬性不存在的問題
        //var otherExclTax = GetDecimalPropertyValue(masterData.GetType(), masterData, "OTHER_EXCL_TAX");
        //if (otherExclTax.HasValue)
        //{
        //    lblOTHER_EXCL_TAX.Text = string.Format("{0} {1}", waersValue, otherExclTax.Value.FormatDecimal(_erpSrv.GetDecimalPoint(waersValue)));
        //}

        //var otherTax = GetDecimalPropertyValue(masterData.GetType(), masterData, "OTHER_TAX");
        //if (otherTax.HasValue)
        //{
        //    lblOTHER_TAX.Text = string.Format("{0} {1}", waersValue, otherTax.Value.FormatDecimal(_erpSrv.GetDecimalPoint(waersValue)));
        //}

        var totalInclTax = GetDecimalPropertyValue(masterData.GetType(), masterData, "TOTAL_INCL_TAX");
        if (totalInclTax.HasValue)
        {
            lblTOTAL_INCL_TAX.Text = string.Format("{0} {1}", waersValue, totalInclTax.Value.FormatDecimal(_erpSrv.GetDecimalPoint(waersValue)));
        }

        // 設定給收方式 - 使用內聯方式避免變數作用域問題
        if (!string.IsNullOrEmpty(GetPropertyValue(masterData.GetType(), masterData, "COLLECTION_METHOD")))
        {
            lblCOLLECTION_METHOD.Text = GetPropertyValue(masterData.GetType(), masterData, "COLLECTION_METHOD");
        }

        // 設定付款備註 - 使用內聯方式避免變數作用域問題
        if (!string.IsNullOrEmpty(GetPropertyValue(masterData.GetType(), masterData, "PAYMENT_NOTE")))
        {
            lblPAYMENT_NOTE.Text = GetPropertyValue(masterData.GetType(), masterData, "PAYMENT_NOTE");
        }
    }

    private void BindDetailData()
    {
        try
        {
            System.Diagnostics.Debug.WriteLine("BindDetailData Start");
            System.Diagnostics.Debug.WriteLine("CoCode: " + CoCode);
            System.Diagnostics.Debug.WriteLine("DocType: " + DocType);
            System.Diagnostics.Debug.WriteLine("FormInstID: " + FormInstID);
            System.Diagnostics.Debug.WriteLine("TaskID: " + TaskID);
            
            var sapPOGService = new SAPPOGService();
            var detailList = sapPOGService.GetDetailData(CoCode, DocType, FormInstID, TaskID);
            
            System.Diagnostics.Debug.WriteLine("Detail Count: " + (detailList != null ? detailList.Count : 0));
            
            if (detailList != null && detailList.Count > 0)
            {
                rptDetail.DataSource = detailList;
                rptDetail.DataBind();
                System.Diagnostics.Debug.WriteLine("Detail Data Bound Successfully");
            }
            else
            {
                rptDetail.DataSource = new List<ZMMT0003A>();
                rptDetail.DataBind();
                System.Diagnostics.Debug.WriteLine("No Detail Data, Bound Empty List");
            }
        }
        catch (Exception ex)
        {
            // 記錄錯誤但不中斷頁面載入
            System.Diagnostics.Debug.WriteLine("BindDetailData Error: " + ex.Message);
            System.Diagnostics.Debug.WriteLine("StackTrace: " + ex.StackTrace);
            rptDetail.DataSource = new List<ZMMT0003A>();
            rptDetail.DataBind();
        }
    }

    protected void rptDetail_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        var rowData = e.Item.DataItem as ZMMT0003A;
        if (rowData == null) return;

        SetLabelValue(e.Item, "lblEBELP", GetPropertyValue(rowData.GetType(), rowData, "EBELP"));
        SetLabelValue(e.Item, "lblMATNR", GetPropertyValue(rowData.GetType(), rowData, "MATNR"));
        SetLabelValue(e.Item, "lblTXZ01", GetPropertyValue(rowData.GetType(), rowData, "TXZ01"));
        SetLabelValue(e.Item, "lblTEXT03", GetPropertyValue(rowData.GetType(), rowData, "TEXT03"));
        SetLabelValue(e.Item, "lblMEINS4", GetPropertyValue(rowData.GetType(), rowData, "MEINS"));
        SetLabelValue(e.Item, "lblREF_PRICE", GetPropertyValue(rowData.GetType(), rowData, "SUPPLIER_REF"));
        SetLabelValue(e.Item, "lblEBELN", GetPropertyValue(rowData.GetType(), rowData, "BANFN"));

        SetDecimalValue(e.Item, rowData, "lblMENGE", "MENGE", 2);
        SetDecimalValue(e.Item, rowData, "lblNETPR", "NETPR", 0);  // 金額不顯示小數點
        SetDecimalValue(e.Item, rowData, "lblTOTAL_PRICE", "ZAMOUNT", 0);  // 金額不顯示小數點
        SetDecimalValue(e.Item, rowData, "lblMENGE_GR", "MENGE_GR", 2);
        string eeindValue = GetPropertyValue(rowData.GetType(), rowData, "EEIND");
        if (!string.IsNullOrEmpty(eeindValue))
        {
            DateTime eeindDate;
            if (eeindValue.Length == 8 && DateTime.TryParseExact(eeindValue, "yyyyMMdd", null, System.Globalization.DateTimeStyles.None, out eeindDate))
            {
                SetLabelValue(e.Item, "lblEEIND", eeindDate.ToString("yyyy/MM/dd"));
            }
            else if (DateTime.TryParse(eeindValue, out eeindDate))
            {
                SetLabelValue(e.Item, "lblEEIND", eeindDate.ToString("yyyy/MM/dd"));
            }
            else
            {
                SetLabelValue(e.Item, "lblEEIND", eeindValue);
            }
        }
        else
        {
            SetLabelValue(e.Item, "lblEEIND", "");
        }
    }

    /// <summary>
    /// 設定 Label 控制項的值，避免命名衝突
    /// </summary>
    private void SetLabelValue(RepeaterItem item, string controlId, string value)
    {
        var control = item.FindControl(controlId) as Label;
        if (control != null)
        {
            control.Text = value ?? "";
        }
    }

    /// <summary>
    /// 設定 Label 控制項的數值，避免命名衝突
    /// </summary>
    private void SetDecimalValue(RepeaterItem item, object rowData, string controlId, string propertyName, int decimalPlaces)
    {
        var control = item.FindControl(controlId) as Label;
        if (control != null)
        {
            var decimalValue = GetDecimalPropertyValue(rowData.GetType(), rowData, propertyName);
            if (decimalValue.HasValue)
            {
                control.Text = decimalValue.Value.FormatDecimal(decimalPlaces);
            }
        }
    }

    /// <summary>
    /// 設定 Label 控制項的日期值，避免命名衝突
    /// </summary>
    private void SetDateValue(RepeaterItem item, object rowData, string controlId, string propertyName)
    {
        var control = item.FindControl(controlId) as Label;
        if (control != null)
        {
            var dateValue = GetDateTimePropertyValue(rowData.GetType(), rowData, propertyName);
            if (dateValue.HasValue)
            {
                control.Text = dateValue.Value.ToString("yyyy/MM/dd");
            }
        }
    }

    /// <summary>
    /// 使用反射方式取得屬性值，避免類別可見性問題
    /// </summary>
    private string GetPropertyValue(Type dataType, object dataObject, string propertyName)
    {
        try
        {
            var propertyInfo = dataType.GetProperty(propertyName);
            if (propertyInfo != null)
            {
                var value = propertyInfo.GetValue(dataObject, null);
                return value != null ? value.ToString() : "";
            }
        }
        catch
        {
            // 如果反射失敗，返回空字串
        }
        return "";
    }

    /// <summary>
    /// 使用反射方式取得 decimal 類型屬性值
    /// </summary>
    private decimal? GetDecimalPropertyValue(Type dataType, object dataObject, string propertyName)
    {
        try
        {
            var propertyInfo = dataType.GetProperty(propertyName);
            if (propertyInfo != null)
            {
                var value = propertyInfo.GetValue(dataObject, null);
                if (value is decimal)
                {
                    return (decimal)value;
                }
                else if (value is decimal?)
                {
                    return (decimal?)value;
                }
            }
        }
        catch
        {
            // 如果反射失敗，返回 null
        }
        return null;
    }

    /// <summary>
    /// 使用反射方式取得 DateTime 類型屬性值
    /// </summary>
    private DateTime? GetDateTimePropertyValue(Type dataType, object dataObject, string propertyName)
    {
        try
        {
            var propertyInfo = dataType.GetProperty(propertyName);
            if (propertyInfo != null)
            {
                var value = propertyInfo.GetValue(dataObject, null);
                if (value is DateTime)
                {
                    return (DateTime)value;
                }
                else if (value is DateTime?)
                {
                    return (DateTime?)value;
                }
            }
        }
        catch
        {
            // 如果反射失敗，返回 null
        }
        return null;
    }
}
