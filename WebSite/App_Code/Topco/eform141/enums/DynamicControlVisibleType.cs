using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// 檢查是否擁有檢視權限的方式
/// </summary>
public enum DynamicControlVisibleType
{
    /// <summary>
    /// 始終顯示
    /// </summary>
    Show,
    /// <summary>
    /// 使用VisibleType設定
    /// </summary>
    VisibleType,
    /// <summary>
    /// 使用CoordinateUser設定
    /// </summary>
    CoordinateUser,
    /// <summary>
    /// 使用PanelInvisible設定, 使 Panel 隱藏不顯示
    /// </summary>
    PanelInvisible
}