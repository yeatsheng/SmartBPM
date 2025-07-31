using System;

/// <summary>
/// SAP POG 採購單明細資料模型 - 對應 ZMMT0003A 表格
/// 包含資料庫欄位及額外的 UI 顯示屬性
/// </summary>
public class ZMMT0003A
{
    // === 資料庫欄位 ===
    public string GUID { get; set; }  // GUID
    public string EBELN { get; set; }  // 採購單號
    public string EBELP { get; set; }  // 採購單項次
    public string ZVERSION { get; set; }  // 版本
    public string BANFN { get; set; }  // 請購單號
    public string BNFPO { get; set; }  // 請購單項次
    public string BEDNR { get; set; }  // 需求編號
    public string LOEKZ { get; set; }  // 刪除指示
    public string KNTTP { get; set; }  // 科目分類
    public string TXZ01 { get; set; }  // 品名規格
    public string ZSPEC { get; set; }  // 規格說明
    public decimal? MENGE { get; set; }  // 數量
    public string MEINS { get; set; }  // 單位
    public string EEIND { get; set; }  // 需求日期
    public decimal? NETPR { get; set; }  // 單價
    public decimal? ZAMOUNT { get; set; }  // 金額
    public decimal? PEINH { get; set; }  // 價格單位
    public string MATKL { get; set; }  // 物料群組
    public string WGBEZ { get; set; }  // 物料群組說明
    public string KOSTL { get; set; }  // 成本中心
    public string SAKTO { get; set; }  // 科目
    public string ANLN1 { get; set; }  // 資產編號
    public string ANLKL { get; set; }  // 資產類別
    public string TXT50_ANGT { get; set; }  // 資產說明
    public string ZMEMO { get; set; }  // 備註
    public string MWSKZ { get; set; }  // 稅別
    public string ZMWSKZ_DES { get; set; }  // 稅別說明
    public string ZREQ_ID { get; set; }  // 請購ID
    public decimal? MENGE_GR { get; set; }  // 已收貨數量

    // === 額外的屬性，用於 UI 顯示和向後相容 ===
    public string MATNR { get; set; }  // 料件編號
    public string TEXT03 { get; set; }  // 規格說明
    public string TAX_TEXT1 { get; set; }  // 稅別說明
    public string AFNAM { get; set; }  // 請購單號
    public string SUPPLIER_REF { get; set; }  // 參考供應商
    public decimal? NETPR_NTD { get; set; }  // 請購單價(NTD)
    public decimal? TOTAL_NTD { get; set; }  // 請購總價(NTD)
    public string TrClass { get; set; }  // CSS 類別名稱
}

/// <summary>
/// SAP POG 採購單明細資料模型別名 - 為了向後相容
/// </summary>
public class SAPPOGDetailModel : ZMMT0003A
{
    // 這個類別現在只是 ZMMT0003A 的別名，為了向後相容而保留
}