using System.Collections.Generic;

/// <summary>
/// DictionaryExt 的摘要描述
/// </summary>
public static class DictionaryExt
{
    /// <summary>
    /// 多筆Dictionary資料合併
    /// </summary>
    /// <typeparam name="K">Key資料型態</typeparam>
    /// <typeparam name="V">Value資料型態</typeparam>
    /// <param name="target">目的地資料</param>
    /// <param name="source">來源資料</param>
    /// <returns></returns>
    public static Dictionary<K, V> AppendRange<K, V>(this Dictionary<K, V> target, Dictionary<K, V> source)
    {
        if (source.Count == 0) return target;

        foreach (var item in source)
        {
            if (target.ContainsKey(item.Key)) continue;

            target.Add(item.Key, item.Value);
        }

        return target;
    }
    /// <summary>
    /// 取得Dictionary資料
    /// </summary>
    /// <typeparam name="K">Key資料型態</typeparam>
    /// <typeparam name="V">Value資料型態</typeparam>
    /// <param name="target">目的地資料</param>
    /// <param name="key">Key值</param>
    /// <param name="defValue">預設資料</param>
    /// <returns></returns>
    public static V Get<K, V>(this Dictionary<K, V> target, K key, V defValue)
    {
        if (target != null && target.ContainsKey(key)) return target[key];

        return defValue;
    }

}