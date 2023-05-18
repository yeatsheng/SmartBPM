<%@ WebHandler Language="C#" Class="eForm010" %>

using System;
using System.Web;
using Topco.DAL.Services.DB;
using System.Collections.Generic;
using Newtonsoft.Json;
using Topco.DAL.Services.Encrypt;
using System.Linq;
using System.Text;
using Topco.DAL;
using Topco.Utility.Services;
using System.Data;

public class eForm010 : YZServiceHandler
{
    private readonly IMsgService _msgSrv;
    private readonly FRM010Service _frmSrv;
    private readonly ProcessService _processSrv;

    public eForm010()
    {
        _msgSrv = new MsgService();
        _frmSrv = new FRM010Service(_dbSrv);
        _processSrv = new ProcessService();
    }

    public object DoTransaction(HttpContext context)//控制流程，另一檔案FRM010DestinationUser裡控制
    {
        var yzReq = new YZRequest(context);
        var formData = yzReq.GetFromPostData<Form010Data>(); //Form010Data強行別的class去接，formData可以接到全部的資料，表、名稱、欄位
        var result = new FRM010DestinationUser(); //關卡相關
        var bpStation = GetBPstation(); //GetBPstation會告訴你當前再哪關卡
        result.BpStation = bpStation;
        switch (bpStation)
        {
            case "A":
                //     result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                break;
            case "Finish":
                break;
            default:
                //result.DestinationUserD = _frmSrv.GetAllUsersInStationD(formData);
                //    result.DestinationUserB = _frmSrv.GetAllUsersInStationB(formData);
                break;
        }

        return result;
    }

    /// <summary>
    /// 取得文件信質
    /// </summary>
    /// <param name="context"></param>
    /// <returns></returns>
    public string GetDocumentType(HttpContext context)
    {
        
        var coCode = context.Request.QueryString["cocode"];
        var sealTypeId = context.Request.QueryString["SealTypeid"];

        DataTable DocumentTypeDT =_frmSrv.GetDocumentType(coCode,sealTypeId);

        string tResult = "";

        if (DocumentTypeDT.Rows.Count > 0)
        {
            for (int i = 0; i < DocumentTypeDT.Rows.Count; i++)
            {
               
                if (i != DocumentTypeDT.Rows.Count - 1)
                tResult += DocumentTypeDT.Rows[i]["DocumentTypeId"].ToString().Trim() + "Φ" + DocumentTypeDT.Rows[i]["DocumentType"].ToString().Trim() + "§";
                else
                tResult += DocumentTypeDT.Rows[i]["DocumentTypeId"].ToString().Trim() + "Φ" + DocumentTypeDT.Rows[i]["DocumentType"].ToString().Trim();
               
            }
            
        }
      
        return tResult;
    }
}
