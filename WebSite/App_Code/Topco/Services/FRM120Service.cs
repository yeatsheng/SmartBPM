using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlTypes;
using System.IO;
using System.Linq;
using System.ServiceModel.Configuration;
using System.Text.RegularExpressions;
using Topco.DAL;
using Topco.DAL.Services.DB;
using Topco.Utility.Extends;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;
using System.Web.UI.WebControls;
using Newtonsoft.Json.Linq;
using iTextSharp.text;
using System.Collections.Concurrent;
using System.Collections;
using System.Activities.Expressions;

/// <summary>
/// FRM120Service 的摘要描述
/// </summary>TPDBConnString
public class FRM120Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly ILogService _logSrv;
    private readonly CommonService _commonSrv;
    private const string FORM_ID = "120";
    private const string FORM_Name = "FRM120";
    public FRM120Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
        _logSrv = new LogService();
        _commonSrv = new CommonService();
    }

    /// <summary>
    /// 取得A-階層主管
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationA(Form120Data formData)
    {

        var bpChainId = "supers-5";//supers-5 簽到協理等級
        List<string> Users = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo).Split(';').ToList();

        var nextUsers = string.Join(";", Users.ToArray());

        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }

    #region UI Data 

    /// <summary>
    /// 自動完成-取得員工SQL語法
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetEmpNoData(string cocode)
    {
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sqlParams = new
            {
                CoCode = cocode
            };

            var sql = string.Format(@"
                select a.empno, a.empnamec, a.hiredate
                from dcd003$master a
                left join dcd001$master b on a.cocode=b.cocode
                where (a.quitdate is null or a.quitdate>=to_char(add_months(sysdate,-1),'yyyymmdd'))
		                and a.estatus<>'3' and b.eip_active='Y' and b.curr='NTD'
                order by a.empno
                ");

            dtResult = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dtResult;
    }

    /// <summary>
    /// 自動完成-取得輔導員資料SQL語法
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public DataTable GetAssiEmpNoData(string cocode)
    {
        DataTable dtResult = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sqlParams = new
            {
                CoCode = cocode
            };

            var sql = string.Format(@"
                select empno, empnamec, deptno, hiredate, startyear
                from dcd003$master
                where cocode=cocode and quitdate is null and estatus<>'3'
                order by empno
                ");

            dtResult = ee.ExecuteDataTable(sql, sqlParams);
        }

        return dtResult;
    }


    /// <summary>
    /// 取得生活輔導津貼資料SQL語法
    /// </summary>
    /// <param name="cocode"></param> 
    /// <returns></returns>
    public DataTable GetAssiAmountData(string cocode)
    {
        List<AssiAmountResult> result = new List<AssiAmountResult>();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMDBConnString))
        {

            var sqlParams = new
            {
                CoCode = cocode
            };
            //2024 test SQL語法有調整為測試版 需重新複製
            var sql = string.Format(@"
               with K2Data as
                (
	                SELECT NewEmpno as EmpNo, NewEmpName as EmpName, CONVERT(nvarchar(10), HireDate, 111) as HireDate, Months,
		                    ApplyEmpno as AssiEmpNo, ApplyEmpName as AssiEmpName, 1000 as Amount, FormInstId as DocNo, CONVERT(nvarchar(10), XDateTime, 111) as DocDate
	                FROM TOPCO_EFORM.dbo.FRM085
	                WHERE Status = 'FILED' AND FormInstID_120 is null 
			                and CONVERT(nvarchar(8), XDateTime, 112) >= CONVERT(nvarchar(8), DATEADD(month, -3000, GETDATE()), 112)
                ),
                BPMData as
                (
	                SELECT a.NewEmpno as EmpNo, a.NewEmpName as EmpName, CONVERT(nvarchar(10), a.HireDate, 111) as HireDate, a.Months,
		                    c.ApplyEmpNo as AssiEmpNo, c.ApplyEmpName as AssiEmpName, 1000 as Amount, a.FormInstId as DocNo, CONVERT(nvarchar(10), c.XDateTime, 111) as DocDate
	                FROM TOPCO_BPM.dbo.FRM085 a
	                inner join BPMDB.dbo.BPMInstTasks b on b.TaskID = a.TaskID
	                inner join TOPCO_BPM.dbo.APP_EFORM_COMMON c on c.TaskID = a.TaskID 
	                WHERE b.State = 'Approved' AND a.FormInstID_120 is null 
			                and CONVERT(nvarchar(8), c.XDateTime, 112) >= CONVERT(nvarchar(8), DATEADD(month, -3000, GETDATE()), 112)
                )
                select a.*
                from
                (
	                select *, 'K2' as FormSource from K2Data
	                union all
	                select *, 'BPM' as FormSource from BPMData
                ) a
                ORDER BY AssiEmpNo, EmpNo

                ");

            result = ee.Query<AssiAmountResult>(sql, sqlParams).ToList();

            if (result != null && result.Any())
            {
                List list = new List();
                //取得生活輔導員在該表單公司別中是否有資料SQL語法
                var AssiEmpNoList = string.Join("','", result.Select(x => x.AssiEmpNo).ToList());
                var dtAssiEmpData = GetAssiEmpData(cocode, AssiEmpNoList);
                result.ToList().ForEach(x =>
                {
                    //var data = dtAssiEmpData.FirstOrDefault(y => y.EMPNO != x.EmpNo);
                    //if (x.AssiEmpNo == dtAssiEmpData.FirstOrDefault().EMPNO)
                    //{
                    //}
                    //else
                    //{
                    //    result.Remove(x);
                    //}
                    var data = dtAssiEmpData.FirstOrDefault(y => y.EMPNO == x.AssiEmpNo);
                    //if(result) 
                    //x.DeptNo = data.DEPTNO; 
                });







                Console.Write("");




                #region  v1 test

                //            var groupList = result//.Select(item => new { item.AssiEmpNo, item.EmpNo,item.N })
                //                                  .GroupBy(g => new { g.AssiEmpNo, g.EmpNo }).ToList();




                //            List<AssiAmountGroup> groups = new List<AssiAmountGroup>();




                //            //groupList.ToList().ForEach(x =>
                //            // {
                //            //     int i = 1;
                //            //     foreach (var item in x)
                //            //     {
                //            //         item.N = i;
                //            //         i++;
                //            //         groups.AddRange(item);
                //            //     }
                //            // });

                //            var partitionedResult = result
                //.GroupBy(item => new { item.AssiEmpNo })  // 根據 A 欄位分組 (PARTITION BY A)
                //.SelectMany(group => group
                //    .OrderBy(item => item.AssiEmpNo)  // 對每組內的資料根據 C 進行排序
                //    .Select((item, index) => new
                //    {
                //        item.AssiEmpNo,
                //        item.EmpNo,
                //        RowNumber = index + 1  //  
                //    }))
                //.ToList();




                //            var dd = result.OrderBy(x => x.AssiEmpNo)
                //                      .GroupBy(x => new { x.AssiEmpNo, x.EmpName })
                //                      .SelectMany(gr => gr.Select((item, index) => new
                //                      {
                //                          item.CoCode,
                //                          item.EmpNo,
                //                          item.EmpName,
                //                          N = index + 1
                //                      }))
                //                      .ToList();

                #endregion

                #region test
                //result.Select(item => new { item.AssiEmpNo, item.EmpNo })
                //    .ToList().GroupBy(item => new { item.AssiEmpNo, item.EmpNo }).ToList().ForEach(x =>
                //    {
                //        int i = 1;
                //        foreach (var item in x)
                //        {
                //            i++;
                //        }
                //    });

                result.GroupBy(item => new { item.AssiEmpNo, item.EmpNo, item.N })
                    .ToList().ForEach(x =>
                    {
                        int i = 1;
                        foreach (var item in x)
                        {
                            item.N = i++;
                        }
                    });

                var groupedResult = result
                                    .GroupBy(item => new { item.AssiEmpNo, item.EmpNo })
                                    .SelectMany(group =>
                                        group.Select((item, index) => new
                                        {
                                            item.CoCode,
                                            item.AssiEmpNo,
                                            item.AssiEmpName,
                                            item.EmpNo,
                                            item.EmpName,
                                            N = index + 1
                                        })
                                    )
                                    .ToList();

                //var aaaaa = result.GroupBy(item => new { item.AssiEmpNo, item.EmpNo }).ToList();
                //var aac = result.RemoveAll(x =>
                //    {
                //        return !dtAssiEmpData.Any(y => x.AssiEmpNo == y.EMPNO);
                //    }
                //);




                //var qq = result.GroupBy(x => new { x.EmpNo, x.AssiEmpNo });
                //var cc = qq.ToList();


                //var n1 = from r in result
                //         group r by new { r.EmpNo, r.AssiEmpNo }
                //         into g
                //         select g;



                //var q = from row in result.AsEnumerable()
                //        join rowAssEmp in dtAssiEmpData on row.AssiEmpNo equals rowAssEmp.EMPNO
                //        select row;
                //var aa = q.ToList();

                //foreach (var item in aa.ToList())
                //{

                //}
                #endregion
            }

        }

        return result.ToDataTable<AssiAmountResult>();
    }



    /// <summary>
    /// 取得生活輔導員在該表單公司別中是否有資料SQL語法 
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="AssiEmpNo"></param>
    /// <returns></returns>
    public List<AssiEmpModel> GetAssiEmpData(string cocode, string AssiEmpNo)
    {
        List<AssiEmpModel> dtResult = new List<AssiEmpModel>();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.JPSConnString))
        {
            var sqlParams = new
            {
                CoCode = cocode
            };
            //2024 test 語法需重新複製
            var sql = string.Format(@" 
                select * from dcd003$master 
                where estatus<>'3' and quitdate is null 
		                and empno in ('@AssiEmpNo') --and cocode =:CoCode
                ");
            sql = sql.Replace("@AssiEmpNo", AssiEmpNo);
            dtResult = ee.Query<AssiEmpModel>(sql, sqlParams).ToList();
        }

        return dtResult;
    }



    /// <summary>
    /// 根據輔導津貼金額規則計算第n個輔導人的津貼金額
    /// </summary>
    /// <param name="count">第n個輔導人</param>
    /// <returns></returns>
    private int GetAmount(int n)
    {
        //輔導津貼金額規則:
        //輔導1或2人者，給發1000元。
        //輔導3人者，給發1500元。輔導4人者，給發2000元。輔導之人數若超出4人以上者則每月可再額外申請500元津貼，
        //每月津貼最多以3500元為上限
        if (n == 1)
            return 1000;
        else if (n == 2)
            return 0;
        else if (n > 2 && n < 8)
            return 500;
        else
            return 0;
    }






    /// <summary>
    /// 建越H或建越台中H01, 新增至HRM
    /// 歸檔以每位輔導員合計金額, 呼叫寫入HRM員工浮動薪資檔
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public object InsertHRM(Form120Data formData, UserInfoModel loginUser, string cocode, string formInstID)
    {
        object objResult = false;
        Dictionary<string, object> dictJson = new Dictionary<string, object>();
        List<object> list = new List<object>();
        DataTable dtResult = new DataTable();
        string Url = "";
        using (var eeEF = _dbSrv.CreateExecutionEngine(ConnStringEnum.EasyFlowConnString))
        {
            DataTable dtUrl = new DataTable();
            var sqlParams = new
            {
            };

            var sql = string.Format(@"
                select sysba002 from sysba 
                where sysba001='HRCustomerSoapUrl'
                ");
            dtUrl = eeEF.ExecuteDataTable(sql, null);
            Url = dtUrl.AsEnumerable().Select(x => x.Field<string>("sysba002")).FirstOrDefault();
        }

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParams = new
            {
                CoCode = cocode,
                FormInstID = formInstID
            };

            var sql = string.Format(@"
                select a.CoCode as cocode, CONVERT(nvarchar(6), GETDATE(), 112) as yyyymm, CONVERT(nvarchar(8), b.SDateTime, 112) as doc_date,
		                a.FormInstID as doc_no, a.AssiEmpNo as empno,
		                a.AssiDeptNo as deptno, a.Amount as amount, CONVERT(nvarchar(8), b.XDateTime, 112) as xdate,
		                b.XUser as xuser, CONVERT(nvarchar(8), b.XDateTime, 24) as xtime
                from TOPCO_BPM.dbo.FRM120_D1 a
                inner join TOPCO_BPM.dbo.APP_EFORM_COMMON b on b.TaskID = a.TaskID
                where a.CoCode = @CoCode' and a.FormInstID = @FormInstID

                ");

            dtResult = ee.ExecuteDataTable(sql, sqlParams);

            WebServiceHelper wsHelper = new WebServiceHelper();
            foreach (DataRow row in dtResult.Rows)
            {
                string postdata = string.Empty;

                var inputData = new AddSalaryVarItem//class需與呼叫的WebService的function一樣
                {
                    pCocode = row["CoCode"].ToString().PadRight(3, 'X'),
                    pEmpCode = row["AssiEmpNo"].ToString(),
                    pYM = row["YM"].ToString(),
                    pDoc_type = "BPM120",
                    pDpc_no = row["FormInstID"].ToString(),
                    pKeyValue = row["Amount"].ToString()
                };

                #region 呼叫SOAP
                _logSrv.Log(LogLevel.Information, string.Format("{0}：{1}：{2}：", FORM_Name, "AddSalaryVarItem(呼叫的參數)", JsonConvert.SerializeObject(inputData)));
                bool postdataType = wsHelper.GetSoapXMLV12(inputData, out postdata);//產生呼叫的SOAP格式資料
                if (!postdataType) { _logSrv.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}：", FORM_Name, "GetSoapXMLV12", "參數轉XML格式產生失敗!!")); return false; }

                //呼叫postAPI取得WebService的回傳XML資料
                var postAPIResult = string.Empty;
                _logSrv.Log(LogLevel.Information, string.Format("{0}：{1}：{2}：", FORM_Name, "AddSalaryVarItem(參數轉XML格式)", postdata));
                var postapi = _commonSrv.PostAPI(loginUser.UserID, loginUser.UserPwd, Url, postdata, out postAPIResult);//PostAPI呼叫Service
                _logSrv.Log(LogLevel.Information, string.Format("{0}：{1}：{2}：", FORM_Name, "AddSalaryVarItem(接收PostAPI資料)", postAPIResult));
                if (!postapi) { _logSrv.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}：", FORM_Name, "PostAPI", "PostAPI呼叫失敗!!")); return false; }

                //取得回傳資料解析為JSON
                string jsonResult = string.Empty;//XML轉換為JSON資料
                bool jsonType = wsHelper.ParseSoapToJsonV12(postAPIResult, out jsonResult);
                _logSrv.Log(LogLevel.Information, string.Format("{0}：{1}：{2}：", FORM_Name, "AddSalaryVarItem(XML轉JSON資料)", jsonResult));
                if (!jsonType) { _logSrv.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}：", FORM_Name, "ParseSOAPToJsonV12", "Response轉JSON解析失敗!!")); return false; }

                #endregion

                #region 組合成自訂的前端JS資料格式
                JObject JO = JObject.Parse(jsonResult);
                if (JO == null && !JO.ContainsKey("string")) return false;
                JArray jArray = JArray.Parse(JO["string"].ToString());
                if (jArray.Count < 2) return false;

                list.Add(SetResultFormat(row["AssiEmpNo"].ToString(), jArray[0].ToString(), jArray[1]));  //轉換成使用格式

                #endregion
            }
        }

        return JsonConvert.SerializeObject(list);
    }

    /// <summary>
    /// 其他公司(非建越H或建越台中H01),新增至薪資系統扣薪檔(DSB021)
    /// 歸檔以每位輔導員合計金額, 呼叫寫入HRM員工浮動薪資檔
    /// </summary>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public object InsertHRMByOther(Form120Data formData, UserInfoModel loginUser, string cocode, string formInstID)
    {
        object objResult = false;
        Dictionary<string, object> dictJson = new Dictionary<string, object>();
        List<object> list = new List<object>();
        DataTable dtResult = new DataTable();
        string Url = "";
        using (var eeEF = _dbSrv.CreateExecutionEngine(ConnStringEnum.EasyFlowConnString))
        {
            DataTable dtUrl = new DataTable();
            var sqlParams = new
            {
            };

            var sql = string.Format(@"
                select sysba002 from sysba 
                where sysba001='HRCustomerSoapUrl_SB'
                ");
            dtUrl = eeEF.ExecuteDataTable(sql, null);
            Url = dtUrl.AsEnumerable().Select(x => x.Field<string>("sysba002")).FirstOrDefault();
        }

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParams = new
            {
                CoCode = cocode,
                FormInstID = formInstID
            };

            var sql = string.Format(@"
                select a.CoCode as cocode, CONVERT(nvarchar(6), GETDATE(), 112) as yyyymm, CONVERT(nvarchar(8), b.SDateTime, 112) as doc_date,
		                a.FormInstID as doc_no, a.AssiEmpNo as empno,
		                a.AssiDeptNo as deptno, a.Amount as amount, CONVERT(nvarchar(8), b.XDateTime, 112) as xdate,
		                b.XUser as xuser, CONVERT(nvarchar(8), b.XDateTime, 24) as xtime
                from TOPCO_BPM.dbo.FRM120_D1 a
                inner join TOPCO_BPM.dbo.APP_EFORM_COMMON b on b.TaskID = a.TaskID
                where a.CoCode = @CoCode and a.FormInstID = @FormInstID
                ");

            dtResult = ee.ExecuteDataTable(sql, sqlParams);

            WebServiceHelper wsHelper = new WebServiceHelper();
            foreach (DataRow row in dtResult.Rows)
            {
                string postdata = string.Empty;

                var inputData = new AddSalaryDSB021//class需與呼叫的WebService的function一樣
                {
                    pCocode = row["CoCode"].ToString().PadRight(3, 'X'),
                    pEmpCode = row["AssiEmpNo"].ToString(),
                    pYM = row["YM"].ToString(),
                    pKeyValue = row["Amount"].ToString()
                };

                #region 呼叫SOAP
                _logSrv.Log(LogLevel.Information, string.Format("{0}：{1}：{2}：", FORM_Name, "AddSalaryDSB021(呼叫的參數)", JsonConvert.SerializeObject(inputData)));
                bool postdataType = wsHelper.GetSoapXMLV12(inputData, out postdata);//產生呼叫的SOAP格式資料
                if (!postdataType) { _logSrv.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}：", FORM_Name, "GetSoapXMLV12", "參數轉XML格式產生失敗!!")); return false; }

                //呼叫postAPI取得WebService的回傳XML資料
                var postAPIResult = string.Empty;
                _logSrv.Log(LogLevel.Information, string.Format("{0}：{1}：{2}：", FORM_Name, "AddSalaryDSB021(參數轉XML格式)", postdata));
                var postapi = _commonSrv.PostAPI(loginUser.UserID, loginUser.UserPwd, Url, postdata, out postAPIResult);//PostAPI呼叫Service
                _logSrv.Log(LogLevel.Information, string.Format("{0}：{1}：{2}：", FORM_Name, "AddSalaryDSB021(接收PostAPI資料)", postAPIResult));
                if (!postapi) { _logSrv.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}：", FORM_Name, "PostAPI", "PostAPI呼叫失敗!!")); return false; }

                //取得回傳資料解析為JSON
                string jsonResult = string.Empty;//XML轉換為JSON資料
                bool jsonType = wsHelper.ParseSoapToJsonV12(postAPIResult, out jsonResult);
                _logSrv.Log(LogLevel.Information, string.Format("{0}：{1}：{2}：", FORM_Name, "AddSalaryDSB021(XML轉JSON資料)", jsonResult));
                if (!jsonType) { _logSrv.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}：", FORM_Name, "ParseSOAPToJsonV12", "Response轉JSON解析失敗!!")); return false; }

                #endregion

                #region 組合成自訂的前端JS資料格式
                JObject JO = JObject.Parse(jsonResult);
                if (JO == null && !JO.ContainsKey("string")) return false;
                JArray jArray = JArray.Parse(JO["string"].ToString());
                if (jArray.Count < 2) return false;

                list.Add(SetResultFormat(row["AssiEmpNo"].ToString(), jArray[0].ToString(), jArray[1]));  //轉換成使用格式

                #endregion
            }
        }

        return JsonConvert.SerializeObject(list);
    }

    /// <summary>
    ///轉換成自訂的前端JS資料格式
    /// </summary>
    /// <param name="EmpNo"></param>
    /// <param name="Status"></param>
    /// <param name="Msg"></param>
    /// <returns></returns>
    private Dictionary<string, object> SetResultFormat(string AssiEmpNo, string Status, JToken jArray)
    {
        Dictionary<string, object> dicData = new Dictionary<string, object>();
        dicData.Add("AssiEmpNo", AssiEmpNo);
        dicData.Add("Status", Status);
        if (jArray.Type == JTokenType.Object)
        {
            dicData.Add("MSG", JsonConvert.DeserializeObject(jArray.ToString()));
        }
        else if (jArray.Type == JTokenType.String)
        {
            dicData.Add("MSG", jArray);
        }
        return dicData;
    }


    /// <summary>
    ///更新K2 SQL語法
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="AssiEmpNo"></param>
    /// <returns></returns>
    public bool UpdateK2(Form120Data formData, string DocNo, string AssiEmpNo, string EmpNo)
    {
        List<AssiEmpModel> dtResult = new List<AssiEmpModel>();

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
        {
            ee.BeginTransaction();
            try
            {
                var frm120_D1 = formData.FRM120_D1;
                foreach (var item in frm120_D1)
                {
                    if (string.IsNullOrEmpty(item.FormSource) || item.FormSource == "K2")
                    {
                        var sqlParams = new
                        {
                            DocNo = item.DocNo,
                            AssiEmpNo = item.AssiEmpNo,
                            EmpNo = item.EmpNo
                        };
                        var sql = string.Format(@"
                            update FRM085 set FormInstID_120 = NULL
                            where FormInstID = @DocNo and ApplyEmpno = @AssiEmpNo
		                            and NewEmpno = @EmpNo
                           ");
                        ee.Query<string>(sql, sqlParams);
                    }
                    else if (string.IsNullOrEmpty(item.FormSource) || item.FormSource == "BPM")
                    {
                        var sqlParams = new
                        {
                            DocNo = item.DocNo,
                            EmpNo = item.EmpNo
                        };
                        var sql = string.Format(@"
                            update FRM085 set FormInstID_120 = NULL
                            where FormInstID = @DocNo  and NewEmpno = @EmpNo 
                           ");
                        ee.Query<string>(sql, sqlParams);
                    }

                }

                ee.Commit();
                return true;
            }
            catch (Exception ex)
            {
                ee.Rollback();
                _logSrv.Log(LogLevel.Warning, string.Format("{0}{1}{2}", FORM_Name, "：", ex.ToString()));
                return false;
            }

        }
    }

    /// <summary>
    ///更新BPM SQL語法
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="AssiEmpNo"></param>
    /// <returns></returns>
    public bool UpdateBPM(Form120Data formData, string DocNo, string AssiEmpNo, string EmpNo)
    {
        List<AssiEmpModel> dtResult = new List<AssiEmpModel>();

        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            ee.BeginTransaction();
            try
            {
                var frm120_D1 = formData.FRM120_D1;
                foreach (var item in frm120_D1)
                {
                    var sqlParams = new
                    {
                        DocNo = item.DocNo,
                        EmpNo = item.EmpNo
                    };
                    var sql = string.Format(@"
                       update FRM085 set FormInstID_120 = NULL
                        where FormInstID = @DocNo  and NewEmpno = @EmpNo 
                    ");
                    ee.Query<string>(sql, sqlParams);
                }

                ee.Commit();
                return true;
            }
            catch (Exception ex)
            {
                ee.Rollback();
                _logSrv.Log(LogLevel.Warning, string.Format("{0}{1}{2}", FORM_Name, "：", ex.ToString()));
                return false;
            }

        }
    }





    #endregion







}