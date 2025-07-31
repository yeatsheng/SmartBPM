using System;

/// <summary>
/// SAP POG 採購單主檔資料模型 (對應 ZMMT0003 資料表)
/// </summary>
public class ZMMT0003
{
    public string GUID { get; set; }
    public string EBELN { get; set; }  // 採購單號
    public string ZVERSION { get; set; }  // 版本
    public string BSART { get; set; }  // 採購文件類型
    public string BATXT { get; set; }  // 採購文件類型說明
    public string BEDAT { get; set; }  // 採購日期
    public string LIFNR { get; set; }  // 供應商編號
    public string NAME_ORG1 { get; set; }  // 供應商名稱
    public string BUKRS { get; set; }  // 公司別
    public string EKORG { get; set; }  // 採購組織
    public string EKGRP { get; set; }  // 採購群組
    public string EKNAM { get; set; }  // 採購群組名稱
    public string WAERS { get; set; }  // 交易幣別
    public string ZTERM { get; set; }  // 付款條件
    public string VTEXT { get; set; }  // 付款條件說明
    public string ZTERM_MARK { get; set; }  // 付款條件備註
    public decimal? WKURS { get; set; }  // 匯率
    public decimal? NETWR { get; set; }  // 原幣未稅金額
    public decimal? ZTAX { get; set; }  // 稅額(原)
    public decimal? ZNETWRIT { get; set; }  // 原幣含稅金額
    public string INCO1 { get; set; }  // 貿易條件
    public string INCO2_L { get; set; }  // 貿易條件地點
    public string ZINCO_MARK { get; set; }  // 貿易條件備註
    public string ZWELS { get; set; }  // 付款方式
    public string ZWELS_DSC { get; set; }  // 付款方式說明
    public string Z_DATE { get; set; }  // 付款日期
    public string ZCHANGE_DES { get; set; }  // 變更說明
    public string ZOPINION { get; set; }  // 意見
    public string ERNAM { get; set; }  // 建立人員
    public string CRNAM { get; set; }  // 建立人員名稱
    public string CRDAT { get; set; }  // 建立日期
    public string CRTIM { get; set; }  // 建立時間

    // 額外欄位 (可能需要從其他表格 JOIN 取得)
    public string PROJECT_CODE { get; set; }  // 專案代碼
    public string TAX_TYPE { get; set; }  // 稅別
    public decimal? OTHER_EXCL_TAX { get; set; }  // 其他未稅(原)
    public decimal? OTHER_TAX { get; set; }  // 其他稅額(原)
    public decimal? TOTAL_INCL_TAX { get; set; }  // 原幣含稅總金額
    public string COLLECTION_METHOD { get; set; }  // 給收方式
    public string PAYMENT_TERMS_NOTE { get; set; }  // 付款條件備註
    public string PAYMENT_NOTE { get; set; }  // 付款備註
}


