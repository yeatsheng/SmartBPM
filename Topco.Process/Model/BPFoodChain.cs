using System;

namespace Topco.Process 
{
	[Serializable]
	public class BPFoodChain
	{
		public string SUPERVISOR { get; set; }
		public string SUNAME { get; set; }
		public string SUDEPT { get; set; }
		public string SURANK { get; set; }
		public string SUQUITDATE { get; set; }
		public string SUGRP_EMPNO { get; set; }
		public string COCODE { get; set; }
		public string EMPNO { get; set; }
		public string EMPNAMEC { get; set; }
		public string DEPTNO { get; set; }
		public string DCLASS { get; set; }
		public decimal? XLEVEL { get; set; }
		public string ADM_RANK { get; set; }
		public string QUITDATE { get; set; }
		public string DEPTNAMEC { get; set; }
		public string DEPTABBV { get; set; }
		public string G_DEPTNO { get; set; }
		public string GRP_EMPNO { get; set; }
	}

}