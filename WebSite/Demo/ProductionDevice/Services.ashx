<%@ WebHandler Language="C#" Class="YZProductionDeviceServices" %>

using System;
using System.Web;
using System.Text;
using System.Data;
using System.Data.SqlClient;
using System.Collections;
using System.Collections.Generic;
using BPM;
using BPM.Client;
using YZSoft.Web.DAL;
using Newtonsoft.Json.Linq;

public class YZProductionDeviceServices : YZServiceHandler
{
    public void Delete(HttpContext context)
    {
        YZRequest request = new YZRequest(context);
        JArray jPost = request.GetPostData<JArray>();
        List<int> ids = jPost.ToObject<List<int>>();

        using (SqlConnection cn = new SqlConnection(System.Web.Configuration.WebConfigurationManager.ConnectionStrings["BPMDB"].ConnectionString))
        {
            cn.Open();

            foreach (int id in ids)
            {
                SqlCommand cmd = new SqlCommand();
                cmd.Connection = cn;
                cmd.CommandText = "DELETE FROM iDemoDevice WHERE id=@id";
                cmd.Parameters.Add("@id", SqlDbType.Int).Value = id;
                cmd.ExecuteNonQuery();
            }
        }
    }

    public JObject GetData(HttpContext context)
    {
        YZRequest request = new YZRequest(context);
        SqlServerProvider queryProvider = new SqlServerProvider();

        string searchType = request.GetString("SearchType", null);
        string keyword = request.GetString("kwd", null);

        //讀取查詢條件
        string filter = null;

        if (searchType == "QuickSearch")
        {
            //應用關鍵字過濾
            if (!string.IsNullOrEmpty(keyword))
                filter = queryProvider.CombinCond(filter, String.Format("[Name] LIKE N'%{0}%' OR Type LIKE N'%{0}%' OR Standard LIKE N'%{0}%' OR SystemName LIKE N'%{0}%'", queryProvider.EncodeText(keyword)));
        }

        //應用記錄權限-只顯示有權查看的記錄
        using (BPMConnection cn = new BPMConnection())
        {
            cn.WebOpen();
            string permFilter = YZSecurityManager.GetPermisionFilterString("iDemoDevice", "ID", "RecordRead", cn.Token);
            if (!String.IsNullOrEmpty(permFilter))
                filter = queryProvider.CombinCond(filter, permFilter);
        }

        if (!String.IsNullOrEmpty(filter))
            filter = " WHERE " + filter;

        //讀取排序子句
        string order = request.GetSortString("id");

        //讀取Query
        string query = @"
            WITH X AS(
                SELECT ROW_NUMBER() OVER(ORDER BY {0}) AS RowNum,* FROM v_iDemoDevice {1}
            ),
            Y AS(
                SELECT count(*) AS TotalRows FROM X
            ),
            Z AS(
                SELECT Y.TotalRows,X.* FROM Y,X
            )
            SELECT * FROM Z WHERE RowNum BETWEEN {2} AND {3}
        ";

        query = String.Format(query, order, filter, request.RowNumStart, request.RowNumEnd);

        //執行查詢
        JObject rv = new JObject();
        using (SqlConnection cn = new SqlConnection())
        {
            cn.ConnectionString = System.Web.Configuration.WebConfigurationManager.ConnectionStrings["BPMDB"].ConnectionString;
            cn.Open();

            using (SqlCommand cmd = new SqlCommand())
            {
                cmd.Connection = cn;
                cmd.CommandText = query;

                using (YZReader reader = new YZReader(cmd.ExecuteReader()))
                {
                    //將資料轉化為Json集合
                    JArray children = new JArray();
                    rv["children"] = children;
                    int totalRows = 0;

                    while (reader.Read())
                    {
                        JObject item = new JObject();
                        children.Add(item);

                        if (totalRows == 0)
                            totalRows = reader.ReadInt32("TotalRows");

                        item["id"] = reader.ReadInt32("id");
                        item["RowNum"] = reader.ReadInt32("RowNum");
                        item["Type"] = reader.ReadString("Type");
                        item["StationName"] = reader.ReadString("StationName");
                        item["Name"] = reader.ReadString("Name");
                        item["Number"] = reader.ReadString("Number");
                        item["Model"] = reader.ReadString("Model");
                        item["Standard"] = reader.ReadString("Standard");
                        item["Price"] = reader.IsDBNull("Price") ? "-" : reader.ReadDecimal("Price").ToString("F2");
                        item["Power"] = reader.ReadDecimal("Power");
                        item["Manufacture"] = reader.ReadString("Manufacture");
                        item["Provider"] = reader.ReadString("Provider");
                        item["DateOfManufacture"] = YZStringHelper.DateToString(reader.ReadDateTime("DateOfManufacture"));
                        item["SystemName"] = reader.ReadString("SystemName");
                        item["IntendAge"] = reader.IsDBNull("IntendAge") ? "-" : reader.ReadDecimal("IntendAge").ToString();
                        item["StartDate"] = YZStringHelper.DateToString(reader.ReadDateTime("StartDate"));
                        item["Location"] = reader.ReadString("Location");
                        item["Picture"] = reader.ReadString("Picture");
                        item["Status"] = reader.ReadString("Status");
                    }

                    rv[YZJsonProperty.total] = totalRows;
                }
            }
        }

        /********************************************************************************************************
        sts已解決權限問題，無需以下代碼
        sts是動態權限管理，資料加載時，不加載權限訊息，只有動態選中一行後，才動態加載權限訊息，性能比以下方法高
        當使用以下代碼，預生成權限，sts會識別以下代碼生成的權限
        ********************************************************************************************************/     
        //應用記錄權限 - 如記錄是否可以編輯，刪除
        //using (BPMConnection cn = new BPMConnection())
        //{
        //    cn.WebOpen();
        //    YZSecurityManager.ApplayRecordPermision(cn, rv["children"] as JArray, "d0ebfcf9-0007-44b3-b218-ef94628de67e", "iDemoDevice", "ID");
        //}

        /* 自定義業務規則
        foreach (JsonItem item in (JsonItemCollection)rv.Attributes["children"])
        {
            int RowNum = (int)item.Attributes["RowNum"];
            if (RowNum != 1)
            {
                JsonItem jsonPerm = (JsonItem)item.Attributes["perm"];
                jsonPerm.Attributes["Edit"] = false;
            }
        }*/

        return rv;
    }
 
    public JObject GetDataNoRecordPerm(HttpContext context)
    {
        YZRequest request = new YZRequest(context);
        SqlServerProvider queryProvider = new SqlServerProvider();

        string searchType = request.GetString("SearchType", null);
        string keyword = request.GetString("kwd",null);

        //讀取查詢條件
        string filter = null;

        if (searchType == "QuickSearch")
        {
            //應用關鍵字過濾
            if (!string.IsNullOrEmpty(keyword))
                filter = queryProvider.CombinCond(filter,String.Format("[Name] LIKE N'%{0}%' OR Type LIKE N'%{0}%' OR Standard LIKE N'%{0}%' OR SystemName LIKE N'%{0}%'", queryProvider.EncodeText(keyword)));
        }

        //應用記錄權限-只顯示有權查看的記錄
        //using (BPMConnection cn = new BPMConnection())
        //{
        //    cn.WebOpen();
        //    string permFilter = YZSecurityManager.GetPermisionFilterString("iDemoDevice","ID","RecordRead",cn.Token);
        //    if (!String.IsNullOrEmpty(permFilter))
        //        filter = queryProvider.CombinCond(filter, permFilter);
        //}

        if (!String.IsNullOrEmpty(filter))
            filter = " WHERE " + filter;

        //讀取排序子句
        string order = request.GetSortString("id");

        //讀取Query
        string query = @"
            WITH X AS(
                SELECT ROW_NUMBER() OVER(ORDER BY {0}) AS RowNum,* FROM v_iDemoDevice {1}
            ),
            Y AS(
                SELECT count(*) AS TotalRows FROM X
            ),
            Z AS(
                SELECT Y.TotalRows,X.* FROM Y,X
            )
            SELECT * FROM Z WHERE RowNum BETWEEN {2} AND {3}
        ";

        query = String.Format(query, order, filter, request.RowNumStart, request.RowNumEnd);

        //執行查詢
        JObject rv = new JObject();
        using (SqlConnection cn = new SqlConnection())
        {
            cn.ConnectionString = System.Web.Configuration.WebConfigurationManager.ConnectionStrings["BPMDB"].ConnectionString;
            cn.Open();

            using (SqlCommand cmd = new SqlCommand())
            {
                cmd.Connection = cn;
                cmd.CommandText = query;

                using (YZReader reader = new YZReader(cmd.ExecuteReader()))
                {
                    //將資料轉化為Json集合
                    JArray children = new JArray();
                    rv["children"] = children;
                    int totalRows = 0;

                    while (reader.Read())
                    {
                        JObject item = new JObject();
                        children.Add(item);

                        if (totalRows == 0)
                            totalRows = reader.ReadInt32("TotalRows");

                        item["id"] = reader.ReadInt32("id");
                        item["RowNum"] = reader.ReadInt32("RowNum");
                        item["Type"] = reader.ReadString("Type");
                        item["StationName"] = reader.ReadString("StationName");
                        item["Name"] = reader.ReadString("Name");
                        item["Number"] = reader.ReadString("Number");
                        item["Model"] = reader.ReadString("Model");
                        item["Standard"] = reader.ReadString("Standard");
                        item["Price"] = reader.IsDBNull("Price") ? "-" : reader.ReadDecimal("Price").ToString("F2");
                        item["Power"] = reader.ReadDecimal("Power");
                        item["Manufacture"] = reader.ReadString("Manufacture");
                        item["Provider"] = reader.ReadString("Provider");
                        item["DateOfManufacture"] = YZStringHelper.DateToString(reader.ReadDateTime("DateOfManufacture"));
                        item["SystemName"] = reader.ReadString("SystemName");
                        item["IntendAge"] = reader.IsDBNull("IntendAge") ? "-" : reader.ReadDecimal("IntendAge").ToString();
                        item["StartDate"] = YZStringHelper.DateToString(reader.ReadDateTime("StartDate"));
                        item["Location"] = reader.ReadString("Location");
                        item["Picture"] = reader.ReadString("Picture");
                        item["Status"] = reader.ReadString("Status");
                    }

                    rv[YZJsonProperty.total] = totalRows;
                }
            }
        }

        return rv;
    }
}