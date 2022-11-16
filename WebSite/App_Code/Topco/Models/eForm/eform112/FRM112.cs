/// <summary>
/// 郵件收發
/// </summary>
public class FRM112
{

    /// <summary>
    /// 郵件來源
    /// 01 – 內部；02 – 外部
    /// </summary>
    public string MailSource { get; set; }

    /// <summary>
    /// 郵件類別
    /// 01 – 公務車文件；02 – 掛號; 03 - 快遞; 04 - 資產標籤
    /// </summary>
    public string MailType { get; set; }

    /// <summary>
    /// 寄信人所在地
    /// </summary>
    public string FromLocation { get; set; }

    /// <summary>
    /// 收信人所在地
    /// </summary>
    public string ToLocation { get; set; }

    /// <summary>
    /// 簽收人no
    /// </summary>
    public string SignerID { get; set; }
    /// <summary>
    /// 簽收人name
    /// </summary>
    public string SignerName { get; set; }
    /// <summary>
    /// 簽收日
    /// </summary>
    public System.DateTime? SignDate { get; set; }

    public string FromID { get; set; }
    public string FromName { get; set; }
    public string ChangeEmpCocode { get; set; }
    public string ChangeEmpno { get; set; }
    
    /// <summary>
    /// 使用者代號
    /// </summary>
    public string UserNo { get; set; }
    /// <summary>
    /// 安裝新軟體，
    /// Needless – 不需要；TaipeiERP – 台北ERP；TaipeiEIS – 台北EIS；otherERP – 非台北ERP；otherEIS –非台北EIS
    /// </summary>
    public string InstalSoftWare { get; set; }
    /// <summary>
    /// 跨公司帳號，NO – 不需要；YES – 需要
    /// </summary>
    public string MoreAccounts { get; set; }
    /// <summary>
    /// 簡述申請/取消內容及理由
    /// </summary>
    public string Reason { get; set; }

    /// <summary>
    /// 申請類別，0 – 防毒白名單申請；1 – 伺服器異動終止申請
    /// </summary>
    public string ApplyType { get; set; }


    /// <summary>
    /// 附加表單狀態，Y – 顯示；N – 隱藏
    /// </summary>
    public string AttackListVisible { get; set; }
    /// <summary>
    /// 會簽人員狀態，Y – 顯示；N – 隱藏
    /// </summary>

    /// <summary>
    /// 表單的註解多語化代碼
    /// </summary>
    public string NoteTitleKey { get; set; }
    /// <summary>
    /// 使用期限開始日期
    /// </summary>
    public System.DateTime? ExpStartDate { get; set; }
    /// <summary>
    /// 使用期限結束日期
    /// </summary>
    public System.DateTime? ExpEndDate { get; set; }




    /// <summary>
    /// 會簽人員關卡所有簽核人，工號以分號間隔開，ex:02042;xxxx
    /// </summary>
    public string DestinationUserH { get; set; }

    /// <summary>
    /// 階層主管關卡所有簽核人，工號以分號間隔開，ex:02042;xxxx
    /// </summary>
    public string DestinationUserA { get; set; }

    /// <summary>
    /// 會簽人員關卡上一簽核人
    /// </summary>
    public string XUserH { get; set; }

    /// <summary>
    /// 階層主管關卡上一簽核人
    /// </summary>
    public string XUserA { get; set; }

    /// <summary>
    /// 接案人關卡上一簽核人
    /// </summary>
    public string XUserF { get; set; }

    /// <summary>
    /// 指派的接案人工號，工號以分號間隔開，ex:02042;xxxx
    /// </summary>
    public string AssignReceivers { get; set; }
}
