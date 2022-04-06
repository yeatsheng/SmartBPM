<%@ WebHandler Language="C#" Class="YZSoft_ProductionDeviceOperator" %>

using System;
using System.Web;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;

public class YZSoft_ProductionDeviceOperator : IHttpHandler
{
    public void ProcessRequest(HttpContext context)
    {
        string Query = "";
        string DBName = context.Request.Params["DBName"];
        string TableName = context.Request.Params["TableName"];
        string Filter = context.Request.Params["Filter"];
        try
        {
            int count = Int32.Parse(context.Request.Params["Count"]);

            using (SqlConnection cn = new SqlConnection(System.Web.Configuration.WebConfigurationManager.ConnectionStrings[DBName].ConnectionString))
            {
                cn.Open();

                for (int i = 0; i < count; i++)
                {
                    string id = context.Request.Params["Item" + i.ToString()];
                    Query = String.Format("Delete From {1} Where {2} = {0}", id, TableName, Filter);
                    SqlCommand cmd = new SqlCommand();
                    cmd.Connection = cn;
                    cmd.CommandText = Query;

                    cmd.ExecuteNonQuery();
                }
            }

            JsonItem rv = new JsonItem();
            rv.Attributes.Add("success", true);

            context.Response.Write(rv.ToString());
        }
        catch (Exception exp)
        {
            JsonItem rv = new JsonItem();
            rv.Attributes.Add("success", false);
            rv.Attributes.Add("errorMessage", exp.Message);

            context.Response.Write(rv.ToString());
        }
    }

    public bool IsReusable
    {
        get
        {
            return false;
        }
    }
}
