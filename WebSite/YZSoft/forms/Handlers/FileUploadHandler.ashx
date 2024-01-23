using System;
using System.Collections.Generic;
<%@ WebHandler Language = "C#" Class="FileUploadHandler" %>

using System;
using System.Web;
using System.Text;
using System.IO;
using System.Web.UI;
using System.Web.SessionState;
using System.Collections.Generic;
using System.Linq;
using Topco.DAL.Services.DB;
using Topco.Utility.Services;
using System.Data;
using YZSoft.Web.Excel;
using NPOI.HSSF.UserModel;
using NPOI.XSSF.UserModel;
using NPOI.POIFS.FileSystem;
using NPOI.SS.UserModel;
using Newtonsoft.Json.Linq;

public class FileUploadHandler : IHttpHandler
{
    private readonly IDbService _dbSrv;
    private readonly FRM022Service _frmSrv;
    private readonly IMsgService _msgSrv;
    private readonly ILogService _logSrv;
    private readonly ProcessService _procSrv;
    string Proj_Name = "FRM022";
    public FileUploadHandler()
    {
        _dbSrv = new DbService();
        _frmSrv = new FRM022Service(_dbSrv);
        _procSrv = new ProcessService();
        _msgSrv = new MsgService();
        _logSrv = new LogService();
    }
    public void ProcessRequest(HttpContext context)
    {

        try
        {
            string cocode = context.Request.Form["CoCode"];
            //取得上傳檔案
            HttpPostedFile file = context.Request.Files[0];

            if (file != null && file.ContentLength > 0)
            {
                // 取得檔案保存路徑
                string uploadFolderPath = context.Server.MapPath("~/Uploads/");

                //判斷是資料夾是否存在，否則建立新資料夾
                if (!Directory.Exists(uploadFolderPath))
                {
                    Directory.CreateDirectory(uploadFolderPath);
                }

                //產生檔案存儲路徑
                string fileName = Path.GetFileName(file.FileName);
                string filePath = Path.Combine(uploadFolderPath, fileName);

                //// 儲存檔案
                //file.SaveAs(filePath);

                //excel讀取與解析
                int titleRowIndex = 1;
                int dataRowIndex = 2;
                //bool ignoreCellException = true;//是否忽略欄位是null
                DataSet ds = LoadExcel(file.InputStream, fileName, titleRowIndex - 1, dataRowIndex - 1, true);

                //查詢自動完成(資料庫)確認是否有資產資料
                //需判斷CoCode來確認連線資料庫
                List<string> AsNo = new List<string>();
                IEnumerable<string> asnos;
                int index = 0;
                foreach (DataTable dataTable in ds.Tables)
                {
                    asnos = dataTable.AsEnumerable().Select(x => x["AsNo"].ToString()).Distinct();
                    for (int i = 0; i < dataTable.Rows.Count; i++)
                    {
                        AsNo.Add(dataTable.Rows[i]["A"].ToString());//取得A欄位資料
                    }
                    index++;
                }

                DataTable dt = _frmSrv.GetAsNo(cocode, AsNo.ToArray());

                var schema = YZJsonHelper.GetColumnCaptionInfo(ds);//測試程式碼
                //schema 取得上傳前欄位名稱
                //data 取得上傳原始資料
                //BPMData 取得資料庫查詢後資料


                // 回傳上傳成功資訊
                var Result = new
                {
                    rawData = ds,
                    schema = YZJsonHelper.GetColumnCaptionInfo(ds),
                    dbData = dt
                };
                context.Response.Write(Newtonsoft.Json.JsonConvert.SerializeObject(Result));
            }
            else
            {
                context.Response.Write("No file uploaded.");
            }
        }
        catch (Exception ex)
        {
            _logSrv.Log(LogLevel.Information, string.Format("{0}：{1}：{2}\r\n {3}", Proj_Name, "FileUploadHandler", ex.Message, ex.StackTrace));
            context.Response.Write("Error: " + ex.Message);
        }
    }

    public bool IsReusable
    {
        get { return false; }
    }

    public static DataSet LoadExcel(Stream stream, string fileName, int titleRowIndex, int dataRowIndex, bool ignoreCellException)
    {
        //打開文件
        IWorkbook book = null;
        IFormulaEvaluator evaluator = null;

        string ext = Path.GetExtension(fileName);
        if (YZStringHelper.EquName(ext, ".xlsx"))
        {
            book = new XSSFWorkbook(stream);
            evaluator = new XSSFFormulaEvaluator(book);
        }

        if (book == null)
        {
            book = new HSSFWorkbook(stream);
            evaluator = new HSSFFormulaEvaluator(book);
        }

        DataSet dataset = new DataSet();
        for (int i = 0; i < book.NumberOfSheets; i++)
        {
            ISheet sheet = (ISheet)book.GetSheetAt(i);

            DataTable table = new DataTable(sheet.SheetName);
            dataset.Tables.Add(table);

            if (sheet.LastRowNum != 0)
            {
                for (int r = 0; r <= sheet.LastRowNum; r++)
                {
                    IRow row = (IRow)sheet.GetRow(r);
                    if (row == null) //存在row為null的情況
                        break;// continue;

                    DataRow dataRow = null;
                    bool containsValue = false;
                    for (int c = 0; c < row.LastCellNum; c++)
                    {
                        ICell cell = (ICell)row.GetCell(c); //存在cell為null的情況
                        object value = cell == null ? null : ExcelHelper.GetCellValue(evaluator, cell, ignoreCellException);
                        if (!String.IsNullOrEmpty(Convert.ToString(value)))
                            containsValue = true;

                        string columnName = ExcelHelper.ColumnIndexToName(c);
                        if (r == titleRowIndex)
                        {
                            DataColumn dataColumn = new DataColumn(columnName, typeof(object));
                            table.Columns.Add(dataColumn);
                            dataColumn.Caption = Convert.ToString(value);
                        }
                        else if (r >= dataRowIndex)
                        {
                            if (!table.Columns.Contains(columnName))
                            {
                                DataColumn dataColumn = new DataColumn(columnName, typeof(object));
                                table.Columns.Add(dataColumn);
                            }

                            if (dataRow == null)
                                dataRow = table.NewRow();

                            dataRow[columnName] = value;

                            if (c == row.LastCellNum - 1 && containsValue)
                                table.Rows.Add(dataRow);
                        }
                    }
                }
            }
        }

        return dataset;
    }
}
