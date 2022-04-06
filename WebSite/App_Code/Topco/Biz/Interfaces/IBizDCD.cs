using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// IBizDCD 的摘要描述
/// </summary>
public interface IBizDCD
{
    /// <summary>
    /// 20190503 by barbara: 檢核此公司別是否已上TT
    /// </summary>
    bool GetTT_CocodeScope(string cocode);
}