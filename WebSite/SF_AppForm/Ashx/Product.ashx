<%@ WebHandler Language="C#" Class="SF_AppForm.Ashx.Product" %>

using System;
using System.Web;
using System.Configuration;
using BPM;
using BPM.Client;
using System.Data.SqlClient;
using Newtonsoft.Json.Linq;

namespace SF_AppForm.Ashx
{
    public class Product : YZServiceHandler
    {


        public virtual JObject GetSQLData(HttpContext context)
        {
            JObject rv = new JObject();
            string query = "";
            try
            {
                YZRequest request = new YZRequest(context);
                GridPageInfo gridPageInfo = new GridPageInfo(context);
                //取得排序子句
                string Filter = "";
                string Order = request.GetSortString(request.GetString("DefaultOrder"));
                string DBName = request.GetString("DBName");
                string TableName = request.GetString("TableName");
                //取得查詢條件
                string SearchType = request.GetString("SearchType");
                if (SearchType== "Search")
                {
                    string SearchField = request.GetString("SearchField");
                    string AllSearchField = request.GetString("AllSearchField");
                    string KeyWord = request.GetString("KeyWord").Replace("'","");
                    if (SearchField == "all")
                    {
                        string[] SearchFields = AllSearchField.Split(',');
                        for (int i = 0; i < SearchFields.Length; i++)
                        {
                            if (i == 0)
                                Filter = " Where " + SearchFields[i] + " like '%" + KeyWord + "%' ";
                            else
                                Filter = Filter + " or " + SearchFields[i] + " like '%" + KeyWord + "%' ";
                        }
                    }
                    else
                        Filter = " Where " + SearchField + " like '%" + KeyWord + "%' ";
                }

                int RowStart = gridPageInfo.Start;
                if (RowStart != 0) RowStart++;
                int RowEnd = gridPageInfo.Start + gridPageInfo.Limit - 1;
                //取得Query
                query = "WITH X AS(SELECT ROW_NUMBER() OVER(ORDER BY {1}) AS RowNum,* from {0} {2}) ," +   // 序號
                        "Y AS(SELECT count(*) AS TotalRows FROM X)," +  // 資料列數
                       "Z AS(SELECT Y.TotalRows,X.* FROM Y,X)" +
                       "SELECT * FROM Z WHERE RowNum BETWEEN {3} AND {4}";
                query = String.Format(query, TableName, Order, Filter, RowStart, RowEnd);

                //執行查詢
                using (SqlConnection cn = new SqlConnection())
                {
                    cn.ConnectionString = ConfigurationManager.ConnectionStrings[DBName].ConnectionString;
                    cn.Open();

                    using (SqlCommand cmd = new SqlCommand())
                    {
                        cmd.Connection = cn;
                        cmd.CommandText = query;

                        using (YZReader reader = new YZReader(cmd.ExecuteReader()))
                        {
                            //將資料轉化為Json集合
                            int totalRows = 0;
                            JArray children = new JArray();
                            rv[YZJsonProperty.children] = children;
                            rv[YZJsonProperty.success] = true;
                            while (reader.Read())
                            {
                                if (totalRows == 0)
                                    totalRows = reader.ReadInt32("TotalRows");

                                rv[YZJsonProperty.total] = reader.TotalRows;
                                JObject item = new JObject();
                                children.Add(item);
                                for (int i = 0; i <= reader.IDataReader.FieldCount - 1; i++)
                                {
                                    
                                    if (reader.IDataReader.GetDataTypeName(i).IndexOf("int") >= 0)
                                        item[reader.IDataReader.GetName(i)] = reader.ReadInt32(reader.IDataReader.GetName(i));
                                    else if (reader.IDataReader.GetDataTypeName(i).IndexOf("date") >= 0 && !reader.IDataReader.IsDBNull(i))
                                        item[reader.IDataReader.GetName(i)] = reader.ReadDateTime(reader.IDataReader.GetName(i));
                                    else
                                        item[reader.IDataReader.GetName(i)] = reader.ReadString(reader.IDataReader.GetName(i));
                                }
                            }
                            rv[YZJsonProperty.total] = totalRows;
                        }
                    }
                }

                //輸出資料
                return rv;
            }
            catch (Exception e)
            {
                throw new Exception(e.Message + "\r\n" + e.StackTrace + "\r\nQueryStr=" + query);
                //輸出資料
                return rv;
            }
        }


    }
}