using BPM.Client;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using System.Web;
using System.Web.Security;
using System.Xml;
using Topco.DAL.Services.DB;
using Topco.Utility.Service.Authentication;
using Topco.Utility.Services;
using System.Data;


namespace Topco_HR
{

    #region
    //=========================================================
    //Topco_HR_Method 的 行事曆查詢
    //=========================================================
    #endregion



    /// <summary>
    /// [公用函式回傳格式] 查詢 行事曆 後，回傳的資料格式
    /// </summary>
    public class Topco_HR_WorkSchedule_Info
    {

        /// <summary>
        /// 公司別
        /// </summary>
        public string Cocode = string.Empty;
        /// <summary>
        /// 員工工號
        /// </summary>
        public string EmpNo = string.Empty;
        /// <summary>
        /// 要查詢行事曆資訊的日期，Data Format = yyyyMMdd
        /// </summary>
        public string OffDate = string.Empty;


        #region//工時資料 取得邏輯 (StrWork1 ~ EndNoon)
        /*============================================================
         If(Dhr009有資料 && isoff=N[非休假日])
         { 
             Dhr009.EndWork1,2,StrWork1,2,Strnoon,Endnoon
         }
         Else
         { 
             If(Dhr005 有資料)
             {
                 Dhr005..EndWork1,2,StrWork1,2,Strnoon,Endnoon
             }
             Else if(Dhr003 有資料)
             {
                 Dhr003.EndWork1,2,StrWork1,2,Strnoon,Endnoon
             }
             Else
             {
                 Dcd001$MASTER.EndWork1,2,StrWork1,2,Strnoon,Endnoon
             }
         }
         ============================================================*/
        #endregion

        /// <summary>
        /// 起始工時1，Data Format = HHmm
        /// </summary>
        public string StrWork1 = "0000";
        /// <summary>
        /// 起始工時2，Data Format = HHmm
        /// </summary>
        public string StrWork2 = "0000";
        /// <summary>
        /// 結束工時1，Data Format = HHmm
        /// </summary>
        public string EndWork1 = "0000";
        /// <summary>
        /// 結束工時2，Data Format = HHmm
        /// </summary>
        public string EndWork2 = "0000";
        /// <summary>
        /// 午休開始時間，Data Format = HHmm
        /// </summary>
        public string StrNoon = "0000";
        /// <summary>
        /// 午休結束時間，Data Format = HHmm
        /// </summary>
        public string EndNoon = "0000";


        /// <summary>
        /// 是否休假 [IsOFF == Y] then True, else False.
        /// </summary>
        public bool Is_Holiday = false;
        /// <summary>
        /// 應出勤工時 if [dcd003.pt == Y] then [Day_HRS = (EndWork1 - StrWork1)], else dhr003.day_hrs
        /// </summary>
        public decimal WorkHours = 0;
        /// <summary>
        /// 是否有彈性工時 if [ StrWork1 == StrWork2 ] then False, else True.
        /// </summary>
        public bool Has_FlexibleWorkTime = false;
        /// <summary>
        /// 行事曆 if has [data of dhr009] then [StrWork1-EndWork2], else [dcd003.workcls]
        /// </summary>
        public string CalendarInfo = string.Empty;
        /// <summary>
        /// [dcd003.workcls]
        /// </summary>
        public string dcd003_WorkCLS = string.Empty;

    }



    //取得 行事曆 資訊
    public partial class Topco_HR_Method
    {

        private Topco_HR_Method_WorkSchedule THRM_WS = new Topco_HR_Method_WorkSchedule();
        private object uMDBServer;
        private object value;

        public Topco_HR_Method(object uMDBServer, object value)
        {
            this.uMDBServer = uMDBServer;
            this.value = value;
        }


        /// <summary>
        /// 取得 行事曆 資訊(使用外部產生的 ExecutionEngine)
        /// </summary>
        /// <param name="_EE">ExecutionEngine</param>
        /// <param name="_Cocode">公司別</param>
        /// <param name="_Empno">工號</param>
        /// <param name="_OffDate">日期(格式yyyyMMdd)</param>
        /// <param name="_THR_WSI">輸出格式</param>
        public virtual bool Get_WorkScheduleInfo(IExecutionEngine _EE, string _Cocode, string _Empno, string _OffDate, out Topco_HR_WorkSchedule_Info _THR_WSI)
        {

            return THRM_WS.Get_WorkScheduleInfo(DatabaseServer.Oracle, _EE, _Cocode, _Empno, _OffDate, out _THR_WSI);
        }

        /// <summary>
        /// 取得 行事曆 資訊(內部額外產生 ExecutionEngine)
        /// </summary>
        /// <param name = "_Cocode" > 公司別 </ param >
        /// < param name="_Empno">工號</param>
        /// <param name = "_OffDate" > 日期(格式yyyyMMdd) </ param >
        /// < param name="_THR_WSI">輸出格式</param>
        //public virtual bool Get_WorkScheduleInfo(string _Cocode, string _Empno, string _OffDate, out Topco_HR_WorkSchedule_Info _THR_WSI)
        //{

        //    //if (!Does_DBSetting_complete())
        //    //{
        //    //    _THR_WSI = null;
        //    //    return false;
        //    //}

        //    //bpm用 CreateBaseExecutionEngineByString
        //    //using (IExecutionEngine EE = IExecutionEngine.CreateBaseExecutionEngineByString(DB_ServerType, DB_ConnString))
        //    //{
        //    //    return THRM_WS.Get_WorkScheduleInfo(DB_ServerType, EE, _Cocode, _Empno, _OffDate, out _THR_WSI);
        //    //}

        //    using (var ee = _dbSrv.CreateBaseExecutionEngineByString(ConnStringEnum.JPSConnString))
        //    {
        //        return THRM_WS.Get_WorkScheduleInfo(DB_ServerType, EE, _Cocode, _Empno, _OffDate, out _THR_WSI);
        //    }
        //}



        /// <summary>
        /// 取得 行事曆 資訊
        /// </summary>
        private class Topco_HR_Method_WorkSchedule : Topco_HR_Method_DBAccess
        {

            //Top Level Method
            //-------------------------------------------------------------------
            #region


            /// <summary>
            /// 取得 行事曆 資訊
            /// </summary>
            /// <param name="_Cocode">公司別</param>
            /// <param name="_Empno">工號</param>
            /// <param name="_OffDate">日期(格式yyyyMMdd)</param>
            /// <param name="_THR_WSI">輸出格式</param>
            public virtual bool Get_WorkScheduleInfo(DatabaseServer _DB_ServerType, IExecutionEngine _EE, string _Cocode, string _Empno, string _OffDate, out Topco_HR_WorkSchedule_Info _THR_WSI)
            {

                _THR_WSI = new Topco_HR_WorkSchedule_Info();


                try
                {
                    DataTable dhr009Data;


                    _THR_WSI.Cocode = _Cocode;
                    _THR_WSI.EmpNo = _Empno;
                    _THR_WSI.OffDate = _OffDate;


                    if (Has_dhr009_Data(_DB_ServerType, _EE, _Cocode, _Empno, _OffDate, out dhr009Data))
                    {

                        return Get_WorkScheduleInfo_dhr009(_DB_ServerType, _EE, ref _THR_WSI, ref dhr009Data);
                    }
                    else
                    {
                        return Get_WorkScheduleInfo_dhr003(_DB_ServerType, _EE, ref _THR_WSI);
                    }
                }
                catch (Exception EX)
                {
                    return false;
                }
            }


            #endregion
            //-------------------------------------------------------------------


            //Middle Level Method
            //------------------------------------------------------------------- 
            #region


            /// <summary>
            /// Get_WorkScheduleInfo 有 dhr009 資料的時候
            /// </summary>
            protected virtual bool Get_WorkScheduleInfo_dhr009(DatabaseServer _DB_ServerType, IExecutionEngine _EE, ref Topco_HR_WorkSchedule_Info _THR_WSI, ref DataTable _dhr009Data)
            {

                DataTable WorkTimeData;
                DataTable dcd003Data;
                string DowCode;
                decimal WorkHours;


                _THR_WSI.Is_Holiday = (_dhr009Data.Rows[0]["isoff"].ToString().Trim() == "Y" ? true : false);
                _THR_WSI.CalendarInfo = _dhr009Data.Rows[0]["workcls"].ToString().Trim();//For dhr003 to find target data


                if (_THR_WSI.Is_Holiday.Equals(true))
                {

                    if (!Get_WorkTimeData(_DB_ServerType, _EE, ref _THR_WSI, out WorkTimeData, out DowCode))
                    {
                        return false;
                    }


                    BasicSetting_WorkWorkTimeInfo(ref _THR_WSI, ref WorkTimeData);

                }
                else
                {
                    if (Is_StrworkOrEndwork_NullOrEmpty(ref _dhr009Data))
                    {

                        if (!Get_WorkTimeData_With_dhr009isoff_N(_DB_ServerType, _EE, ref _THR_WSI, out WorkTimeData, out DowCode))
                        {
                            return false;
                        }
                    }
                    else
                    {
                        WorkTimeData = _dhr009Data;
                    }


                    BasicSetting_WorkWorkTimeInfo(ref _THR_WSI, ref WorkTimeData);

                }


                _THR_WSI.CalendarInfo = _THR_WSI.StrWork1 + "-" + _THR_WSI.EndWork2;


                if (!Get_WorkHours_From_dhr009(_DB_ServerType, _EE, ref _THR_WSI, out WorkHours))
                {
                    return false;
                }
                else
                {
                    _THR_WSI.WorkHours = WorkHours;
                }


                if (!Has_dcd003_Data(_DB_ServerType, _EE, _THR_WSI.Cocode, _THR_WSI.EmpNo, out dcd003Data))
                {
                    return false;
                }
                else
                {
                    _THR_WSI.dcd003_WorkCLS = dcd003Data.Rows[0]["workcls"].ToString().Trim();
                }

                return true;

            }

            /// <summary>
            /// 依據 dhr005 -> dhr003 -> dcd001$master 尋找 上下班午休時間資料，回傳True代表有找到資料，回傳False代表查詢Dowcode失敗或是找不到時間資料
            /// </summary>
            /// <param name="_WorkTimeData">回傳找到的時間資料</param>
            /// <param name="_DowCode">星期幾的編碼</param>
            protected virtual bool Get_WorkTimeData(DatabaseServer _DB_ServerType, IExecutionEngine _EE, ref Topco_HR_WorkSchedule_Info _THR_WSI, out DataTable _WorkTimeData, out string _DowCode)
            {

                _DowCode = string.Empty;
                _WorkTimeData = null;


                if (!Transfer_OffDate_To_DowCode(_THR_WSI.OffDate, out _DowCode))
                {
                    return false;
                }


                if (Has_dhr005_Data(_DB_ServerType, _EE, _THR_WSI.Cocode, _DowCode, _THR_WSI.OffDate, out _WorkTimeData))
                {

                    if (!Is_AnyWorkTimeData_NullOrEmpty(_WorkTimeData.Rows[0]))
                    {
                        return true;
                    }
                }


                if (Get_dhr003Data(_DB_ServerType, _EE, ref _THR_WSI, _DowCode, out _WorkTimeData))
                {

                    if (!Is_AnyWorkTimeData_NullOrEmpty(_WorkTimeData.Rows[0]))
                    {
                        return true;
                    }
                }


                if (Has_dcd001_Data(_DB_ServerType, _EE, _THR_WSI.Cocode, out _WorkTimeData))
                {

                    return !Is_AnyWorkTimeData_NullOrEmpty(_WorkTimeData.Rows[0]);
                }
                else
                {
                    return false;
                }

            }

            /// <summary>
            /// 取得班別基本檔(dhr003)資料
            /// </summary>
            /// <param name="_THR_WSI"></param>
            /// <param name="_DowCode">禮拜一 ~ 禮拜日的編碼</param>
            /// <param name="_dhr003Data">回傳的dhr003資料</param>
            protected virtual bool Get_dhr003Data(DatabaseServer _DB_ServerType, IExecutionEngine _EE, ref Topco_HR_WorkSchedule_Info _THR_WSI, string _DowCode, out DataTable _dhr003Data)
            {

                _dhr003Data = null;


                if (!Has_dhr003_Data(_DB_ServerType, _EE, _THR_WSI.Cocode, _THR_WSI.CalendarInfo, _DowCode, out _dhr003Data))
                {
                    return false;
                }

                return !Is_AnyWorkTimeData_NullOrEmpty(_dhr003Data.Rows[0]);
            }

            protected virtual bool Is_AnyWorkTimeData_NullOrEmpty(DataRow _DR)
            {

                return (string.IsNullOrEmpty(_DR["strwork1"].ToString().Trim()) ||
                        string.IsNullOrEmpty(_DR["strwork2"].ToString().Trim()) ||
                        string.IsNullOrEmpty(_DR["endwork1"].ToString().Trim()) ||
                        string.IsNullOrEmpty(_DR["endwork2"].ToString().Trim()) ||
                        string.IsNullOrEmpty(_DR["strnoon"].ToString().Trim()) ||
                        string.IsNullOrEmpty(_DR["endnoon"].ToString().Trim()));

            }

            protected virtual void BasicSetting_WorkWorkTimeInfo(ref Topco_HR_WorkSchedule_Info _THR_WSI, ref DataTable _DT)
            {

                _THR_WSI.StrWork1 = _DT.Rows[0]["strwork1"].ToString().Trim();
                _THR_WSI.StrWork2 = _DT.Rows[0]["strwork2"].ToString().Trim();
                _THR_WSI.EndWork1 = _DT.Rows[0]["endwork1"].ToString().Trim();
                _THR_WSI.EndWork2 = _DT.Rows[0]["endwork2"].ToString().Trim();
                _THR_WSI.StrNoon = _DT.Rows[0]["strnoon"].ToString().Trim();
                _THR_WSI.EndNoon = _DT.Rows[0]["endnoon"].ToString().Trim();


                _THR_WSI.Has_FlexibleWorkTime = (_THR_WSI.StrWork1 == _THR_WSI.StrWork2 ? false : true);

            }

            protected virtual bool Is_StrworkOrEndwork_NullOrEmpty(ref DataTable _DT)
            {

                string StrWork1;
                string StrWork2;
                string EndWork1;
                string EndWork2;


                StrWork1 = _DT.Rows[0]["strwork1"].ToString().Trim();
                StrWork2 = _DT.Rows[0]["strwork2"].ToString().Trim();
                EndWork1 = _DT.Rows[0]["endwork1"].ToString().Trim();
                EndWork2 = _DT.Rows[0]["endwork2"].ToString().Trim();


                return (string.IsNullOrEmpty(StrWork1) ||
                        string.IsNullOrEmpty(StrWork2) ||
                        string.IsNullOrEmpty(EndWork1) ||
                        string.IsNullOrEmpty(EndWork2));

            }

            /// <summary>
            /// 依據 dhr003 -> dhr005 -> dcd001$master 尋找 上下班午休時間資料，回傳True代表有找到資料，回傳False代表查詢Dowcode失敗或是找不到時間資料
            /// </summary>
            /// <param name="_WorkTimeData">回傳找到的時間資料</param>
            /// <param name="_DowCode">星期幾的編碼</param>
            protected virtual bool Get_WorkTimeData_With_dhr009isoff_N(DatabaseServer _DB_ServerType, IExecutionEngine _EE, ref Topco_HR_WorkSchedule_Info _THR_WSI, out DataTable _WorkTimeData, out string _DowCode)
            {

                _DowCode = string.Empty;
                _WorkTimeData = null;


                if (!Transfer_OffDate_To_DowCode(_THR_WSI.OffDate, out _DowCode))
                {
                    return false;
                }


                if (Get_dhr003Data(_DB_ServerType, _EE, ref _THR_WSI, _DowCode, out _WorkTimeData))
                {

                    if (!Is_AnyWorkTimeData_NullOrEmpty(_WorkTimeData.Rows[0]))
                    {
                        return true;
                    }
                }


                if (Has_dhr005_Data(_DB_ServerType, _EE, _THR_WSI.Cocode, _DowCode, _THR_WSI.OffDate, out _WorkTimeData))
                {

                    if (!Is_AnyWorkTimeData_NullOrEmpty(_WorkTimeData.Rows[0]))
                    {
                        return true;
                    }
                }


                if (Has_dcd001_Data(_DB_ServerType, _EE, _THR_WSI.Cocode, out _WorkTimeData))
                {

                    return !Is_AnyWorkTimeData_NullOrEmpty(_WorkTimeData.Rows[0]);
                }
                else
                {
                    return false;
                }

            }

            protected virtual bool Get_WorkHours_From_dhr009(DatabaseServer _DB_ServerType, IExecutionEngine _EE, ref Topco_HR_WorkSchedule_Info _THR_WSI, out decimal _WorkHours)
            {

                decimal DayWorkHours_UpprBound = 8;
                string WorkCLS;
                DataTable DT;


                _WorkHours = 0;


                if (!Has_dcd003_Data(_DB_ServerType, _EE, _THR_WSI.Cocode, _THR_WSI.EmpNo, out DT))
                {
                    return false;
                }


                if (DT.Rows[0]["pt"].ToString().Trim() != "Y")
                {

                    if (!Calculate_WorkHours(_THR_WSI.StrWork1, _THR_WSI.EndWork1, out _WorkHours))
                    {
                        return false;
                    }
                }
                else
                {
                    WorkCLS = DT.Rows[0]["workcls"].ToString().Trim();

                    if (!Get_WorkHours_From_dhr003(_DB_ServerType, _EE, _THR_WSI.Cocode, WorkCLS, _THR_WSI.OffDate, out _WorkHours))
                    {
                        return false;
                    }
                }


                if (_WorkHours > DayWorkHours_UpprBound)
                {
                    _WorkHours = DayWorkHours_UpprBound;
                }

                return true;

            }

            protected virtual bool Get_WorkHours_From_dhr003(DatabaseServer _DB_ServerType, IExecutionEngine _EE, string _Cocode, string _Workcls, string _OffDate, out decimal _WorkHours)
            {

                string DowCode;
                DataTable DT;


                _WorkHours = 0;


                if (!Transfer_OffDate_To_DowCode(_OffDate, out DowCode))
                {
                    return false;
                }


                if (Has_dhr003_Data(_DB_ServerType, _EE, _Cocode, _Workcls, DowCode, out DT))
                {

                    if (!decimal.TryParse(DT.Rows[0]["day_hrs"].ToString().Trim(), out _WorkHours))
                    {
                        return false;
                    }
                    else
                    {
                        return true;
                    }
                }
                else
                {
                    return false;
                }
            }


            /// <summary>
            /// Get_WorkScheduleInfo 沒有 dhr009 資料的時候， 改找 dhr003 跟 dhr005
            /// </summary>
            protected virtual bool Get_WorkScheduleInfo_dhr003(DatabaseServer _DB_ServerType, IExecutionEngine _EE, ref Topco_HR_WorkSchedule_Info _THR_WSI)
            {

                DataTable WorkTimeData;
                DataTable dcd003Data;
                DataTable dhr003Data;
                DataTable dhr005Data;
                string DowCode;
                decimal WorkHours;


                if (!Has_dcd003_Data(_DB_ServerType, _EE, _THR_WSI.Cocode, _THR_WSI.EmpNo, out dcd003Data))
                {
                    return false;
                }
                else
                {
                    _THR_WSI.CalendarInfo = dcd003Data.Rows[0]["workcls"].ToString().Trim();
                    _THR_WSI.dcd003_WorkCLS = _THR_WSI.CalendarInfo;
                }


                if (!Get_WorkTimeData(_DB_ServerType, _EE, ref _THR_WSI, out WorkTimeData, out DowCode))
                {
                    return false;
                }


                BasicSetting_WorkWorkTimeInfo(ref _THR_WSI, ref WorkTimeData);


                if (!Get_dhr003Data(_DB_ServerType, _EE, ref _THR_WSI, DowCode, out dhr003Data))
                {
                    return false;
                }


                if (!decimal.TryParse(dhr003Data.Rows[0]["day_hrs"].ToString().Trim(), out WorkHours))
                {
                    return false;
                }
                else
                {
                    _THR_WSI.WorkHours = WorkHours;
                }


                if (Has_dhr005_Data(_DB_ServerType, _EE, _THR_WSI.Cocode, DowCode, _THR_WSI.OffDate, out dhr005Data))
                {

                    if (dhr005Data.Rows[0]["isoff"].ToString().Trim() == "Y")
                    {
                        _THR_WSI.Is_Holiday = true;
                    }
                    else
                    {
                        _THR_WSI.Is_Holiday = false;
                    }
                }
                else
                {
                    Does_OffDate_Is_SaturdayOrSunday(_THR_WSI.OffDate, out _THR_WSI.Is_Holiday);
                }


                return true;
            }

            protected virtual bool Does_OffDate_Is_SaturdayOrSunday(string _OffDate, out bool _CheckResult)
            {

                DateTime Date;


                _CheckResult = false;


                if (!Transfer_OffDate_To_DateTimeFormat(_OffDate, out Date))
                {
                    return false;
                }


                if (Date.DayOfWeek.Equals(DayOfWeek.Saturday) || Date.DayOfWeek.Equals(DayOfWeek.Sunday))
                {
                    _CheckResult = true;
                }


                return _CheckResult;
            }


            #endregion
            //-------------------------------------------------------------------


            //Bottom Level Method
            //-------------------------------------------------------------------
            #region


            public virtual bool Transfer_OffDate_To_DowCode(string _OffDate, out string _DowCode)
            {

                DateTime Date;


                _DowCode = string.Empty;


                if (!Transfer_OffDate_To_DateTimeFormat(_OffDate, out Date))
                {
                    return false;
                }


                _DowCode = Date.DayOfWeek.ToString("D");


                //周日 dowcode = 0, 為了符合 dhr003 排序的順序(周一、周二、周三、周四、周五、周六、周日)
                //                                            ( 1  ,  2  ,  3  ,  4  ,  5  ,  6  ,  7  )
                if (_DowCode == "0")
                {
                    _DowCode = "7";
                }


                return true;
            }

            public virtual bool Transfer_OffDate_To_DateTimeFormat(string _OffDate, out DateTime _Date)
            {

                int Year;
                int Month;
                int Day;


                _Date = new DateTime();


                if (string.IsNullOrEmpty(_OffDate) || _OffDate.Length != 8)
                {
                    return false;
                }


                if (!int.TryParse(_OffDate.Substring(0, 4), out Year))
                {
                    return false;
                }


                if (!int.TryParse(_OffDate.Substring(4, 2), out Month))
                {
                    return false;
                }


                if (!int.TryParse(_OffDate.Substring(6, 2), out Day))
                {
                    return false;
                }


                _Date = new DateTime(Year, Month, Day);


                return true;
            }

            public virtual bool Calculate_WorkHours(string _StrWork1, string _EndWork1, out decimal _WorkHours)
            {

                DateTime Date_StartTime;
                DateTime Date_EndTime;
                TimeSpan TimeSpan_StartTime;
                TimeSpan TimeSpan_EndTime;
                TimeSpan TimeSpan_TimeDFF;


                if (string.IsNullOrEmpty(_StrWork1) || string.IsNullOrEmpty(_EndWork1))
                {
                    _WorkHours = 0;
                    return true;
                }


                int Year = DateTime.Now.Year;
                int Month = DateTime.Now.Month;
                int Day = DateTime.Now.Day;

                int StartHour = int.Parse(_StrWork1.Substring(0, 2));
                int StartMinute = int.Parse(_StrWork1.Substring(2, 2));

                int EndHour = int.Parse(_EndWork1.Substring(0, 2));
                int EndMinute = int.Parse(_EndWork1.Substring(2, 2));


                Date_StartTime = new DateTime(Year, Month, Day, StartHour, StartMinute, 0);
                Date_EndTime = new DateTime(Year, Month, Day, EndHour, EndMinute, 0);


                TimeSpan_StartTime = new TimeSpan(Date_StartTime.Ticks);
                TimeSpan_EndTime = new TimeSpan(Date_EndTime.Ticks);


                TimeSpan_TimeDFF = TimeSpan_EndTime.Subtract(TimeSpan_StartTime);


                _WorkHours = Convert.ToDecimal(TimeSpan_TimeDFF.TotalHours);


                return true;
            }


            #endregion
            //-------------------------------------------------------------------


            //Testing Method
            //-------------------------------------------------------------------
            #region


            public virtual bool Test_Get_WorkTimeData(DatabaseServer _DB_ServerType, IExecutionEngine _EE, string _Cocode)
            {
                try
                {
                    Topco_HR_WorkSchedule_Info THR_WSI = new Topco_HR_WorkSchedule_Info();
                    DataTable DT;
                    string DC;


                    THR_WSI.Cocode = _Cocode;


                    return Get_WorkTimeData(_DB_ServerType, _EE, ref THR_WSI, out DT, out DC);

                }
                catch (Exception EX)
                {
                    return false;
                }

            }

            public virtual bool Test_Transfer_OffDate_To_DowCode()
            {
                try
                {
                    string OffDate = "20160715";
                    string DowCode = string.Empty;


                    return Transfer_OffDate_To_DowCode(OffDate, out DowCode);
                }
                catch (Exception EX)
                {
                    return false;
                }
            }

            public virtual bool Test_Calculate_WorkHors()
            {
                try
                {
                    string StrWork = "0800";
                    string EndWork = "2000";
                    decimal WorkHours;


                    return Calculate_WorkHours(StrWork, EndWork, out WorkHours);
                }
                catch (Exception EX)
                {
                    return false;
                }
            }


            #endregion
            //-------------------------------------------------------------------

        }

        //internal bool Get_WorkScheduleInfo(string cocode, string empno, string date, out Topco_HR_WorkSchedule_Info info)
        //{
        //    throw new NotImplementedException();
        //}
    }

    internal class DatabaseServer
    {
        internal static readonly DatabaseServer Oracle;
    }




}