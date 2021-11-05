using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using Newtonsoft.Json.Linq;
using System.IO;
using Newtonsoft.Json;
using System.Data;
using YZSoft.ESB.Model;
using YZSoft.ESB5;
using YZSoft.ESB.Analysis;

namespace YZSoft.Services.REST.ESB5
{
    /// <summary>
    ///SapHandler 的摘要說明
    /// </summary>
    public class SapHandler : YZServiceHandler
    {
        /// <summary>
        /// 連接服務
        /// </summary>
        /// <param name="context"></param>
        /// <returns></returns>
        public JObject JoinService(HttpContext context)
        {
            JObject obj = new JObject();
            try
            {
                List<ElementInfo> structList;
                SapLogin login;
                ISourceHandle handle;

                YZRequest request = new YZRequest(context);
                string joinType = request.GetString("jointype");

                if (joinType.ToUpper().Equals("THEADD"))
                {
                    //新增模式 
                    int connectId = request.GetInt32("connectId");
                    string rfcName = request.GetString("rfcName", "");
                    ConnectInfo connectInfo = ConnectInfoManager.GetConnectInfo(connectId);
                    //生成連接對像
                    login = JObject.Parse(connectInfo.connectStr).ToObject<SapLogin>();
                    //實例化連接對像
                    handle = new SapHandle(login);
                    structList = handle.GetElementList(rfcName);
                }
                else
                {
                    //編輯模式
                    int sourceId = request.GetInt32("sourceId");
                    string rfcName = request.GetString("rfcName", "");

                    SourceInfo sourceInfo = SourceInfoManager.GetSourceInfo(sourceId);
                    //生成連接對像
                    login = JObject.Parse(sourceInfo.connectInfo.connectStr).ToObject<SapLogin>();
                    //實例化連接對像
                    handle = new SapHandle(login);
                    //讀取接口集合
                    structList = handle.GetElementList(rfcName);
                }
                
                if (structList != null && structList.Count > 0)
                {
                    JArray funcArray = new JArray();
                    foreach (var item in structList)
                    {
                        JObject jo = new JObject();
                        jo["name"] = item.elementName;
                        funcArray.Add(jo);
                    }

                    obj["funcarray"] = funcArray;
                    obj[YZJsonProperty.success] = true;
                }
                else
                {
                    obj[YZJsonProperty.success] = false;
                    obj[YZJsonProperty.errorMessage] = "沒有可供調用的接口！";
                    return obj;
                }
                return obj;
            }
            catch (Exception ex)
            {
                obj[YZJsonProperty.success] = false;
                obj[YZJsonProperty.errorMessage] = ex.Message;
                return obj;
            }
        }
        /// <summary>
        /// 返回參數
        /// </summary>
        /// <param name="context"></param>
        /// <returns></returns>
        public JObject GetParameter(HttpContext context)
        {
            JObject obj = new JObject();
            try
            {
                YZRequest request = new YZRequest(context);
                //讀取資料連接訊息
                int connectId = request.GetInt32("connectId");
                ConnectInfo con = ConnectInfoManager.GetConnectInfo(connectId);
                SapLogin login = JObject.Parse(con.connectStr).ToObject<SapLogin>();
                ISourceHandle handle = new SapHandle(login);
                //接口名稱
                string rfcName = request.GetString("rfcName");
                QueryDepictInfo info = handle.GetQueryInfo(rfcName);

                //序列化
                JArray parameterArray = new JArray();
                obj["parameter"] = parameterArray;
                if (info.parameter != null && info.parameter.Count > 0)
                {
                    if (CommonHandle.IsParameterNoType(info.parameter))
                    {
                        obj[YZJsonProperty.success] = false;
                        obj[YZJsonProperty.errorMessage] = "輸入參數中有不符合規定的類型，無法進行配置！";
                        return obj;
                    }
                    foreach (ColumnInfo item in info.parameter)
                    {
                        parameterArray.Add(BizCommon.GetColumnJson(item));
                    }
                }
                //輸出參數
                JArray schemaArray = new JArray();
                obj["schema"] = schemaArray;
                if (info.schema != null && info.schema.Count > 0)
                {
                    foreach (var item in info.schema)
                    {
                        schemaArray.Add(BizCommon.GetColumnJson(item));
                    }
                }
                else
                {
                    obj[YZJsonProperty.success] = false;
                    obj[YZJsonProperty.errorMessage] = "該接口沒有返回值，不可調用！";
                    return obj;
                }
                obj[YZJsonProperty.success] = true;
                return obj;
            }
            catch (Exception ex)
            {
                obj[YZJsonProperty.success] = false;
                obj[YZJsonProperty.errorMessage] = ex.ToString();
                return obj;
            }
        }
        /// <summary>
        /// 返回運行結果
        /// </summary>
        /// <param name="context"></param>
        /// <returns></returns>
        public JObject GetResult(HttpContext context)
        {
            JObject obj = new JObject();
            try
            {
                YZRequest request = new YZRequest(context);
                //讀取資料連接訊息
                int connectId = request.GetInt32("connectId");
                string rfcName = request.GetString("rfcName");
                ConnectInfo con = ConnectInfoManager.GetConnectInfo(connectId);
                SapLogin login = JObject.Parse(con.connectStr).ToObject<SapLogin>();
                ISourceHandle handle = new SapHandle(login);
                QueryDepictInfo info = handle.GetQueryInfo(rfcName);
                StreamReader reader = new StreamReader(context.Request.InputStream);
                using (JsonTextReader streamReader = new JsonTextReader(reader))
                {
                    //讀取參數配置
                    JsonSerializer serializer = new JsonSerializer();
                    JArray array = serializer.Deserialize(streamReader) as JArray;
                    JObject jo = array[0] as JObject;
                    JArray parameterArray = jo["parameter"] as JArray;
                    //清空輸入參數原始值
                    CommonHandle.ClearParameter(info.parameter);
                    //配置輸入參數值
                    foreach (JObject item in parameterArray)
                    {
                        ColumnInfo column = info.parameter.First(n => n.columnName == item["columnName"].ToString());
                        SetParameterValue(column, item);
                    }
                    JArray schemaArray = jo["schema"] as JArray;
                    //清空輸出參數原始值
                    CommonHandle.ClearParameter(info.schema);
                    //配置輸出參數值
                    foreach (JObject item in schemaArray)
                    {
                        ColumnInfo columnInfo = info.schema.First(n => n.columnName == item["columnName"].ToString());
                        SetOutputInfo(columnInfo, item);
                    }
                }
                //讀取運行結果
                DataTable dt = handle.GetResult(info);

                JArray results = new JArray();
                if (dt.Rows.Count > 0)
                {
                    foreach (DataRow row in dt.Rows)
                    {
                        JObject item = new JObject();
                        foreach (DataColumn column in dt.Columns)
                        {
                            item[column.ColumnName] = row[column.ColumnName].ToString();
                        }
                        results.Add(item);
                    }
                }
                else
                {
                    JObject item = new JObject();
                    foreach (DataColumn column in dt.Columns)
                    {
                        item[column.ColumnName] = "";
                    }
                    results.Add(item);
                }
                obj["children"] = results;
                //執行資料
                obj[YZJsonProperty.success] = true;
                return obj;
            }
            catch (Exception ex)
            {

                obj[YZJsonProperty.success] = false;
                obj[YZJsonProperty.errorMessage] = ex.Message;
                return obj;
            }
        }
        /// <summary>
        /// 保存資料源
        /// </summary>
        /// <param name="context"></param>
        /// <returns></returns>
        public JObject SaveSource(HttpContext context)
        {
            JObject obj = new JObject();
            YZRequest request = new YZRequest(context);
            try
            {
                //操作類型
                string joinType = request.GetString("joinType");
                string sourceName = request.GetString("sourceName");
                string caption = request.GetString("caption", "");
                int connectId = request.GetInt32("connectId");
                int sourceId = request.GetInt32("sourceId", 0);
                //判斷是否重名
                bool isNameOnly = SourceInfoManager.IsSourceNameRepeat(sourceName, SourceTypeEnum.SAP, sourceId);
                if (isNameOnly)
                {
                    obj[YZJsonProperty.success] = false;
                    obj[YZJsonProperty.errorMessage] = "已存在同名的資料源，請重命名資料源名稱！";
                    return obj;
                }

                ConnectInfo con = ConnectInfoManager.GetConnectInfo(connectId);
                SapLogin login = JObject.Parse(con.connectStr).ToObject<SapLogin>();
                ISourceHandle handle = new SapHandle(login);

                //讀取接口訊息
                string rfcName = request.GetString("rfcName");
                QueryDepictInfo info = handle.GetQueryInfo(rfcName);

                StreamReader reader = new StreamReader(context.Request.InputStream);
                using (JsonTextReader streamReader = new JsonTextReader(reader))
                {
                    //讀取參數配置
                    JsonSerializer serializer = new JsonSerializer();
                    JArray array = serializer.Deserialize(streamReader) as JArray;
                    JObject jo = array[0] as JObject;
                    JArray parameterArray = jo["parameter"] as JArray;
                    //清空輸入參數原始值
                    CommonHandle.ClearParameter(info.parameter);
                    //配置輸入參數值
                    foreach (JObject item in parameterArray)
                    {
                        ColumnInfo column = info.parameter.First(n => n.columnName == item["columnName"].ToString());
                        SetParameterValue(column, item);
                    }
                    JArray schemaArray = jo["schema"] as JArray;
                    //清空輸出參數原始值
                    CommonHandle.ClearParameter(info.schema);
                    //配置輸出參數值
                    foreach (JObject item in schemaArray)
                    {
                        ColumnInfo columnInfo = info.schema.First(n => n.columnName == item["columnName"].ToString());
                        SetOutputInfo(columnInfo, item);
                    }
                }
                if (joinType.ToUpper().Equals("THEEDIT"))
                {
                    SourceInfo sourceInfo = SourceInfoManager.GetSourceInfo(sourceId);
                    sourceInfo.sourceName = sourceName;
                    sourceInfo.caption = caption;
                    sourceInfo.updateTime = DateTime.Now;
                    sourceInfo.sourceStr = JObject.FromObject(info).ToString();
                    SourceInfoManager.EditSource(sourceInfo);
                }
                else
                {
                    SourceInfo sourceInfo = new SourceInfo();
                    sourceInfo.sourceName = sourceName;
                    sourceInfo.sourceType = SourceTypeEnum.SAP;
                    sourceInfo.connectInfo = ConnectInfoManager.GetConnectInfo(connectId);
                    sourceInfo.caption = caption;
                    sourceInfo.isvalid = true;
                    sourceInfo.createTime = DateTime.Now;
                    sourceInfo.updateTime = DateTime.Now;
                    sourceInfo.sourceStr = JObject.FromObject(info).ToString();
                    SourceInfoManager.AddSource(sourceInfo);
                }
                obj[YZJsonProperty.success] = true;
                obj[YZJsonProperty.errorMessage] = "保存成功";
                return obj;
            }
            catch (Exception ex)
            {
                obj[YZJsonProperty.success] = false;
                obj[YZJsonProperty.errorMessage] = ex.ToString();
                return obj;
            }
        }
        /// <summary>
        /// 設置輸出參數配置
        /// </summary>
        /// <param name="entity"></param>
        /// <param name="obj"></param>
        private void SetOutputInfo(ColumnInfo entity, JObject obj)
        {
            entity.rename = obj["rename"].ToString();
            entity.isShow = obj["isShow"].ToString().ToUpper().Equals("TRUE") ? 1 : 0;
            JArray array = obj["children"] as JArray;
            if (array != null)
            {
                foreach (JObject item in array)
                {
                    ColumnInfo ce = entity.seedList.First(n => n.columnName == item["columnName"].ToString());
                    SetOutputInfo(ce, item);
                }
            }
        }
        /// <summary>
        /// 輸入參數賦值
        /// </summary>
        /// <param name="obj"></param>
        /// <returns></returns>
        private void SetParameterValue(ColumnInfo column, JObject obj)
        {
            column.rename = obj["rename"].ToString();
            column.isShow = obj["isShow"].ToString().ToUpper().Equals("TRUE") ? 1 : 0;
            if (column.seedList != null && column.seedList.Count > 0)
            {
                JArray list = obj["children"] as JArray;
                foreach (JObject jo in list)
                {
                    ColumnInfo info = column.seedList.First(n => n.columnName == jo["columnName"].ToString());
                    SetParameterValue(info, jo);
                }
            }
            else
            {
                column.defaultValue = obj["value"].ToString();
            }

        }
    }
}