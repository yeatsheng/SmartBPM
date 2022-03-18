using System;

namespace Topco.Process
{
	[Serializable]
	public class BPChain
	{
		public string CoCode { get; set; }
		public string BPChainID { get; set; }
		public string BPChainName { get; set; }
		public string HandleType { get; set; }
		public string TargetDeptType { get; set; }
		public int? UpperDeptLevel { get; set; }
		public string TargetUser { get; set; }
		public string TargetRankType { get; set; }
		public int? UpperRankLevel { get; set; }
		public int? UpperPeopleCount { get; set; }
		public string isSamePassed { get; set; }
		public string ExceptionUser { get; set; }
		public string XUser { get; set; }
		public string XDate { get; set; }
		public string XTime { get; set; }
	}

}