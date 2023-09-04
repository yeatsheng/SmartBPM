using System;
using System.Data;
using System.Collections.Generic;

using Topco.DAL.Services.DB;

namespace Topco_HR
{

    #region
    //=========================================================
    //Topco_HR_Method 的 DataBase 存取
    //=========================================================
    #endregion


    public partial class Topco_HR_Method
    {

        class Topco_HR_Method_DBAccess
        {

            /// <summary>
            /// 提供給 ExecutionQuery 使用的 class，用於使用Parameter方式的SQL
            /// </summary>
            protected class SQLComposite : IDisposable
            {

                public string Query;
                protected List<IDataParameter> Parameters;
                private readonly object DataFactory;

                public SQLComposite()
                {
                    Query = string.Empty;
                    Parameters = new List<IDataParameter>();
                }


                public void Clear()
                {
                    Query = string.Empty;
                    Parameters_Clear();
                }


                public void Dispose()
                {
                    Query = string.Empty;
                    Query = null;

                    Parameters.Clear();
                    Parameters = null;
                }



                public virtual void Parameters_Add(DatabaseServer _DBServerType, string _ParameterName, object _Value)
                {


                    IDataParameter[] ParameterItem = new IDataParameter[1];


                    //DataFactory.InitializeDataParameter(_DBServerType, ref ParameterItem[0]);

                    ParameterItem[0].ParameterName = _ParameterName;
                    ParameterItem[0].Value = _Value;


                    Parameters.Add(ParameterItem[0]);

                }


                public virtual IDataParameter[] Parameters_GetParametersArray()
                {
                    return Parameters.ToArray();
                }


                public virtual void Parameters_Clear()
                {
                    Parameters.Clear();
                }

            }



            //Top Level Method
            //-------------------------------------------------------------------
            #region


            /// <summary>
            /// 取得個人班別檔資料
            /// </summary>
            /// <param name="_OffDate">日期(yyyyMMdd)</param>
            protected virtual bool Has_dhr009_Data(DatabaseServer _DBServerType, IExecutionEngine _EE, string _Cocode, string _Empno, string _OffDate, out DataTable _dhr009Data)
            {
                try
                {
                    SQLComposite SQLInfo = new SQLComposite();


                    SQLInfo.Query = @"select * 
                                    from dhr009 
                                   where cocode  = :cocode
                                     and empno   = :empno
                                     and offdate = :offdate ";


                    SQLInfo.Parameters_Add(_DBServerType, "cocode", _Cocode);
                    SQLInfo.Parameters_Add(_DBServerType, "empno", _Empno);
                    SQLInfo.Parameters_Add(_DBServerType, "offdate", _OffDate);


                    return Has_DB_Data(ref _EE, ref SQLInfo, out _dhr009Data);

                }
                catch (Exception EX)
                {
                    throw new Exception("Has_dhr009_Data failed. " + EX.Message);
                }
            }

            /// <summary>
            /// 取得公司(企業)特殊假日檔資料
            /// </summary>
            /// <param name="_DowCode">禮拜一 ~ 禮拜日的編碼</param>
            /// <param name="_OffDate">日期(yyyyMMdd)</param>
            protected virtual bool Has_dhr005_Data(DatabaseServer _DBServerType, IExecutionEngine _EE, string _Cocode, string _DowCode, string _OffDate, out DataTable _dhr005Data)
            {
                try
                {
                    SQLComposite SQLInfo = new SQLComposite();


                    SQLInfo.Query = @"select * 
                                    from dhr005 
                                   where cocode  = :cocode
                                     and dowcode = :dowcode
                                     and offdate = :offdate ";


                    SQLInfo.Parameters_Add(_DBServerType, "cocode", _Cocode);
                    SQLInfo.Parameters_Add(_DBServerType, "dowcode", _DowCode);
                    SQLInfo.Parameters_Add(_DBServerType, "offdate", _OffDate);


                    return Has_DB_Data(ref _EE, ref SQLInfo, out _dhr005Data);

                }
                catch (Exception EX)
                {
                    throw new Exception("Has_dhr005_Data failed. " + EX.Message);
                }
            }

            /// <summary>
            /// 取得班別基本檔資料
            /// </summary>
            /// <param name="_Workcls">班表代號</param>
            /// <param name="_DowCode">禮拜一 ~ 禮拜日的編碼</param>
            protected virtual bool Has_dhr003_Data(DatabaseServer _DBServerType, IExecutionEngine _EE, string _Cocode, string _Workcls, string _DowCode, out DataTable _dhr003Data)
            {
                try
                {
                    SQLComposite SQLInfo = new SQLComposite();


                    SQLInfo.Query = @"select * 
                                    from dhr003 
                                   where cocode  = :cocode
                                     and workcls = :workcls
                                     and dowcode = :dowcode ";


                    SQLInfo.Parameters_Add(_DBServerType, "cocode", _Cocode);
                    SQLInfo.Parameters_Add(_DBServerType, "workcls", _Workcls);
                    SQLInfo.Parameters_Add(_DBServerType, "dowcode", _DowCode);


                    return Has_DB_Data(ref _EE, ref SQLInfo, out _dhr003Data);

                }
                catch (Exception EX)
                {
                    throw new Exception("Has_dhr003_Data failed. " + EX.Message);
                }
            }
            
            /// <summary>
            /// 個人基本檔資料
            /// </summary>
            /// <param name="_Cocode">公司別</param>
            /// <param name="_Empno">員工工號</param>
            protected virtual bool Has_dcd003_Data(DatabaseServer _DBServerType, IExecutionEngine _EE, string _Cocode, string _Empno, out DataTable _dcd003Data)
            {
                try
                {
                    SQLComposite SQLInfo = new SQLComposite();


                    SQLInfo.Query = @"select * 
                                    from dcd003 
                                   where cocode = :cocode
                                     and empno  = :empno ";


                    SQLInfo.Parameters_Add(_DBServerType, "cocode", _Cocode);
                    SQLInfo.Parameters_Add(_DBServerType, "empno", _Empno);


                    return Has_DB_Data(ref _EE, ref SQLInfo, out _dcd003Data);

                }
                catch (Exception EX)
                {
                    throw new Exception("Get_dcd003_Data failed. " + EX.Message);
                }
            }

            /// <summary>
            /// 取得請假資料
            /// </summary>
            /// <param name="_LEAVED">請假日期(yyyyMMdd)</param>
            protected virtual bool Has_dhr203_Data(DatabaseServer _DBServerType, IExecutionEngine _EE, string _Cocode, string _Empno, string _LEAVED, out DataTable _dhr203Data)
            {
                try
                {
                    SQLComposite SQLInfo = new SQLComposite();


                    SQLInfo.Query = @"select * 
                                    from dhr203 
                                   where cocode = :cocode
                                     and empno  = :empno
                                     and leaved = :leaved ";


                    SQLInfo.Parameters_Add(_DBServerType, "cocode", _Cocode);
                    SQLInfo.Parameters_Add(_DBServerType, "empno", _Empno);
                    SQLInfo.Parameters_Add(_DBServerType, "leaved", _LEAVED);


                    return Has_DB_Data(ref _EE, ref SQLInfo, out _dhr203Data);

                }
                catch (Exception EX)
                {
                    throw new Exception("Has_dhr203_Data failed. " + EX.Message);
                }
            }

            /// <summary>
            /// 取得公司基本檔資料
            /// </summary>
            /// <param name="_Cocode">公司別</param>
            protected virtual bool Has_dcd001_Data(DatabaseServer _DBServerType, IExecutionEngine _EE, string _Cocode, out DataTable _dcd001Data)
            {
                try
                {
                    SQLComposite SQLInfo = new SQLComposite();


                    SQLInfo.Query = @"select * 
                                    from dcd001 
                                   where cocode = :cocode";


                    SQLInfo.Parameters_Add(_DBServerType, "cocode", _Cocode);


                    return Has_DB_Data(ref _EE, ref SQLInfo, out _dcd001Data);

                }
                catch (Exception EX)
                {
                    throw new Exception("Has_dcd001_Data failed. " + EX.Message);
                }
            }


            #endregion
            //-------------------------------------------------------------------


            //Bottom Level Method
            //-------------------------------------------------------------------
            #region


            /// <summary>
            /// 對應Parameter類型的SQL
            /// </summary>
            protected virtual bool Has_DB_Data(ref IExecutionEngine _EE, ref SQLComposite _SQLComposite, out DataTable _DBData)
            {
                try
                {
                    ExecutionQuery EQ = new ExecutionQuery();


                    EQ.Query = _SQLComposite.Query;
                    EQ.Parameters = _SQLComposite.Parameters_GetParametersArray();



                    ExecutionQuery eQ = EQ;
                    EQ.Query = eQ.ToString();
                    //_DBData = _EE.ExecuteDataTable(EQ);

                    string sqlQuery = "SELECT * FROM YourTable WHERE SomeColumn = @ParamValue";
                    var parameters = new { ParamValue = "SomeValue" }; // 這是查詢參數的示例
                    DataTable result = _EE.ExecuteDataTable(sqlQuery, parameters);
                    _DBData = null;
                    return !_DBData.Rows.Count.Equals(0);

                }
                catch (Exception EX)
                {
                    throw new Exception(EX.Message);
                }
            }

            private class ExecutionQuery
            {
                public string Query { get; internal set; }
                public IDataParameter[] Parameters { get; internal set; }
            }


            #endregion
            //-------------------------------------------------------------------

        }
    
    }



}
