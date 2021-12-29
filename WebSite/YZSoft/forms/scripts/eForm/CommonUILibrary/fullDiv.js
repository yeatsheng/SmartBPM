// 生成div和image

// 定義全局變量
var loadingText = "數據處理中...";
var warningText = "注意: 這將導致處理中的數據遺失! (建議: \"取消\")";
var selectT = 'none';

// 輸出Html
var divHtml = '<div id="div_full" style="display: none; position: absolute; left: 0px; top: 0px; z-index: 1000; background-color:#000000;'
            + '    width: 100%; height: 100%; filter: alpha(opacity=80); moz-opacity: 0.8; opacity: 0.8; "></div>'
            + '<div id="div_loading" style="display: none; position: absolute; left: 45%; top: 35%; z-index: 2000;">'
            +     loadingText
            + '</div>';
document.write(divHtml);

// 顯示"讀取中..."圖片
function showLoading() {
  /* document.documentElement.clientHeight 内容可视区域的高度 符合规范(xhtml)
     document.body.clientHeight 内容可视区域的高度 不符合规范
     先顯示, 才能獲取div的clientWidth等. */
  hide('div_loading');
  
  var w=document.getElementById('div_loading').clientWidth, h=document.getElementById('div_loading').clientHeight, l=(document.documentElement.offsetWidth-w)/2, t=(document.documentElement.offsetHeight-h)/2;
  /* div_full寬高直接使用100%
  document.getElementById('div_full').style.width = "100%"; */
  document.getElementById('div_full').style.height = document.body.scrollHeight + "px";
  document.onresize = function() {
      document.getElementById('div_full').style.height = document.body.scrollHeight + "px";
  }
  document.getElementById('div_full').style.left = "0px";
  document.getElementById('div_full').style.top = "0px";
  document.getElementById('div_loading').style.width = w + "px";
  document.getElementById('div_loading').style.height = h + "px";
  document.getElementById('div_loading').style.left = l + "px";
  document.getElementById('div_loading').style.top = document.body.scrollTop + t + "px";
  hide('div_full');
  hideSelect(selectT);
}

// 显示或隐藏div，并修改相关图片和文字
function hide(blockName1,imageName,image1,image2,textName,text1,text2) {
	var display = document.getElementById(blockName1).style.display;
	if (display=='none') {
		document.getElementById(blockName1).style.display='block';
	} else {
		document.getElementById(blockName1).style.display='none';
	}
	if (imageName) {
		if (display=='none') {
			document.getElementById(imageName).src = image1;
		} else {
			document.getElementById(imageName).src = image2;
		}
	}
	if (textName) {
		if (display=='none') {
			document.getElementById(textName).innerHTML = text1;
		} else {
			document.getElementById(textName).innerHTML = text2;
		}
	}
}

// 将所有下拉框设置为显示或隐藏
function hideSelect(type) {
	if (type=='') {
		selectT = 'none';
	} else {
		selectT = '';
	}
	var ss = document.getElementsByTagName('select');
	for (i=0;i<ss.length;i++) {
		x = ss[i];
		x.style.display = type;
	}
}