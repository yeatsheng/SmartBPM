using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using Topco.DAL.Services.DB;

/// <summary>
/// FRM216Service 的摘要描述
/// </summary>
public class FRM216Service
{
    private readonly IDbService _dbSrv;
    private readonly ProcessService _procSrv;
    private readonly SharedService _sharedSrv;
    private const string FORM_ID = "216";
    public FRM216Service(IDbService dbSrv)
    {
        _dbSrv = dbSrv;
        _procSrv = new ProcessService();
        _sharedSrv = new SharedService();
    }
    /// <summary>
    /// 取得階層主管的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <param name="loginUser"></param>
    /// <returns></returns> 
    public string GetAllUsersInStationD(Form216Data formData)
    {
        var bpChainId = "supers-5";
        var appendUserId = "";
        var cocodeuse = formData.FRM216.ProdCompanyID;//此表單抓取公司別欄位

        /*var chairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "Chairman");*/
        var chairman = _procSrv.GetBPRoleUser(cocodeuse, "Chairman");//COCODE改成畫面公司別ReqCompany
        //var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo, appendUserId);
        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, cocodeuse, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo, appendUserId);

        var PrepFood = formData.FRM216.PrepFood;
        var ProdDeptID = formData.FRM216.ProdDeptID;//生產單位
        //把ApplyDeptNO替換成生管部門(PmcDeptID)、APP_EFORM_COMMON.ApplyEmpNoc換成生管角色(PmcID)
        // 生產公司別ddlProdCompanyID、生產單位產線ddlProdDeptID(ProdDeptID=1,彌陀)(ProdDeptID=龍德)

        //公司別J17且需求類別勾選調理品(PrepFood=1)時,由取得的生管角色(PmcID)、生管部門(PmcDeptID)，往上簽核至「supers-6(部經理級)
        if (formData.FRM216.PrepFood.Equals("1") && formData.FRM216.ProdCompanyID.Equals("J17"))
        {
            var pmcInfo = GetB1PrepFoodJ17Pmc();
            var PmcID = pmcInfo.PmcID;
            var PmcDeptID = pmcInfo.PmcDeptID;
            bpChainId = "supers-6";
            nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, cocodeuse, bpChainId, PmcDeptID, PmcID, appendUserId);
        }
        //公司別J07且需求類別勾選水產品(chkAquaProd=1)時,取得的生管角色(PmcID)、生管部門(PmcDeptID)，往上簽核至「supers-4(副總經理級)
        if (formData.FRM216.AquaProd.Equals("1") && formData.FRM216.ProdCompanyID.Equals("J07") && formData.FRM216.ProdDeptID.Equals("2")) {
            var pmcInfo = GetLongAquaProdJ07Pmc();
            var PmcID = pmcInfo.PmcID;
            var PmcDeptID = pmcInfo.PmcDeptID;
            bpChainId = "supers-4";
            nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, cocodeuse, bpChainId, PmcDeptID, PmcID, appendUserId);
        }
        //公司別J07且需求類別勾選水產品(chkAquaProd=1)時,取得的生管角色(PmcID)、生管部門(PmcDeptID)，往上簽核至「supers-4(副總經理級
        if (formData.FRM216.AquaProd.Equals("1") && formData.FRM216.ProdCompanyID.Equals("J07") && formData.FRM216.ProdDeptID.Equals("1"))
        {
            var pmcInfo = GetMidoAquaProdJ07Pmc();
            var PmcID = pmcInfo.PmcID;
            var PmcDeptID = pmcInfo.PmcDeptID;
            bpChainId = "supers-4";
            nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, cocodeuse, bpChainId, PmcDeptID, PmcID, appendUserId);
        }
        //公司別J07且需求類別勾選調理品(PrepFood=1)時,取得的生管角色(PmcID)、生管部門(PmcDeptID)，往上簽核至「supers-4(副總經理級)」
        if (formData.FRM216.PrepFood.Equals("1") && formData.FRM216.ProdCompanyID.Equals("J07"))
        {
            var pmcInfo = GetMidoPrepFoodJ07Pmc();
            var PmcID = pmcInfo.PmcID;
            var PmcDeptID = pmcInfo.PmcDeptID;
            bpChainId = "supers-4";
            nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, cocodeuse, bpChainId, PmcDeptID, PmcID, appendUserId);
        }

        //var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo, appendUserId);
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
   


        //List<int> pmcIds = new List<int>();
        //if (formData.FRM216.PrepFood.Equals("1"))
        //{
        //    //pmcIds = GetR2_PmcIDsInStation(ee);
        //    bpChainId = "supers-6";//公司別J17只會有B1央廚產線(R2表)

        //}

       


    }
    //B1央廚產線-調理品
    public B1PrepFoodJ17Info GetB1PrepFoodJ17Pmc()
    {

        try
        {
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
            {
                string sql = @"
                SELECT PmcID, PmcDeptID
                FROM FRM216_R2
                WHERE (Location = @Location) AND (Status = @Status) AND (ProdLine = @ProdLine) AND (CoCode = @CoCode)";

            var parameters = new Dictionary<string, object>
            {
                { "@Location", "B1央廚產線" },
                { "@Status", "Y" },
                { "@ProdLine", "PrepFood" },
                { "@CoCode", "J17" }
            };

                var dataTable = ee.ExecuteDataTable(sql, parameters);

                if (dataTable.Rows.Count > 0)
                {
                    var row = dataTable.Rows[0];
                    if (row["PmcID"] != DBNull.Value && row["PmcDeptID"] != DBNull.Value)
                    {
                        return new B1PrepFoodJ17Info
                        {
                            PmcID = row["PmcID"].ToString(),
                            PmcDeptID = row["PmcDeptID"].ToString()
                        };
                    }
                }
            }
        }
        catch (Exception ex)
        {
            // 处理异常，例如记录日志或报告错误
        }

        return new B1PrepFoodJ17Info
        {
            PmcID = string.Empty,
            PmcDeptID = string.Empty
        }; // 如果没有匹配的数据或发生异常，返回默认值
    }

    public class B1PrepFoodJ17Info
    {
        public string PmcID { get; set; }
        public string PmcDeptID { get; set; }
    }



    //龍德廠-水產品
    public LongAquaProdJ07Info GetLongAquaProdJ07Pmc()
    {

        try
        {
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
            {
                string sql = @"
                SELECT PmcID, PmcDeptID
                FROM FRM216_R2
                WHERE (Location = @Location) AND (Status = @Status) AND (ProdLine = @ProdLine) AND (CoCode = @CoCode)";

                var parameters = new Dictionary<string, object>
            {
                { "@Location", "龍德廠" },
                { "@Status", "Y" },
                { "@ProdLine", "AquaProd" },
                { "@CoCode", "J07" }
            };

                var dataTable = ee.ExecuteDataTable(sql, parameters);

                if (dataTable.Rows.Count > 0)
                {
                    var row = dataTable.Rows[0];
                    if (row["PmcID"] != DBNull.Value && row["PmcDeptID"] != DBNull.Value)
                    {
                        return new LongAquaProdJ07Info
                        {
                            PmcID = row["PmcID"].ToString(),
                            PmcDeptID = row["PmcDeptID"].ToString()
                        };
                    }
                }
            }
        }
        catch (Exception ex)
        {
            // 处理异常，例如记录日志或报告错误
        }

        return new LongAquaProdJ07Info
        {
            PmcID = string.Empty,
            PmcDeptID = string.Empty
        }; // 如果没有匹配的数据或发生异常，返回默认值
    }

    public class LongAquaProdJ07Info
    {
        public string PmcID { get; set; }
        public string PmcDeptID { get; set; }
    }


    //彌陀廠-水產品
    public MidoAquaProdJ07Info GetMidoAquaProdJ07Pmc()
    {

        try
        {
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
            {
                string sql = @"
                SELECT PmcID, PmcDeptID
                FROM FRM216_R2
                WHERE (Location = @Location) AND (Status = @Status) AND (ProdLine = @ProdLine) AND (CoCode = @CoCode)";

                var parameters = new Dictionary<string, object>
            {
                { "@Location", "彌陀廠" },
                { "@Status", "Y" },
                { "@ProdLine", "AquaProd" },
                { "@CoCode", "J07" }
            };

                var dataTable = ee.ExecuteDataTable(sql, parameters);

                if (dataTable.Rows.Count > 0)
                {
                    var row = dataTable.Rows[0];
                    if (row["PmcID"] != DBNull.Value && row["PmcDeptID"] != DBNull.Value)
                    {
                        return new MidoAquaProdJ07Info
                        {
                            PmcID = row["PmcID"].ToString(),
                            PmcDeptID = row["PmcDeptID"].ToString()
                        };
                    }
                }
            }
        }
        catch (Exception ex)
        {
            // 处理异常，例如记录日志或报告错误
        }

        return new MidoAquaProdJ07Info
        {
            PmcID = string.Empty,
            PmcDeptID = string.Empty
        }; // 如果没有匹配的数据或发生异常，返回默认值
    }

    public class MidoAquaProdJ07Info
    {
        public string PmcID { get; set; }
        public string PmcDeptID { get; set; }
    }


    //彌陀廠-調理品
    public MidoPrepFoodJ07Info GetMidoPrepFoodJ07Pmc()
    {

        try
        {
            using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
            {
                string sql = @"
                SELECT PmcID, PmcDeptID
                FROM FRM216_R2
                WHERE (Location = @Location) AND (Status = @Status) AND (ProdLine = @ProdLine) AND (CoCode = @CoCode)";

                var parameters = new Dictionary<string, object>
            {
                { "@Location", "彌陀廠" },
                { "@Status", "Y" },
                { "@ProdLine", "PrepFood" },
                { "@CoCode", "J07" }
            };

                var dataTable = ee.ExecuteDataTable(sql, parameters);

                if (dataTable.Rows.Count > 0)
                {
                    var row = dataTable.Rows[0];
                    if (row["PmcID"] != DBNull.Value && row["PmcDeptID"] != DBNull.Value)
                    {
                        return new MidoPrepFoodJ07Info
                        {
                            PmcID = row["PmcID"].ToString(),
                            PmcDeptID = row["PmcDeptID"].ToString()
                        };
                    }
                }
            }
        }
        catch (Exception ex)
        {
            // 处理异常，例如记录日志或报告错误
        }

        return new MidoPrepFoodJ07Info
        {
            PmcID = string.Empty,
            PmcDeptID = string.Empty
        }; // 如果没有匹配的数据或发生异常，返回默认值
    }

    public class MidoPrepFoodJ07Info
    {
        public string PmcID { get; set; }
        public string PmcDeptID { get; set; }
    }

    /// <summary>
    /// 取得相關會簽人員的簽核資訊
    /// </summary>
    /// <param name="formData"></param>
    /// <returns></returns>
    public string GetAllUsersInStationB(Form216Data formData)
    {
        var nextUser = _procSrv.GetBPCoSignAllUsers(formData.APP_EFORM_COSIGN, formData.APP_EFORM_COMMON.IsCosignByAdd);
        if (string.IsNullOrEmpty(nextUser)) return string.Empty;
        return nextUser;
    }


    //生產公司別
    public DataTable GetProdCompany(IExecutionEngine ee)
    {
        var sql = string.Format(@"
                        SELECT StoredValue, DisplayValue FROM FRM216_R1
                            WHERE (FieldID = 'ProdCompanyID') AND (Status = 'Y')
                            ORDER BY OrderNo
         ");

        return ee.ExecuteDataTable(sql);
    }

    //生產單位調整
    public DataTable GetProdDept(string Cocode)
    {
        var sql = string.Format(@"
                        SELECT StoredValue, DisplayValue FROM FRM216_R1
                    WHERE (FieldID = 'ProdDeptID') AND (Status = 'Y') 
				 and useCocode = '{0}'
               ORDER BY OrderNo
", Cocode);


        using (var ee = _dbSrv.CreateExecutionEngine(ConnStringEnum.BPMFORMDBConnString))
        {
            return ee.ExecuteDataTable(sql);
        }
    }


    //GetProdDept
    public DataTable GetMatSource(IExecutionEngine ee)
    {
        var sql = string.Format(@"
                        SELECT StoredValue, DisplayValue FROM FRM216_R1
                            WHERE (FieldID = 'MatSource') AND (Status = 'Y')
                            ORDER BY OrderNo
         ");

        return ee.ExecuteDataTable(sql);
    }

    //水產加工CAS需求
    public DataTable GetAquaProdCASReq(IExecutionEngine ee)
    {
        var sql = string.Format(@"
                        SELECT StoredValue, DisplayValue FROM FRM216_R1
                            WHERE (FieldID = 'AquaProdCASReq') AND (Status = 'Y')
                            ORDER BY OrderNo
         ");

        return ee.ExecuteDataTable(sql);
    }
    //計價單位
    public DataTable GetPriceUnit(IExecutionEngine ee)
    {
        var sql = string.Format(@"
                        SELECT StoredValue, DisplayValue FROM FRM216_R1
                            WHERE (FieldID = 'PriceUnit') AND (Status = 'Y')
                            ORDER BY OrderNo
         ");

        return ee.ExecuteDataTable(sql);
    }
    //調理品加工CAS需求
    public DataTable GetPrepFoodCASReq(IExecutionEngine ee)
    {
        var sql = string.Format(@"
                        SELECT StoredValue, DisplayValue FROM FRM216_R1
                            WHERE (FieldID = 'PrepFoodCASReq') AND (Status = 'Y')
                            ORDER BY OrderNo
         ");

        return ee.ExecuteDataTable(sql);
    }
    //客供原料
    public DataTable GetCustMat(IExecutionEngine ee)
    {
        var sql = string.Format(@"
                        SELECT StoredValue, DisplayValue FROM FRM216_R1
                            WHERE (FieldID = 'CustMat') AND (Status = 'Y')
                            ORDER BY OrderNo
         ");

        return ee.ExecuteDataTable(sql);
    }
    //客供包材
    public DataTable GetCustPack(IExecutionEngine ee)
    {
        var sql = string.Format(@"
                        SELECT StoredValue, DisplayValue FROM FRM216_R1
                            WHERE (FieldID = 'CustPack') AND (Status = 'Y')
                            ORDER BY OrderNo
         ");

        return ee.ExecuteDataTable(sql);
    }
    //產品溫層
    public DataTable GetProdTempZone(IExecutionEngine ee)
    {
        var sql = string.Format(@"
                        SELECT StoredValue, DisplayValue FROM FRM216_R1
                            WHERE (FieldID = 'ProdTempZone') AND (Status = 'Y')
                            ORDER BY OrderNo
         ");

        return ee.ExecuteDataTable(sql);
    }
    //客供標籤
    public DataTable GetCustLabel(IExecutionEngine ee)
    {
        var sql = string.Format(@"
                        SELECT StoredValue, DisplayValue FROM FRM216_R1
                            WHERE (FieldID = 'CustLabel') AND (Status = 'Y')
                            ORDER BY OrderNo
         ");

        return ee.ExecuteDataTable(sql);
    }
    //八大
    public DataTable GetEightNutri(IExecutionEngine ee)
    {
        var sql = string.Format(@"
                        SELECT StoredValue, DisplayValue FROM FRM216_R1
                            WHERE (FieldID = 'EightNutri') AND (Status = 'Y')
                            ORDER BY OrderNo
         ");

        return ee.ExecuteDataTable(sql);
    }
    //內銷/外銷
    public DataTable GetSalesType(IExecutionEngine ee)
    {
        var sql = string.Format(@"
                        SELECT StoredValue, DisplayValue FROM FRM216_R1
                            WHERE (FieldID = 'SalesType') AND (Status = 'Y')
                            ORDER BY OrderNo
         ");

        return ee.ExecuteDataTable(sql);
    }
    //內袋包材
    public DataTable GetBagMat(IExecutionEngine ee)
    {
        var sql = string.Format(@"
                        SELECT StoredValue, DisplayValue FROM FRM216_R1
                            WHERE (FieldID = 'InnerBagMat') AND (Status = 'Y')
                            ORDER BY OrderNo
         ");
        return ee.ExecuteDataTable(sql);
    }
    //托盤
    public DataTable GetTray(IExecutionEngine ee)
    {
        var sql = string.Format(@"
                        SELECT StoredValue, DisplayValue FROM FRM216_R1
                            WHERE (FieldID = 'Tray') AND (Status = 'Y')
                            ORDER BY OrderNo
         ");
        return ee.ExecuteDataTable(sql);
    }
    //標籤種類
    public DataTable GetLabelType(IExecutionEngine ee)
    {
        var sql = string.Format(@"
                        SELECT StoredValue, DisplayValue FROM FRM216_R1
                            WHERE (FieldID = 'LabelType') AND (Status = 'Y')
                            ORDER BY OrderNo
         ");
        return ee.ExecuteDataTable(sql);
    }
    public DataTable GetQtyOrPack(IExecutionEngine ee)
    {
        var sql = string.Format(@"
                        SELECT StoredValue, DisplayValue FROM FRM216_R1
                            WHERE (FieldID = 'QtyOrPack') AND (Status = 'Y')
                            ORDER BY OrderNo
         ");
        return ee.ExecuteDataTable(sql);
    }
    public DataTable GetForeignPackMatID(IExecutionEngine ee)
    {
        var sql = string.Format(@"
                        SELECT StoredValue, DisplayValue FROM FRM216_R1
                            WHERE (FieldID = 'ForeignPackMat') AND (Status = 'Y')
                            ORDER BY OrderNo
         ");
        return ee.ExecuteDataTable(sql);
    }
    public DataTable GetForeignLabelID(IExecutionEngine ee)
    {
        var sql = string.Format(@"
                        SELECT StoredValue, DisplayValue FROM FRM216_R1
                            WHERE (FieldID = 'ForeignLabel') AND (Status = 'Y')
                            ORDER BY OrderNo
         ");
        return ee.ExecuteDataTable(sql);
    }
    


}


        
    