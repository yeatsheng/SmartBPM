/// <summary>
/// 應用系統使用申請表
/// </summary>
public class FRM029
{
    /// <summary>
    /// 系統名稱代碼
    /// </summary>
    public string SystemId { get; set; }
    /// <summary>
    /// 系統名稱
    /// </summary>
    public string SystemName { get; set; }
    /// <summary>
    /// 申請或取消，0 – 申請；1 – 取消
    /// </summary>
    public string UseYN { get; set; }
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
    /// 接案人工號，工號以分號間隔開，ex:02042;xxxx
    /// </summary>
    public string ReceiveEmpNo { get; set; }
    /// <summary>
    /// 申請類別，0 – 防毒白名單申請；1 – 伺服器異動終止申請
    /// </summary>
    public string ApplyType { get; set; }
    /// <summary>
    /// 申請類別名稱
    /// </summary>
    public string ApplyTypeName { get; set; }
    /// <summary>
    /// 申請類別的內容
    /// </summary>
    public string Content { get; set; }
    /// <summary>
    /// 申請類別內容的值
    /// </summary>
    public string ContentValue { get; set; }
    /// <summary>
    /// 附加表單狀態，Y – 顯示；N – 隱藏
    /// </summary>
    public string AttackListVisible { get; set; }
    /// <summary>
    /// 會簽人員狀態，Y – 顯示；N – 隱藏
    /// </summary>
    public string CoSignUserVisible { get; set; }
    /// <summary>
    /// 附加檔案狀態，Y – 顯示；N – 隱藏
    /// </summary>
    public string FileUploadVisible { get; set; }
    /// <summary>
    /// 表單發起頁的註解
    /// </summary>
    public string Note { get; set; }
    /// <summary>
    /// 表單發起頁的註解多語化代碼
    /// </summary>
    public string NoteTitleKey { get; set; }
    /// <summary>
    /// 表單簽核頁的註解
    /// </summary>
    public string ApproveNote { get; set; }
    /// <summary>
    /// 表單簽核頁的註解多語化代碼
    /// </summary>
    public string ApproveNoteTitleKey { get; set; }
    /// <summary>
    /// 使用期限開始日期
    /// </summary>
    public System.DateTime? ExpStartDate { get; set; }
    /// <summary>
    /// 使用期限結束日期
    /// </summary>
    public System.DateTime? ExpEndDate { get; set; }
    /// <summary>
    /// 使用人員，工號以分號間隔開，ex:02042;xxxx
    /// </summary>
    public string UsageUsers { get; set; }
    /// <summary>
    /// 接案人設定的使用人員，
    /// ID與工號組合，資料格式為ex: ID甲:empnoA,empnoB,empnoC;ID乙:empnoB,empnoC;
    /// </summary>
    public string SetupUsageUsers { get; set; }
    /// <summary>
    /// 接案人詳細資訊，資訊以分號間隔開，ex:02042_XXX;03372_OOO
    /// </summary>
    public string ReceiveEmpDetail { get; set; }
    /// <summary>
    /// 使用人員詳細資訊，資訊以分號間隔開，ex:02042_XXX;03372_OOO
    /// </summary>
    public string UsageUsersDetail { get; set; }
    /// <summary>
    /// 接案人設定的使用人員詳細資訊，
    /// 資訊以分號間隔開，資料格式為ex: DeptNo_DeptName-ID_甲:empnoA_empnameA,empnoB_empnameB;DeptNo_DeptName-ID_乙:empnoB_empnameB,empnoC_empnameC;
    /// </summary>
    public string SetupUsageUsersDetail { get; set; }

    /// <summary>
    /// 是否有選擇接案人，Y – 是；N – 否
    /// </summary>
    public string HasReceiver { get; set; }

    /// <summary>
    /// MIS主管的簽核角色
    /// </summary>
    public string MisAdminBpRoleId { get; set; }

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
    /// <summary>
    /// 接案人的附加檔案
    /// </summary>
    public string ReceiverAttachFiles { get; set; }
}
