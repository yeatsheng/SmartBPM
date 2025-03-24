<%@ WebHandler Language="C#" Class="eForm023" %>

using System;
using System.Web;
using Topco.DAL.Services.DB;
using System.Collections.Generic;
using Newtonsoft.Json;
using Topco.DAL.Services.Encrypt;
using System.Linq;
using System.Text;
using Topco.DAL;
using System.IO;
using System.Web.UI;
using System.Web.SessionState;
using Topco.Utility.Services;
using System.Data;


public class eForm023 : YZServiceHandler
{

    private readonly FRM023Service _frmSrv;

    public eForm023()
    {
        _frmSrv = new FRM023Service(_dbSrv);
    }

    public object DoTransaction(HttpContext context)
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form023Data>();
        var result = new FRM023DestinationUser();
        var bpStation = GetBPstation();
        switch (bpStation)
        {
            default:
                result.DestinationUserC = _frmSrv.GetAllUsersInStationC(formData);
                var usersInStationC = _frmSrv.GetAllUsersInStationC(formData);
                result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData, usersInStationC);


                //result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                break;

                //case "":
                //    result.DestinationUserC = _frmSrv.GetAllUsersInStationC(formData);
                //    result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
                //    break;

                //case "Finish":
                //    break;
        }

        return result;
    }


    //取得erp保管人設定
    public object GetERPKeeper(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cocode = yz.GetString("cocode");
        var queryDesc = yz.GetString("queryDesc").Replace("(管制)", ""); // 去除 "(管制)"
        var keeper = yz.GetString("keeper");

        var result = _frmSrv.GetERPKeeper(cocode, queryDesc, keeper);

        return new
        {
            success = true,
            data = result,
        };


    }
    //取得舊印章處理方式(保留)管制類別所選明細
    public object GetOldSealTypeDetails(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cocode = yz.GetString("cocode");
        var queryDesc = yz.GetString("queryDesc").Replace("(管制)", ""); // 去除 "(管制)"
        //var keeper = yz.GetString("keeper");

        var result = _frmSrv.GetOldSealTypeDetail(cocode, queryDesc);

        return new
        {
            success = true,
            data = result,
        };


    }
    public void GetOldKeeperTest(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cacheName = yz.GetString("cacheName", "");
        var cocode = yz.GetString("cocode");
        var queryDesc = yz.GetString("queryDesc").Replace("(管制)", ""); // 去除 "(管制)"
        var keeper = yz.GetString("keeper"); 
        var ApplyScriptVal = yz.GetString("ApplyScriptVal");
        var dt = _frmSrv.GetOldKeeperChange(cocode, queryDesc, keeper,ApplyScriptVal);

        //if (queryDesc == "其他")
        //{
        //    dt = dt.AsEnumerable()
        //           .Where(row => row["keepuser"] != DBNull.Value)
        //           .CopyToDataTable();
        //}


        // 將 DataTable 存入 Session，便於後續操作
        HttpContext.Current.Session[cacheName] = dt;
    }

    //public object GetOldKeeper(HttpContext context)
    //{
    //    var yz = new YZRequest(context);
    //    var cocode = yz.GetString("cocode");
    //    var queryDesc = yz.GetString("queryDesc").Replace("(管制)", ""); // 去除 "(管制)"
    //    var keeper = yz.GetString("keeper");

    //    // 從服務獲取資料
    //    var result = _frmSrv.GetOldKeeperChange(cocode, queryDesc, keeper);

    //    // 從 DataTable 取出 asno 和 memo 欄位，並生成新的數據結構
    //    var data = result.AsEnumerable().Select(row => new
    //    {
    //        asno = row.Field<string>("asno"),
    //        memo = row.Field<string>("memo")
    //    }).ToArray();

    //    // 返回 JSON 物件
    //    return new
    //    {
    //        success = true,
    //        data = data,
    //    };
    //}

    //取得erp保管人姓名
    public object GetERPKeeperNo(HttpContext context)
    {
        var yz = new YZRequest(context);
        var formData = yz.GetFromPostData<Form023Data>();
        var cocode = yz.GetString("cocode");
        var queryDesc = yz.GetString("queryDesc").Replace("(管制)", ""); // 去除 "(管制)"
        var keeper = yz.GetString("keeper");

        // 调用 SERVICE.CS 中的方法获取 KeeperInfo
        var keeperInfo = _frmSrv.GetERPKeeperNo(cocode, queryDesc, keeper);

        return new
        {
            success = true,
            keeperUserName = keeperInfo.EmpName,
            keeperVal = keeperInfo.KeeperVal
        };
    }
    public object GetERPdfx075Keepuser(HttpContext context)
    {
        var yz = new YZRequest(context);
        var formData = yz.GetFromPostData<Form023Data>();
        var cocode = yz.GetString("cocode");
        var queryDesc = yz.GetString("queryDesc").Replace("(管制)", ""); // 去除 "(管制)"
        //var keeper = yz.GetString("keeper");

        // 调用 SERVICE.CS 中的方法获取 KeeperInfo
        var keeperInfoNo = _frmSrv.Getdfx075Keepuser(cocode, queryDesc);

        return new
        {
            success = true,
            //keeperUserName = keeperInfoNo.EmpName,
            keeperVal = keeperInfoNo.Keepuser
        };
    }

    // 伺服器端的 Handlers
    public object GetUserNames(HttpContext context) {

        var yz = new YZRequest(context);
        var formData = yz.GetFromPostData<Form023Data>();
        var cocode = yz.GetString("cocode");
        var empno = yz.GetString("Empno");
        var keepuser = yz.GetString("keepuser");

        var empName = _frmSrv.GetEmployeeName(cocode, empno); // 獲取員工名稱
        var keepUserName = _frmSrv.GetEmployeeName(cocode, keepuser); // 獲取保管員名稱

        // 返回兩個名稱的物件
        return new { success = true, EmpName = empName, KeepUserName = keepUserName };
    }
    //取得財務長CFO角色(MemberEmpNo)寫入主表CFO欄位
    public object GetMemberEmpNo(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cocode = yz.GetString("cocode");

        // 獲取BPRoleID = 'CFO'的MemberEmpNo
        var CFOmemberEmpNo = _frmSrv.GetMemberEmpNo(cocode);

        // 獲取BPRoleID = 'CFO_Keeper'的MemberEmpNo
        var CFOKeepermemberEmpNo = _frmSrv.GetCFOKeeperMemberEmpNo(cocode);

        return new
        {
            success = true,
            CFO = CFOmemberEmpNo,
            CFO_Keeper = CFOKeepermemberEmpNo
        };
    }

    public object Updatedfx075 (HttpContext context)
    {
        var yz = new YZRequest(context);
        var cocode = yz.GetString("cocode");
        var OldSealTypeName = yz.GetString("OldSealTypeName");
        var OldASNO = yz.GetString("OldASNO");

        _frmSrv.Updatedfx075(OldSealTypeName, cocode, OldASNO);
        return "OK";

    }
    public object Updatedfx075Asstatus(HttpContext context)
    {
        var yz = new YZRequest(context);
        var FormInstID = yz.GetString("FormInstID");
        var cocode = yz.GetString("cocode");
        var OldSealTakeDate = yz.GetString("OldSealTakeDate");
        var OldASNO = yz.GetString("OldASNO");

        _frmSrv.UpdateSetAsstatus(FormInstID, cocode, OldASNO,OldSealTakeDate);
        return "OK";

    }
    public object GetSealExclude(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cocode = yz.GetString("cocode");
        var sealType = yz.GetString("sealtype");
        var sealNo = yz.GetString("sealno");
        var sealName = yz.GetString("sealname");
        var keeper = yz.GetString("keeper");

        string sealExclude = _frmSrv.GetSealExclude(cocode, sealType, sealNo, sealName, keeper);

        return new
        {
            success = true,
            SealExclude = sealExclude
        };
    }
    public object GetOldSealTypeUseSealExclude(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cocode = yz.GetString("cocode");
        var sealType = yz.GetString("sealtype");
        var sealNo = yz.GetString("sealno");
        //var sealName = yz.GetString("sealname");
        //var keeper = yz.GetString("keeper");

        string sealExclude = _frmSrv.GetSealExcludeOldSealTypeUse(cocode, sealType, sealNo);

        return new
        {
            success = true,
            SealExclude = sealExclude
        };
    }
    public object GetSealNo(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cocode = yz.GetString("cocode");
        var sealType = yz.GetString("sealtype");
        var sealName = yz.GetString("sealname");

        // 從 FRM023_R1 取得 SealNo
        string sealNo = _frmSrv.GetSealNo(cocode, sealType, sealName);

        // 使用取得的 SealNo 和 cocode 檢查 FRM023_R3 中是否有符合的資料
        string existenceResult = _frmSrv.CheckSealNoExistsInFRM023_R3(sealNo, cocode);

        return new
        {
            success = true,
            result = existenceResult, // "Y" 或 "N"
            sealNo = sealNo // 回傳取得的 SealNo 值
        };
    }
    public object GetInChargePersonNo(HttpContext context)
    {
        var yz = new YZRequest(context);
        var departmentID = yz.GetString("DepartmentID");


        // 從 FRM023_R1 取得 SealNo
        string InChargePersonNoVal = _frmSrv.GetInChargePersonNo_R2(departmentID);

        // 使用取得的 SealNo 和 cocode 檢查 FRM023_R3 中是否有符合的資料
        // string existenceResult = _frmSrv.GetInChargePersonNo_R2(sealNo, cocode);

        return new
        {
            success = true,
            InChargePersonNo = InChargePersonNoVal // 回傳取得的 SealNo 值
        };
    }
    public object GetR1NewCompany(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cocode = yz.GetString("cocode");
        var sealType = yz.GetString("sealtype");
        var sealName = yz.GetString("sealname");

        // 從 FRM023_R1 取得 NewCompanyUse
        string newCompanyUse = _frmSrv.GetNewCompanyUse(cocode, sealType, sealName);

        // 使用取得的 SealNo 和 cocode 檢查 FRM023_R3 中是否有符合的資料
        //string existenceResult = _frmSrv.CheckSealNoExistsInFRM023_R3(sealNo, cocode);

        return new
        {
            success = true,
            //result = existenceResult, // "Y" 或 "N"
            NewCompanyUse = newCompanyUse
        };
    }


    public object GetFRM023R1Value(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cocode = yz.GetString("cocode");
        var sealType = yz.GetString("sealtype");
        var sealName = yz.GetString("sealname");

        // 呼叫 GetFRM023R1 方法以獲取資料表
        DataTable dt = _frmSrv.GetFRM023R1(cocode, sealType, sealName);

        if (dt != null && dt.Rows.Count > 0)
        {
            // 創建一個物件以包含查詢結果
            var resultList = new List<object>();

            foreach (DataRow row in dt.Rows)
            {
                resultList.Add(new
                {
                    SealNo = row["SealNo"].ToString(),
                    Keeper = row["Keeper"].ToString()
                });
            }

            // 返回結果作為 JSON 格式
            return new { Status = "Success", Data = resultList };
        }
        else
        {
            // 若無資料則回傳空的結果
            return new { Status = "NoData", Message = "No matching records found." };
        }
    }

    public object GetEmployeeNo(HttpContext context)
    {
        var yz = new YZRequest(context);
        var cocode = yz.GetString("cocode");
        var KeeperName = yz.GetString("KeeperName");
        //var sealName = yz.GetString("sealname");

        // 從 FRM023_R1 取得 SealNo
        string empNo = _frmSrv.GetEmployeeNo(cocode, KeeperName);

        // 使用取得的 SealNo 和 cocode 檢查 FRM023_R3 中是否有符合的資料
        //tring existenceResult = _frmSrv.CheckSealNoExistsInFRM023_R3(sealNo, cocode);

        return new
        {
            success = true,
            result = empNo, // "Y" 或 "N"
            empno = empNo // 回傳取得的 SealNo 值
        };
    }

}
