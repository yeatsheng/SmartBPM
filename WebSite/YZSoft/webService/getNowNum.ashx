<%@ WebHandler Language = "C#" Class="getNowNum" %>

using System;
using System.Web;
using System.Data.SqlClient;
using System.Collections.Generic;
using System.Text;
using System.IO;
using System.Data;



public class getNowNum : IHttpHandler {
    //private 
    public void ProcessRequest(HttpContext context)
    {
            string errMsg = "", num = "";
            //抓取前端參數
            string sn = context.Request.QueryString["sn"];
            string keyNum = context.Request.QueryString["keyNum"];
            //宣告Json物件
            JsonItem rm = new JsonItem();
            string strSQL = "SELECT 目前庫存量 FROM 示範_產品主檔 WHERE 產品編碼 = '" + sn + "'";
            try
            {
                string strConn = System.Web.Configuration.WebConfigurationManager.ConnectionStrings["BPMDB"].ConnectionString;
                SqlConnection myConn = new SqlConnection(strConn);
                myConn.Open();
                SqlCommand myCommand = new SqlCommand(strSQL, myConn);

                //寫法1
                SqlDataAdapter da = new SqlDataAdapter(myCommand);
                // this will query your database and return the result to your datatable
                DataTable dt = new DataTable();
                DataSet ds = new DataSet();
                da.Fill(ds);
                dt = ds.Tables[0];
                if (dt.Rows.Count > 0)
                {
                    num = dt.Rows[0][0].ToString();
                }
                else
                {
                    num = "查無此商品!!";
                }

                //寫法2
                //SqlDataReader myDataReader = myCommand.ExecuteReader();
                //if (myDataReader.HasRows)
                //{
                //    while (myDataReader.Read())
                //    {
                //        num = myDataReader["目前庫存量"].ToString();
                //    }
                //    myDataReader.Close();
                //}
            }
            catch (Exception ex)
            {
                System.Web.HttpContext.Current.Response.Write(ex);
                System.Web.HttpContext.Current.Response.Write("<br>");
            }

            if (errMsg == "")
            {
                rm.Attributes.Add("success", true);
                rm.Attributes.Add("msg", num);
            }
            else
            {
                rm.Attributes.Add("success", false);
                rm.Attributes.Add("msg", errMsg);
            }
          
            context.Response.Write(rm.ToString());
    }
    public bool IsReusable {
        get {
            return false;
        }
    }

}