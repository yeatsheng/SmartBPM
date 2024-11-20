using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using Topco.DAL.Services.DB;
using Topco.Utility.Extends;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;
using System.Web.UI.WebControls;
using Newtonsoft.Json.Linq;
using iTextSharp.text;
using BPM.Client;
using System.Reflection.Emit;
using Topco.WebUserControls.MultiAutoComplete;
using System.ServiceModel.Activities;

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
                where cocode=:cocode and quitdate is null and estatus<>'3'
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
        DataTable dt = new DataTable();
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMDBConnString))
        {

            var sqlParams = new
            {
                CoCode = cocode
            };
            var sql = string.Format(@"
               with K2Data as
                (
	                SELECT NewEmpno as EmpNo, NewEmpName as EmpName, CONVERT(nvarchar(10), HireDate, 111) as HireDate, Months,
		                    ApplyEmpno as AssiEmpNo, ApplyEmpName as AssiEmpName, 1000 as Amount, FormInstId as DocNo, CONVERT(nvarchar(10), XDateTime, 111) as DocDate
	                FROM TOPCO_EFORM.dbo.FRM085
	                WHERE Status = 'FILED' AND FormInstID_120 is null 
			                and CONVERT(nvarchar(8), XDateTime, 112) >= CONVERT(nvarchar(8), DATEADD(month, -3, GETDATE()), 112)
                ),
                BPMData as
                (
	                SELECT a.NewEmpno as EmpNo, a.NewEmpName as EmpName, CONVERT(nvarchar(10), a.HireDate, 111) as HireDate, a.Months,
		                    c.ApplyEmpNo as AssiEmpNo, c.ApplyEmpName as AssiEmpName, 1000 as Amount, a.FormInstId as DocNo, CONVERT(nvarchar(10), c.XDateTime, 111) as DocDate
	                FROM TOPCO_BPM.dbo.FRM085 a
	                inner join BPMDB.dbo.BPMInstTasks b on b.TaskID = a.TaskID
	                inner join TOPCO_BPM.dbo.APP_EFORM_COMMON c on c.TaskID = a.TaskID 
	                WHERE b.State = 'Approved' AND a.FormInstID_120 is null 
			                and CONVERT(nvarchar(8), c.XDateTime, 112) >= CONVERT(nvarchar(8), DATEADD(month, -3, GETDATE()), 112)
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

            var result = ee.Query<FRM120_D1>(sql, sqlParams).ToList();
            dt = ProcessSourceData(result, cocode).ToDataTable<FRM120_D1>();

        }
        return dt;
    }

    /// <summary>
    /// 整理來源資料(起單、暫存)補足輔導人員到職日、輔導人員的輔導人數
    /// </summary>
    /// <param name="sourceData"></param>
    /// <param name="cocode"></param>
    /// <returns></returns>
    public List<FRM120_D1> ProcessSourceData(List<FRM120_D1> sourceData, string cocode)
    {
        List<FRM120_D1> outResult = new List<FRM120_D1>();
        if (sourceData != null && sourceData.Any())
        {
            List list = new List();
            //取得生活輔導員在該表單公司別中是否有資料SQL語法
            var AssiEmpNoList = string.Join("','", sourceData.Select(x => x.AssiEmpNo).ToList());
            var dtAssiEmpData = GetAssiEmpData(cocode, AssiEmpNoList);

            var filterSourceData = sourceData.Where(x => dtAssiEmpData.Any(y => x.AssiEmpNo == y.EMPNO));//排除生活輔導員公司別不等於該表單公司別的資料

            //補足生活輔導員的到職日
            filterSourceData.ToList().ForEach(x =>
            {
                var data = dtAssiEmpData.FirstOrDefault(y => y.EMPNO == x.AssiEmpNo);
                x.StartYear = "0";

                if (data != null)
                {
                    DateTime date = DateTime.ParseExact(data.HIREDATE, "yyyyMMdd", null);
                    x.StartYear = data.STARTYEAR;
                    x.AssiDeptNo = data.DEPTNO;
                    int startYear = 0;
                    if (int.TryParse(data.STARTYEAR, out startYear))
                    {
                        x.AssiHireDate = date.AddDays(-startYear).ToString();
                    }
                    else
                    {
                        _logSrv.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}：{3}", FORM_Name, "ProcessSourceData", data.STARTYEAR, "轉int失敗"));
                    }
                }
            });


            //排除輔導人員重複，與產生輔導人員輔導人數。
            var AssiQtySourceData = filterSourceData
                                        .GroupBy(item => item.AssiEmpNo)
                                        .SelectMany(group =>
                                            group.Select((item, index) => new
                                            {
                                                item.AssiEmpNo,
                                                item.EmpNo,
                                                item.Months,
                                                item.CoCode,
                                                AssiQty = index + 1  // 產生輔導人數流水號
                                            })
                                        )
                                        .ToList();
            //整理後的輔導人員資料(GroupBy和輔導人數) join 原始資料filterSourceData
            outResult = (from assiQtyData in AssiQtySourceData
                         join item in filterSourceData on new { assiQtyData.AssiEmpNo, assiQtyData.EmpNo,assiQtyData.Months } equals new { item.AssiEmpNo, item.EmpNo,item.Months}
                         select new FRM120_D1
                         {
                             CoCode = item.CoCode,
                             EmpNo = item.EmpNo,
                             EmpName = item.EmpName,
                             HireDate = item.HireDate,
                             Months = item.Months,
                             AssiEmpNo = item.AssiEmpNo,
                             AssiEmpName = item.AssiEmpName,
                             Amount = GetAmount(assiQtyData.AssiQty).ToString(),//計算後津貼獎金
                             DocNo = item.DocNo,
                             DocDate = item.DocDate,
                             FormSource = item.FormSource,
                             StartYear = item.StartYear,
                             AssiHireDate = item.AssiHireDate,
                             AssiQty = assiQtyData.AssiQty,
                             AssiDeptNo = item.AssiDeptNo
                         }).ToList();


        }
        return outResult;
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
            var sql = string.Format(@" 
                select * from dcd003$master 
                where estatus<>'3' and quitdate is null 
		                and empno in ('@AssiEmpNo') and cocode =:CoCode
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
    ///退件給申請人 
    ///更新K2 SQL語法
    ///更新BPM SQL語法
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="AssiEmpNo"></param>
    /// <returns></returns>
    public bool UpdateRecedeApplyData(List<FRM120_D1> formData)
    {
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.EFORMDBConnString))
        {
            ee.BeginTransaction();
            try
            {
                var frm120_D1 = formData;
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
                    if (string.IsNullOrEmpty(item.FormSource) || item.FormSource == "BPM")
                    {
                        var sqlParams = new
                        {
                            DocNo = item.DocNo,
                            EmpNo = item.EmpNo
                        };
                        var sql = string.Format(@"
                            update [TOPCO_BPM].[dbo].[FRM085] set FormInstID_120 = NULL 
                            where FormInstID = @DocNo and NewEmpno = @EmpNo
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
    /// FINISH關卡-取得須新增的明細資料SQL語法
    /// </summary>
    /// <param name="cocode"></param>
    /// <param name="formInstID"></param>
    /// <returns></returns>
    private DataTable GetD1SourceData(string cocode, string formInstID)
    {
        DataTable dt = new DataTable();
        //取得來源資料
        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            var sqlParams = new
            {
                CoCode = cocode,
                FormInstID = formInstID
            };

            var sql = string.Format(@"
                select a.CoCode as cocode, CONVERT(nvarchar(6), GETDATE(), 112) as yyyymm, CONVERT(nvarchar(8), b.SDateTime, 112) as doc_date,
                  a.FormInstID as doc_no, a.AssiEmpNo,
                  a.AssiDeptNo, a.Amount as amount, CONVERT(nvarchar(8), b.XDateTime, 112) as xdate,
                  b.XUser as xuser, CONVERT(nvarchar(8), b.XDateTime, 24) as xtime
                from TOPCO_BPM.dbo.FRM120_D1 a
                inner join TOPCO_BPM.dbo.APP_EFORM_COMMON b on b.TaskID = a.TaskID
                where a.CoCode = @CoCode and a.FormInstID = @FormInstID
                ");

            dt = ee.ExecuteDataTable(sql, sqlParams);
        }
        return dt;
    }

    /// <summary>
    /// 	建越H或建越台中H01, 新增至HRM
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="cocode"></param>
    /// <param name="formInstID"></param>
    /// <returns></returns>
    public object InsertHRM(Form120Data formData, string cocode, string formInstID)
    {
        DataTable dtResult = new DataTable();

        //取得來源資料
        dtResult = GetD1SourceData(cocode, formInstID);


        //輔導人員Sum補助津貼(Amount)
        var sumResult = dtResult.AsEnumerable().GroupBy(x => new
        {
            yyyymm = x.Field<string>("yyyymm"),
            cocode = x.Field<string>("cocode"),
            assiempno = x.Field<string>("AssiEmpNo"),
            doc_type = "BPM120",
            doc_no = x.Field<string>("doc_no")
        })
        .Select(x => new
        {
            pYM = x.Key.yyyymm,
            pCocode = x.Key.cocode,
            pEmpCode = x.Key.assiempno,
            pDoc_type = x.Key.doc_type,
            pDoc_no = x.Key.doc_no,
            pKeyValue = x.Sum(y => y.Field<int>("amount"))
        }).ToList();

        //產生呼叫的參數
        List<AddSalaryVarItemModel> listInputData = new List<AddSalaryVarItemModel>();
        foreach (var item in sumResult)
        {
            string postdata = string.Empty;
            AddSalaryVarItemModel addSalaryVarItem = new AddSalaryVarItemModel
            {
                pCocode = item.pCocode.PadRight(3, 'X'),
                pEmpCode = item.pEmpCode.ToString(),
                pYM = item.pYM.ToString(),
                pDoc_no = item.pDoc_no.ToString(),
                pDoc_type = "BPM120",
                pKeyValue = item.pKeyValue.ToString()
            };
            listInputData.Add(addSalaryVarItem);
        }

        string result = string.Empty;
        HRMWebService hRMWebService = new HRMWebService();
        bool checkType = hRMWebService.AddSalaryVarItem(listInputData, out result);
        if (!checkType) { _logSrv.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}", FORM_Name, "AddSalaryVarItem", "取得JSON失敗!!")); result = string.Empty; }

        return result;
    }

    /// <summary>
    /// 	其他公司(非建越H或建越台中H01),新增至薪資系統扣薪檔(DSB021)
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <param name="cocode"></param>
    /// <param name="formInstID"></param>
    /// <returns></returns>
    public object InsertHRMByOther(Form120Data formData, string cocode, string formInstID)
    {
        DataTable dtResult = new DataTable();

        //取得來源資料
        dtResult = GetD1SourceData(cocode, formInstID);

        //產生呼叫的參數
        List<AddSalaryDSB021> listInputData = new List<AddSalaryDSB021>();
        foreach (DataRow row in dtResult.Rows)
        {
            string postdata = string.Empty;
            AddSalaryDSB021 addSalaryDSB021Model = new AddSalaryDSB021
            {
                pCocode = row["cocode"].ToString().PadRight(3, 'X'),
                pEmpCode = row["AssiEmpNo"].ToString(),
                pDoc_type = "BPM120",
                pDoc_no = row["doc_no"].ToString(),
                pEmpDept= row["AssiDeptNo"].ToString(),
                pYM = row["yyyymm"].ToString(),
                pKeyValue = row["amount"].ToString()
            };
            listInputData.Add(addSalaryDSB021Model);
        }

        string result = string.Empty;
        HRMWebService hRMWebService = new HRMWebService();
        bool checkType = hRMWebService.AddSalaryDSB021(listInputData, out result);
        if (!checkType) { _logSrv.Log(LogLevel.Warning, string.Format("{0}：{1}：{2}", FORM_Name, "AddSalaryDSB021", "取得JSON失敗!!")); result = string.Empty; }

        return result;
    }


    #endregion

}