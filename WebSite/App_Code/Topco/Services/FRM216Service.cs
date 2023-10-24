using System;
using System.Collections.Generic;
using System.Data;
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
        var ccodeValue = formData.APP_EFORM_COMMON.Cocode;
        var bpChainId = "";
        var ApplyDeptNOValue = "";
        // 生產公司別ddlProdCompanyID、生產單位產線ddlProdDeptID

        //公司別J17且需求類別勾選調理品(PrepFood=1)時,由取得的生管角色(PmcID)、生管部門(PmcDeptID)，往上簽核至「supers-6(部經理級)
        //公司別J07且需求類別勾選水產品(chkAquaProd=1)時,取得的生管角色(PmcID)、生管部門(PmcDeptID)，往上簽核至「supers-4(副總經理級)
        //公司別J07且需求類別勾選水產品(chkAquaProd=1)時,取得的生管角色(PmcID)、生管部門(PmcDeptID)，往上簽核至「supers-4(副總經理級
        //公司別J07且需求類別勾選調理品(PrepFood=1)時,取得的生管角色(PmcID)、生管部門(PmcDeptID)，往上簽核至「supers-4(副總經理級)」
        List<int> pmcIds = new List<int>();
        if (formData.FRM216.PrepFood.Equals("1"))
        {
            //pmcIds = GetR2_PmcIDsInStation(ee);
            bpChainId = "supers-6";//公司別J17只會有B1央廚產線(R2表)

        }

        if (formData.APP_EFORM_COMMON.Cocode.StartsWith("T") || formData.APP_EFORM_COMMON.Cocode.StartsWith("Z") || formData.APP_EFORM_COMMON.Cocode.StartsWith("P"))
        {
            //if (formData.FRM001.AreaId.Equals("1"))
            //{
            //    bpChainId = "supers-3";
            //}
            //else if (formData.FRM001.AreaId.Equals("2"))
            //{
            //    bpChainId = "supers-1";
            //}
        }
        else if (formData.APP_EFORM_COMMON.Cocode.StartsWith("M"))
        {
            bpChainId = "supers-3";
        }
        else
        {
            bpChainId = "supers-1";
        }

        var nextUsers = _procSrv.GetFoodChainAllUsers(FORM_ID, formData.APP_EFORM_COMMON.Cocode, bpChainId, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
        if (string.IsNullOrEmpty(nextUsers)) return string.Empty;
        return nextUsers;
    }
    //B1央廚產線-調理品
    public string GetR2_PmcIDInStation(IExecutionEngine ee)
    {
        var sql = string.Format(@"
                SELECT PmcID
                FROM FRM216_R2
                WHERE (Location ='B1央廚產線') AND (Status = 'Y') AND (ProdLine ='PrepFood') AND (CoCode ='J17')
 ");
        var dataTable = ee.ExecuteDataTable(sql);

        if (dataTable.Rows.Count > 0)
        {
            var row = dataTable.Rows[0];
            if (row["PmcID"] != DBNull.Value)
            {
                return row["PmcID"].ToString();
            }
        }

        // 如果没有匹配的数据，您可以选择返回一个默认字符串，或者根据您的需求进行处理
        return string.Empty; // 或者其他适当的默认字符串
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
    //生產單位
    public DataTable GetProdDept(IExecutionEngine ee)
    {
        var sql = string.Format(@"
                        SELECT StoredValue, DisplayValue FROM FRM216_R1
                            WHERE (FieldID = 'ProdDeptID') AND (Status = 'Y')
                            ORDER BY OrderNo
         ");

        return ee.ExecuteDataTable(sql);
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


        
    