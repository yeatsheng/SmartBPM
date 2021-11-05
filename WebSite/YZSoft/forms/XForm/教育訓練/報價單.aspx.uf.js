
var config = {
    funcs: { //重載aspx表單上的計算、驗證等函數
	totalAmount: function (Amount1,Amount2){
debugger;
		return Amount1 + Amount2;
	},
	callservices: function(price, qty){
		return price * qty ;
	}
    },
    initialize: function (form) {
	form.on({
		formload: function () { //表單數據加載完畢事件
			var me = this,
         		postContainer = me.postContainer, //表單所在的提交和處理頂層容器
         		viewmodel = me.viewmodel; //數據視圖
debugger;
        		// viewmodel.rootRow.tables['Purchase'].Rows[0].set('Reason', '9999'); //設置初始值
			/*
			viewmodel.rootRow.tables['示範_報價單明細表'].addRow({      //增加一行並帶有數據
    				單價 : 500,
    				數量 : 1
			});
			*/

		},
        	Submit: function (model, action, validationGroup, data) { //提交事件
         		if(data.FormData.示範_報價單主檔[0].報價人部門 ==''){
				alert('報價單部門不能空白');			
				return false; //return false阻止提交
			}
        	}
	});
    }
};