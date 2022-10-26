using System;
using System.Collections.Generic;
using System.Runtime.Caching;

namespace Topco.Process
{
    public class CacheManager
    {
        static MemoryCache _cache = MemoryCache.Default;
        //設定一個 key 用來識別唯一的 lock
        const string LockKey = "@#$%";

        static Object GetCacheObject(string key)
        {
            // 取得每個 Key 的鎖定 object
            string _lockKey = LockKey + key;
            //仍然會 lock 整個 memorycahce object 但少了取資料過程  lock 時間會縮短
            lock (_cache)
            {                
                if (_cache[_lockKey] == null) 
                    return _cache.Add(_lockKey, new object(), GetPolicy());
            }
            return _cache[_lockKey];
        }
        /// <summary>
        /// 取得快取資料
        /// </summary>
        /// <typeparam name="T"></typeparam>
        /// <param name="key"></param>
        /// <returns></returns>
        public static List<T> GetCacheData<T>(string key) where T : class
        {
            lock (GetCacheObject(key))
            {
                return _cache[key] as List<T>;
            }
        }
        /// <summary>
        /// 取得快取資料
        /// </summary>
        /// <typeparam name="T1"></typeparam>
        /// <typeparam name="T2"></typeparam>
        /// <param name="key"></param>
        /// <returns></returns>
        public static Dictionary<T1, T2> GetCacheData<T1, T2>(string key)
        {
            lock (GetCacheObject(key))
            {
                return _cache[key] as Dictionary<T1, T2>;
            }
        }
        /// <summary>
        /// 設定快取資料
        /// </summary>
        /// <typeparam name="T"></typeparam>
        /// <param name="key"></param>
        /// <param name="value"></param>
        public static void SetCacheData<T>(string key, List<T> value) where T : class
        {
            if (value == null || value.Count == 0) return;

            _cache.Remove(key);
            _cache.Add(key, value, GetPolicy());
        }
        public static void SetCacheData<T1, T2>(string key, Dictionary<T1, T2> value)
        {
            if (value == null || value.Count == 0) return;

            _cache.Remove(key);
            _cache.Add(key, value, GetPolicy());
        }

        private static CacheItemPolicy GetPolicy()
        {
            //預設快取存活一分鐘
            return new CacheItemPolicy()
            {
                SlidingExpiration = new TimeSpan(0, 1, 0)
            };
        }
    }
}
