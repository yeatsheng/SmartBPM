using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// InfoHRModel 的摘要描述
/// </summary>
public class InfoHRModel
{
    public string CoCode { get; set; }
    public string EmpNo { get; set; }
    public string EmpName { get; set; }
    public string DeptNo { get; set; }
    public string DeptName { get; set; }
    public string DutyScript { get; set; }
    public string FormInstID { get; set; }
    public string ApplyDate { get; set; }
    public string Priority { get; set; }
    public string PriorityVisible { get; set; }
    public string Width { get; set; }
    /// <summary>
    /// 顯示樣式
    /// 預設(空值): 不顯示工號、到職日期、職稱、職務類別、職等
    /// A: 顯示工號、到職日期、職稱、職務類別、職等
    /// B: 顯示工號、到職日期、職稱、職務類別
    /// C: 顯示工號、到職日期、職稱
    /// D: 顯示工號
    /// </summary>
    public string DisplayStyle { get; set; }

    public InfoHRModel()
    {
        //
        // TODO: 在這裡新增建構函式邏輯
        //
    }
}