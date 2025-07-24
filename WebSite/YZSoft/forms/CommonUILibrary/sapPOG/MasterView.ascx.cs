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
        //BindMasterData();
        //BindDetailData();
    }

    private void BindMasterData()
    {
        var masterData = _frmmSrv.GetMasterData(CoCode, DocType, FormInstID);

        //this.SetCtrlValue(masterData);

        //// 設定採購文件類型顯示
        //if (!string.IsNullOrEmpty(masterData.BSART))
        //{
        //    lblBSART.Text = string.Format("{0} / {1}", masterData.BSART, masterData.BATXT);
        //}

        //// 設定供應商顯示
        //if (!string.IsNullOrEmpty(masterData.LIFNR))
        //{
        //    lblLIFNR.Text = string.Format("{0} / {1}", masterData.LIFNR, masterData.NAME_ORG1);
        //}

        //// 設定採購群組顯示
        //if (!string.IsNullOrEmpty(masterData.EKGRP))
        //{
        //    lblEKGRP.Text = string.Format("{0} / {1}", masterData.EKGRP, masterData.EKNAM);
        //}

        //// 設定付款條件顯示
        //if (!string.IsNullOrEmpty(masterData.ZTERM))
        //{
        //    lblZTERM.Text = string.Format("{0} / {1}", masterData.ZTERM, masterData.VTEXT);
        //    if (!string.IsNullOrEmpty(masterData.Z_TERM_NOTE))
        //    {
        //        lblZTERM.Text += string.Format(" / {0}", masterData.Z_TERM_NOTE);
        //    }
        //}

        //// 設定付款方式顯示
        //if (!string.IsNullOrEmpty(masterData.ZWELS))
        //{
        //    lblZWELS.Text = string.Format("{0} / {1}", masterData.ZWELS, masterData.TEXT1);
        //}

        //// 格式化金額顯示
        //if (masterData.NETWR.HasValue)
        //{
        //    lblNETWR.Text = string.Format("{0} {1}", masterData.WAERS, masterData.NETWR.Value.FormatDecimal(_erpSrv.GetDecimalPoint(masterData.WAERS)));
        //}

        //if (masterData.Z_TAX.HasValue)
        //{
        //    lblZ_TAX.Text = string.Format("{0} {1}", masterData.WAERS, masterData.Z_TAX.Value.FormatDecimal(_erpSrv.GetDecimalPoint(masterData.WAERS)));
        //}

        //if (masterData.Z_NETWR.HasValue)
        //{
        //    lblZ_NETWR.Text = string.Format("{0} {1}", masterData.WAERS, masterData.Z_NETWR.Value.FormatDecimal(_erpSrv.GetDecimalPoint(masterData.WAERS)));
        //}

        //// 格式化匯率顯示
        //if (masterData.WKURS.HasValue)
        //{
        //    //lblWKURS.Text = masterData.WKURS.Value.FormatDecimal(_erpSrv.GetDecimalPoint(masterData.WAERS));
        //}

        // 格式化日期顯示
        //lblBEDAT.Text = masterData.BEDAT.FormatDateDisplay();
        //lblZ_DATE.Text = masterData.Z_DATE.FormatDateDisplay();
    }

    private void BindDetailData()
    {
        var sql = @"
            SELECT EBELN, EBELP, TXZ01, TEXT03, MENGE, MEINS, EEIND, NETPR, 
                   MATKL, WGBEZ, KOSTL, SAKTO, MWSKZ, TEXT1 as TAX_TEXT1, 
                   AFNAM, MENGE_GR
            FROM sapPOG_Detail 
            WHERE COCODE = :cocode AND FormInstID = :forminstid
            ORDER BY EBELP ASC
        ";

        var sqlParams = new
        {
            cocode = CoCode,
            forminstid = FormInstID,
        };

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.TPDBConnString, CoCode))
        {
            rptDetail.DataSource = ee.Query<SAPPOGDetailModel>(sql, sqlParams);
            rptDetail.DataBind();
        }
    }

    protected void rptDetail_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        var rowData = e.Item.DataItem as SAPPOGDetailModel;

        if (rowData == null) return;

        // 格式化物料群組顯示
        if (!string.IsNullOrEmpty(rowData.MATKL))
        {
            var lblMATKL = e.Item.FindControl("lblMATKL") as Label;
            if (lblMATKL != null)
            {
                lblMATKL.Text = string.Format("{0} / {1}", rowData.MATKL, rowData.WGBEZ);
            }
        }

        // 格式化稅碼顯示
        if (!string.IsNullOrEmpty(rowData.MWSKZ))
        {
            //var lblMWSKZ = e.Item.FindControl("lblMWSKZ") as Label;
            //if (lblMWSKZ != null)
            //{
            //    lblMWSKZ.Text = string.Format("{0} / {1}", rowData.MWSKZ, rowData.TAX_TEXT1);
            //}
        }

        // 格式化數量顯示
        //var lblMENGE = e.Item.FindControl("lblMENGE") as Label;
        //if (lblMENGE != null && rowData.MENGE.HasValue)
        //{
        //    lblMENGE.Text = rowData.MENGE.Value.FormatDecimal(2);
        //}

        // 格式化單價顯示
        //var lblNETPR = e.Item.FindControl("lblNETPR") as Label;
        //if (lblNETPR != null && rowData.NETPR.HasValue)
        //{
        //    lblNETPR.Text = rowData.NETPR.Value.FormatDecimal(_erpSrv.GetDecimalPoint(lblWAERS.Text));
        //}

        // 格式化交貨日期顯示
        //var lblEEIND = e.Item.FindControl("lblEEIND") as Label;
        //if (lblEEIND != null)
        //{
        //    lblEEIND.Text = rowData.EEIND.FormatDateDisplay();
        //}

        // 格式化已採數量顯示
        //var lblMENGE_GR = e.Item.FindControl("lblMENGE_GR") as Label;
        //if (lblMENGE_GR != null && rowData.MENGE_GR.HasValue)
        //{
        //    lblMENGE_GR.Text = rowData.MENGE_GR.Value.FormatDecimal(2);
        //}

       // e.Item.SetCtrlValue(rowData);
    }
}

// 資料模型類別
public class SAPPOGMasterModel
{
    public string BUKRS { get; set; }
    public string EBELN { get; set; }
    public string ZVERSION { get; set; }
    public string BSART { get; set; }
    public string BATXT { get; set; }
    public DateTime? BEDAT { get; set; }
    public string LIFNR { get; set; }
    public string NAME_ORG1 { get; set; }
    public string EKORG { get; set; }
    public string EKGRP { get; set; }
    public string EKNAM { get; set; }
    public string WAERS { get; set; }
    public string ZTERM { get; set; }
    public string VTEXT { get; set; }
    public string Z_TERM_NOTE { get; set; }
    public decimal? WKURS { get; set; }
    public decimal? NETWR { get; set; }
    public decimal? Z_TAX { get; set; }
    public decimal? Z_NETWR { get; set; }
    public string INCO1 { get; set; }
    public string INCO2_L { get; set; }
    public string ZWELS { get; set; }
    public string TEXT1 { get; set; }
    public DateTime? Z_DATE { get; set; }
    public string CHANGDSC { get; set; }
    public string TEXT02 { get; set; }
}

public class SAPPOGDetailModel
{
    public string EBELN { get; set; }
    public string EBELP { get; set; }
    public string TXZ01 { get; set; }
    public string TEXT03 { get; set; }
    public decimal? MENGE { get; set; }
    public string MEINS { get; set; }
    public DateTime? EEIND { get; set; }
    public decimal? NETPR { get; set; }
    public string MATKL { get; set; }
    public string WGBEZ { get; set; }
    public string KOSTL { get; set; }
    public string SAKTO { get; set; }
    public string MWSKZ { get; set; }
    public string TAX_TEXT1 { get; set; }
    public string AFNAM { get; set; }
    public decimal? MENGE_GR { get; set; }
    public string TrClass { get; set; }
}

// Service 類別 (暫時的佔位符，實際需要根據專案架構調整)
public class SAPPOGService
{
    public SAPPOGMasterModel GetMasterData(string coCode, string docType, string formInstID)
    {
        // 實際實作需要從資料庫取得 sapPOG 主檔資料
        // 這裡先回傳空物件作為佔位符
        //return new SAPPOGMasterModel();
        return null;
    }
}
