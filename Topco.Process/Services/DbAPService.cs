using BPM.Client;
using Topco.DAL.Services.DB;

namespace Topco.Process
{
    public class DbAPService : IDbService
    {
        private readonly Utility.Services.IBPMClientService _bpmClient;
        private readonly IDbService _dbSrv;

        public DbAPService()
        {
            _bpmClient = new BPMClientService();
            _dbSrv = new DbService();
        }

        public IExecutionEngine CreateBaseExecutionEngineByString(string dbServerString, string connString)
        {
            return _dbSrv.CreateBaseExecutionEngineByString(dbServerString, connString);
        }

        public IExecutionEngine CreateExecutionEngine(ConnStringEnum csEnum, string cocode = "")
        {
            using (var cn = _bpmClient.GetConnection())
            {
                return CreateExecutionEngine(cn, csEnum, cocode);
            }
        }

        public IExecutionEngine CreateExecutionEngine(string connName, string cocode = "")
        {
            using (var cn = _bpmClient.GetConnection())
            {
                return CreateExecutionEngine(cn, connName, cocode);
            }
        }

        public IExecutionEngine CreateExecutionEngine(BPMConnection cn, ConnStringEnum csEnum, string cocode = "")
        {
            return CreateExecutionEngine(cn, csEnum.ToString(), cocode);
        }

        public IExecutionEngine CreateExecutionEngine(BPMConnection cn, string connName, string cocode = "")
        {
            return _dbSrv.CreateExecutionEngine(cn, connName, cocode);
        }
    }
}
