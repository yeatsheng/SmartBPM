var formId = "FRM023";
debugger;

function applyDoTransaction(data) {
    TOPCO.tempData = data;
    var bpStation = $("#hidBpStation").val();
    var cocode = $("#hidCocode").val();

    //if (!validation(data)) return false;

    //TOPCO.showLoading();
    //$.ajax({
    //    type: 'Post',
    //    url: '../../Handlers/eForm023.ashx?method=DoTransaction',
    //    async: false,
    //    data: JSON.stringify(data['FormData']),
    //    success: function (result) {

    //        try {
    //            var data = JSON.parse(result);

    //            //將要寫入的資料補充進去
    //            //TOPCO.setFormValue('FRM147', 'DestinationUserA', data.DestinationUserA);
    //            //TOPCO.setFormValue('FRM147', 'DestinationUserE', data.DestinationUserE);
    //            //setValue();
    //            setD1Value();
    //        } catch (e) {
    //            return false;
    //        }
    //        finally {
    //            TOPCO.showLoading(false);
    //        }

    //    },
    //    error: function (jqXHR, textStatus, errorThrown) {
    //        TOPCO.showLoading(false);
    //        return false;
    //    }
    //});

    
    var resultData = TOPCO.ajax('../../Handlers/eForm023.ashx?method=DoTransaction', data['FormData']);
    var frm023 = data['FormData']['FRM023'];
    var Cocode = data['FormData']['APP_EFORM_COMMON']['Cocode'];
    if (resultData == null) {
        return false;
    }
    //塞資料
    //如SealType=Control則將isControl寫入Y,SealType!=Control寫入N
    if (frm023['ApplySeal'] == "Control") {
        TOPCO.setFormValue('FRM023', 'isControl', "Y");
    }
    else {
        TOPCO.setFormValue('FRM023', 'isControl', "N");
    }
    debugger;
    //判斷該印鑑是否多保管人，如有資料請將multiCustodians寫入Y，若查無資料multiCustodians寫入N
    var resultValue = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetSealNo&cocode=' + Cocode + '&sealtype=' + frm023['ApplySealType'] + '&sealname=' + frm023['ApplySealName'] );
    TOPCO.setFormValue('FRM023', 'ApplySeal', resultValue.sealNo);//前端DDL儲存ApplySealType，所以在這裏塞入印鑑類別代號
    if (resultValue.result != "") {
        TOPCO.setFormValue('FRM023', 'multiCustodians', resultValue.result);
    }
    else {
        TOPCO.setFormValue('FRM023', 'multiCustodians', 'N');
    }

    
    //TOPCO.setFormValue('FRM023', 'DestinationUserA', resultData.DestinationUserA);
    //TOPCO.setFormValue('FRM023', 'DestinationUserD', resultData.DestinationUserD);
    //TOPCO.setFormValue('FRM023', 'DestinationUserP', resultData.DestinationUserP);



    var titleText = valueText["titleText"];

    //TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', titleFolio);



    //action為送件則略過集董簽核
    if ($('#hidIsReportToChairman').val() == 'NO') {
        var groupChairman = $('#hidGroupChairman').val();
        var destinationuserD = $("#hidDestinationUserD").val();
        if (action == '送件' && destinationuserD.indexOf(groupChairman) >= 0) {
            destinationuserD = destinationuserA.replace(';' + groupChairman, '');
            TOPCO.setFormValue('FRM023', 'DestinationUserD', destinationuserD);
        }
    }

    return true;
}
function approveDoTransaction(data, action) {//簽核加上
    //action為送件則略過集董簽核
    if ($('#hidIsReportToChairman').val() == 'NO') {
        var groupChairman = $('#hidGroupChairman').val();
        var destinationuserD = $("#hidDestinationUserD").val();
        if (action == '送件' && destinationuserD.indexOf(groupChairman) >= 0)
            destinationuserD = destinationuserD.replace(';' + groupChairman, '');
        TOPCO.setFormValue('FRM023', 'DestinationUserD', destinationuserD);
    }

    TOPCO.tempData = data;

    if (!approveValidation(data)) return false;

    doTransactionresult = false;

    TOPCO.showLoading();
    $.ajax({
        type: 'Post',
        url: '../../Handlers/eForm023.ashx' + window.location.search + '&method=DoTransaction',
        async: false,
        data: JSON.stringify(data['FormData']),
        success: function (result) {

            try {
                var data = JSON.parse(result);
                //將要寫入的資料補充進去
                if (data.BpStation == "") {
                    TOPCO.setFormValue('FRM023', 'DestinationUserA', data.DestinationUserA);
                }

                //action為送件則略過集董簽核
                if ($('#hidIsReportToChairman').val() == 'NO') {
                    var groupChairman = $('#hidGroupChairman').val();
                    var destinationuserD = $("#hidDestinationUserD").val();
                    if (action == '送件' && destinationuserD.indexOf(groupChairman) >= 0)
                        destinationuserD = destinationuserD.replace(';' + groupChairman, '');
                    TOPCO.setFormValue('FRM023', 'DestinationUserD', destinationuserD);
                }


            } catch (e) {
                doTransactionresult = false;
                return;
            }

            TOPCO.showLoading(false);
            doTransactionresult = true;
        },
        error: function (jqXHR, textStatus, errorThrown) {
            TOPCO.showLoading(false);
            doTransactionresult = false;
            return;
        }
    });

    return doTransactionresult;
}


function validation(data) {
    var msg = '';
    var result = true;
    var frm023 = data['FormData']['FRM023'];

    

    if (msg != '') alert(msg);

    return result;

}


function approveValidation(data) {
    var bpStation = $("#hidBpStation").val();

    if (validateMsg === undefined) return true;

    var msg = '';
    var frm023 = data['FormData']['FRM023'];
    if (bpStation === 'B') {
        if (frm023['TakerEmpNo'] == '') {
            msg += (validateMsg['atcTakerEmpNoValue'] + '\n');
            result = false;

        }
    }

    if (msg != '') alert(msg);

    return msg == '';

}

function ShowSealTypeTable() {
    var table = document.getElementById("tbSealType");
    var keeperDiv = document.getElementById("Keeper_div");

    // 顯示 tbSealType 並隱藏 Keeper_div
    if (table.style.display === "none" || table.style.display === "") {
        table.style.display = "table";  // 顯示表格
        keeperDiv.style.display = "none";  // 隱藏 Keeper_div
    } else {
        table.style.display = "none";  // 隱藏表格
    }
}

function ShowKeeperTable() {

    var cocodeval = YZSoft.LoginUser.CoCode;
    if (cocodeval == "T" || cocodeval == "Z") {
        var table = document.getElementById("tbSealType");
        var keeperDiv = document.getElementById("KeeperForZ_div");

        if (keeperDiv.style.display === "none" || keeperDiv.style.display === "") {
            keeperDiv.style.display = "block"; 
            table.style.display = "none"; 
        } else {
            keeperDiv.style.display = "none"; 
        }


    }
    else if (cocodeval == "M") {
        var table = document.getElementById("tbSealType");
        var keeperDiv = document.getElementById("KeeperForM_div");

        if (keeperDiv.style.display === "none" || keeperDiv.style.display === "") {
            keeperDiv.style.display = "block";
            table.style.display = "none";
        } else {
            keeperDiv.style.display = "none";
        }

    }
    else {
        var table = document.getElementById("tbSealType");
        var keeperDiv = document.getElementById("Keeper_div");

        // 顯示 Keeper_div 並隱藏 tbSealType
        if (keeperDiv.style.display === "none" || keeperDiv.style.display === "") {
            keeperDiv.style.display = "block";  // 顯示 Keeper_div
            table.style.display = "none";  // 隱藏 tbSealType
        } else {
            keeperDiv.style.display = "none";  // 隱藏 Keeper_div
        }
    }

    
}



function ApplyScriptValueChange(val, e, target) {//申請原因
    //變更申請原因時，由所選擇的印鑑類別在frm023_r1 資料表Keeper欄位得到保管人角色=>去變更保管人列表
    //申請原因選擇重製或註銷申請，請顯示原保管人、舊印章處理方式欄位=>舊印章處理方式自動選擇註銷
    //取得印鑑類別選擇
    var cocodeVal = YZSoft.LoginUser.CoCode;
    //var sealType = document.getElementById("ext-element-15").value;
    //var selectElement = document.getElementById("ext-element-15");
    //var selectedText = selectElement.options[selectElement.selectedIndex].text;//印鑑類別text
    debugger;
    var selectedOption = $('#ddlApplySealType select option:selected');
    var sealType = selectedOption.val(); // 取得選中的值 (value)
    var selectedText = selectedOption.text(); // 取得選中的顯示文字 (text)

    if (!sealType) { return; }//避免選擇後抓不到印鑑類別跳錯
    document.getElementById('atcKeeper_txt_Text').value = '';
    document.getElementById('atcKeeper_txt_Value').value = '';

    //印鑑類別是管制章、申請原因=重製or註銷，顯示原保管人、舊印章處理方式、舊印章處理方式自動選擇註銷
    if (val == "1" || val == "2") {
        if (sealType == "Control") {
            $("#OldKeeper_div").show();//原保管人
            $("#OldSealUsage_div").show();//舊印章處理方式
            // 找到下拉選單 (select 元素) 並設置值
            var SealDepartmentElement = document.getElementById('ext-element-21');
            SealDepartmentElement.value = '行政（台北）'; // 這裡設置為其中一個選項，你可以根據需求更改
            document.getElementById('ext-element-21').disabled = true;
            // 找到隱藏的輸入框 (input 元素) 並設置值
            var inputSealDepartmentElement = document.getElementById('ext-element-22');
            inputSealDepartmentElement.value = '1';



            // 設置註銷職務於 ddlOldSealUsage (select 元素)
            var selectSealUsage = document.getElementById('ext-element-30');
            selectSealUsage.value = '0'; // '0' 代表註銷

            // 設置隱藏的職務名稱於 hidOldSealUsageName (input 元素)
            var inputSealUsageName = document.getElementById('ext-element-31');
            inputSealUsageName.value = '註銷';

            //document.getElementById('ddlSealDepartment').value = "行政（台北）";//無效
            //var selectElement21 = document.getElementById('ext-element-21');
            //selectElement21.value = "註銷";
            //document.getElementById('ext-element-30').value = "註銷";

            //document.getElementById('ddlOldSealUsage').value = "註銷";//無效
            //var ddlOldSealUsage = $('#<%= ddlOldSealUsage.ClientID %>');


            $('#ddlSealDepartment input').attr('disabled', true);


            // 讓 select 保持 disabled（不可選擇）
            document.getElementById("ddlSealDepartment").disabled = true;
            
            
        }
        else {
            $("#OldKeeper_div").hide();
            $("#OldSealUsage_div").hide();
            document.getElementById('ext-element-21').disabled = false;;
        }





        ////根據所選印鑑先去r1取回值
        var resultData = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetFRM023R1Value&cocode=' + cocodeVal + '&sealtype=' + sealType + '&sealname=' + selectedText);
        // 確保 resultData.data 是一個數組
        if (resultData && resultData.Data && resultData.Data.length > 0) {
            var sealNo = resultData.Data[0].SealNo; // 取得 SealNo
            var keeperVal = resultData.Data[0].Keeper; // 取得 Keeper

        } else {
            keeperVal = 'NULL'; // 使用預設值
        }
        //申請原因選擇[重製][註銷申請]隱藏[重複印鑑資訊]明細(DuplicateSeal_div)，並開放原保管人可供選擇
        $("#DuplicateSeal_div").hide();
        //var $table = $('#atcContractCode');
        //TOPCO.clearAutoComplete($table); //清空自動完成舊資料來源選項


        var cocodeVal = cocodeVal;
        var sealType = sealType;
        var sealNo = sealNo;
        var sealName = selectedText;
        var keeperVal = keeperVal;

        if (keeperVal != "") {
            var resultDataNew = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetSealExclude&cocode=' + cocodeVal + '&sealtype=' + sealType + '&sealno=' + sealNo + '&sealname=' + sealName + '&keeper=' + keeperVal);
            var sealExclude = resultDataNew.SealExclude;
            if (sealExclude == "Y") {
                // 去撈取 dfx075 的 SQL 將值取回塞入
                var resultdfxData = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetOldKeeper&cocode=' + cocodeVal + '&queryDesc=' + sealName + '&keeper=' + keeperVal);

                var autoCompleteElement = document.getElementById('atcOldKeeper_txt_Text'); // 假設這是 AutoComplete 對應的 HTML 元素 ID
                autoCompleteElement.value = ''; // 清空輸入框的值

                // 如果需要清空下拉選單中的選項（假設有選項）
                autoCompleteElement.innerHTML = ''; // 清空下拉選項

                // 同樣地，也清空隱藏的 Value 部分（假設這是控制項對應的隱藏欄位）
                var hiddenValueElement = document.getElementById('atcOldKeeper_txt_Value');
                hiddenValueElement.value = ''; // 清空隱藏的值
                //var selectElement = document.getElementById('atcOldKeeper_txt_Text'); // 假設這是下拉選單的 ID
                //selectElement.innerHTML = ''; // 清空之前的選項
                //document.getElementById('atcOldKeeper_txt_Text').value = '';
                //document.getElementById('atcOldKeeper_txt_Value').value = '';
                //$('input[id*=atcOldKeeper_txt_Text]').val('')
                //$('input[id*=atcOldKeeper_txt_Value]').val('')



                if (resultdfxData && resultdfxData.success) {
                    var data = resultdfxData.data; // 確保使用小寫的 data
                    if (data && data.length > 0) {
                        // 生成下拉選項，asno 和 memo 對應顯示
                        data.forEach(item => {
                            var option = document.createElement('option');
                            option.value = item.asno; // 設置 option 的 value 為 asno
                            option.text = item.asno + ' - ' + item.memo; // 顯示 asno - memo
                            autoCompleteElement.appendChild(option); // 將選項加入到下拉選單中
                        });

                        //// 將每一筆 asno 和 memo 配對並組合顯示
                        //var displayText = data.map(item => item.asno + ' - ' + item.memo).join(', ');
                        //// 將所有的 asno 用逗號分隔連接起來
                        //var value = data.map(item => item.asno).join(', ');
                        //// 將值賦給輸入框
                        //document.getElementById('atcOldKeeper_txt_Text').value = displayText;
                        //document.getElementById('atcOldKeeper_txt_Value').value = value; // 將隱藏輸入框的值設置為 asno
                } else {
                    console.log('無資料');
                }

                    //if (data && data.length > 0) {
                    //    // 選取 AutoComplete 控件
                    //    //var autoCompleteControl = $('#atcOldKeeper_txt_Text');

                    //    document.getElementById('atcOldKeeper_txt_Text').value = data.memo;
                    //    document.getElementById('atcOldKeeper_txt_Value').value = data.asno; // 將隱藏輸入框的值設置為 asno


                    //    // 初始化自動完成功能
                    //    autoCompleteControl.autocomplete({
                    //        source: data.map(function (item) {
                    //            return {
                    //                label: item.memo + ' (' + item.asno + ')', // 顯示在下拉選單中的文字
                    //                value: item.asno // 使用者選擇後的值
                    //            };
                    //        }),
                    //        minLength: 1, // 輸入幾個字元後開始提示
                    //        select: function (event, ui) {
                    //            // 當使用者選擇一個選項時，執行的操作
                    //            $('#atcOldKeeper_txt_Value').val(ui.item.value); // 將選擇的 asno 設置到隱藏欄位
                    //        }
                    //    });

                    //    // 顯示/更新下拉選單的內容
                    //    autoCompleteControl.autocomplete("option", "source", data.map(function (item) {
                    //        return {
                    //            label: item.memo + ' (' + item.asno + ')',
                    //            value: item.asno
                    //        };
                    //    }));
                    //}


                }
            }
        }



        //if (keeperVal != "") {
        //    var resultDataNew = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetSealExclude&cocode=' + cocodeVal + '&sealtype=' + sealType + '&sealno=' + sealNo + '&sealname=' + sealName + '&keeper=' + keeperVal);
        //    var sealExclude = resultDataNew.SealExclude;
        //    if (sealExclude == "Y") {
        //        //去撈取 dfx075的SQL將值取回塞入
        //        /*var resultdfxData = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetERPKeeper&cocode=' + cocodeVal + '&queryDesc=' + sealName + '&keeper=' + keeperVal);*/
        //        var resultdfxData = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetOldKeeper&cocode=' + cocodeVal + '&queryDesc=' + sealName + '&keeper=' + keeperVal);

        //        //var asnoVal = resultdfxData.data.asno;
        //        //document.getElementById("lblOldAsno_Ex").innerHTML = asnoVal;


        //        //if (resultdfxData && resultdfxData.data && resultdfxData.data.length > 0) {
        //        //    console.log(resultdfxData.data); // 確認 data 是否正確存在

        //        //    resultdfxData.data.forEach(function (item) {
                        
        //        //        var asno = item.asno; // 取得每一筆資料的 SealNo
        //        //        var memo = item.memo; // 取得每一筆資料的 Keeper

        //        //        // 其他處理邏輯
        //        //    });
        //        //}

        //        //if (resultdfxData && resultdfxData.success) {
        //        //    var data = resultdfxData.data; // 確保使用小寫的 data
        //        //    if (data && data.length > 0) {
        //        //        var displayText = data.map(item => item.asno + ' - ' + item.memo).join(', '); // 生成顯示文本
        //        //        var value = data[0].asno; // 取得第一個 asno 值

        //        //        // 將值賦給輸入框
        //        //        document.getElementById('atcOldKeeper_txt_Text').value = displayText;
        //        //        document.getElementById('atcOldKeeper_txt_Value').value = value; // 將隱藏輸入框的值設置為 asno
        //        //    } else {
        //        //        console.log('無資料');
        //        //    }
        //        //} else {
        //        //    console.log('回應不成功');
        //        //}

        //        if (resultdfxData && resultdfxData.success) {
        //            var data = resultdfxData.data; // 確保使用小寫的 data
        //            if (data && data.length > 0) {
        //                // 將 AutoComplete 控制項的資料源設置為返回的數據
        //                //var autoCompleteControl = $('#<%= atcOldKeeper.ClientID %> input');
        //                var autoCompleteControl = $('#atcOldKeeper_txt_Text');

        //                autoCompleteControl.data('ui-autocomplete')._renderItem = function (ul, item) {
        //                    return $("<li>")
        //                        .data("item.autocomplete", item)
        //                        .append("<div>" + item.showtext + "</div>") // 使用 showtext
        //                        .appendTo(ul);
        //                };

        //                // 你可能需要這樣來設置 AutoComplete 的來源
        //                autoCompleteControl.autocomplete("option", "source", data);
        //            }
        //        }


        //        //if (resultdfxData && resultdfxData.Data && resultdfxData.Data.length > 0) {
        //        //    var atcOldKeeper = $find('<%= atcOldKeeper.ClientID %>'); // 取得 AutoComplete 控制項的客戶端物件
        //        //    atcOldKeeper.clearItems(); // 清空舊選項

        //        //    resultdfxData.Data.forEach(function (item) {
        //        //        var showText = item.asno + ' - ' + item.memo; // 組合顯示的文字
        //        //        var value = item.asno;  // 將 asno 作為 value

        //        //        atcOldKeeper.addItem(showText, value); // 新增選項到 AutoComplete
        //        //    });
        //        //} else {
        //        //    console.log('無資料');
        //        //}


        //        //populateOldKeeperOptions(resultdfxData);




        //    }
        //}

        

    }
    else if (val == "0") {
        //清空原保管人明細
        $('#txtK01 input').val('');
        $('#txtK02 input').val('');
        $('#txtK03 input').val('');
        $('#txtK04 input').val('');
        $('#txtK05 input').val('');

        $("#OldKeeper_div").hide();
        $("#OldSealUsage_div").hide();
        document.getElementById('ext-element-21').disabled = true;
        //checkDuplicateSeal();//觸發重複印鑑明細撈取

        //申請原因選擇[原始申請]開啟[重複印鑑資訊]明細(DuplicateSeal_div)
        $("#DuplicateSeal_div").show();
        

    }
    else {
        document.getElementById('ext-element-21').disabled = true;
    }


    //當申請原因等於原始申請、重製、註銷申請(申請原因=0、1、2) 且舊印章處理方式 = 保留(ddlOldSealUsage=1)=>去呼叫handler執行sql，取得r1表的SealExclude 如果是Y，去撈取 dfx075的SQL將值取回塞入
    if (val == "0" || val == "1" || val == "2") {

        if (sealType == "") return;
        getKeepUser();

        //取得申請原因
        var ddlApplyScriptValue = document.getElementById("ext-element-17").value;
        var ddlApplyScriptValueElement = document.getElementById("ext-element-17");

        // 舊印章
        var selectSealUsage = document.getElementById('ext-element-30');
        var ddlOldSealUsageValue = selectSealUsage.value;
        if (ddlOldSealUsageValue === "1") { //舊印章是保留

            
           
        }

    }

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}


function populateOldKeeperOptions(resultdfxData) {
    // 確保 resultdfxData 正常取值
    if (resultdfxData && resultdfxData.data && resultdfxData.data.length > 0) {
        //var data = resultdfxData.data;
        var $input = $('#atcOldKeeper_txt_Text');  // 取得目標 input 元素
        //var ASNO = resultdfxData.Data[0].ASNO; 

        var asno = resultdfxData.data[0].ASON;


        var val33 = atcOldKeeper_txt_Text_parameter;
        $('#atcOldKeeper$txt_Value').val(ASNO);

        //// 清除舊的 autocomplete 資料
        //$input.autocomplete({
        //    source: []
        //});
        //$(".ui-autocomplete").empty();  // 清空 autocomplete 的 DOM 選項列表

        // 提取新資料

        var autoCompleteData = data.map(function (item) {
            return {
                label: item.showtext,  // 顯示給使用者看的內容
                value: item.ASNO       // 真正儲存的值
            };
        });

        // 設定新的 autocomplete 資料源
        $input.autocomplete({
            source: autoCompleteData,
            select: function (event, ui) {
                // 當選擇某項時，將 asno 值填入隱藏欄位
                $('#atcOldKeeper$txt_Value').val(ui.item.value);

            }
        });

    } else {
        console.error("No data available to populate autocomplete.");
    }
}


function ApplyScriptFORTZValueChange(val, e, target) {//申請原因

    var selectedOption = $('#ddlApplySealType select option:selected');
    var sealType = selectedOption.val(); // 取得選中的值 (value)
    var selectedText = selectedOption.text(); // 取得選中的顯示文字 (text)
    document.getElementById("ddlSealDepartment").disabled = true;
    //印鑑類別是管制章、申請原因=重製or註銷，顯示原保管人、舊印章處理方式、舊印章處理方式自動選擇註銷
    if (val == "1" || val == "2") {
        if (sealType == "Control") {
            $("#OldKeeper_div").show();//原保管人
            $("#OldSealUsage_div").show();//舊印章處理方式

            // 設置註銷職務於 ddlOldSealUsage (select 元素)
            var selectSealUsage = document.getElementById('ext-element-30');
            selectSealUsage.value = '0'; // '0' 代表註銷

            // 設置隱藏的職務名稱於 hidOldSealUsageName (input 元素)
            var inputSealUsageName = document.getElementById('ext-element-31');
            inputSealUsageName.value = '註銷';

        }
        else {
            $("#OldKeeper_div").hide();
            $("#OldSealUsage_div").hide();
        }
    }
    else if (val == "0") {
        $("#OldKeeper_div").hide();
        $("#OldSealUsage_div").hide();

    }
    else {

    }
    document.getElementById('ext-element-21').disabled = true;
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}


function ApplyScriptFORMValueChange(val, e, target) {//申請原因
    var selectedOption = $('#ddlApplySealType select option:selected');
    var sealType = selectedOption.val(); // 取得選中的值 (value)
    var selectedText = selectedOption.text(); // 取得選中的顯示文字 (text)
    document.getElementById("ddlSealDepartment").disabled = true;
    //印鑑類別是管制章、申請原因=重製or註銷，顯示原保管人、舊印章處理方式、舊印章處理方式自動選擇註銷
    if (val == "1" || val == "2") {
        if (sealType == "Control") {
            $("#OldKeeper_div").show();//原保管人
            $("#OldSealUsage_div").show();//舊印章處理方式

            // 設置註銷職務於 ddlOldSealUsage (select 元素)
            var selectSealUsage = document.getElementById('ext-element-30');
            selectSealUsage.value = '0'; // '0' 代表註銷

            // 設置隱藏的職務名稱於 hidOldSealUsageName (input 元素)
            var inputSealUsageName = document.getElementById('ext-element-31');
            inputSealUsageName.value = '註銷';


        }
        else {
            $("#OldKeeper_div").hide();
            $("#OldSealUsage_div").hide();

        }
    }
    else if (val == "0") {
        $("#OldKeeper_div").hide();
        $("#OldSealUsage_div").hide();
    }
    else {

    }

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}


function ApplySealValueChange(val, e, target) {//印鑑類別
    
    //印鑑類別選擇需重新撈取原保管人
    //印鑑類別是管制章(SealType=Control)時，承辦刻印單位顯示行政（台北）選項，並設定唯讀else關閉唯獨   

    //印鑑類別非管制章(SealType!=Control)時，隱藏原保管人、舊印章處理方式欄位
    //印鑑類別空白，清空保管人，承辦刻印單位可供選擇
    debugger;
    //checkDuplicateSeal();//觸發重複印鑑明細撈取

    

    //取得申請原因
    var selectedValue = document.getElementById("ext-element-17").value;
    var selectElement = document.getElementById("ext-element-17");
    var selectedText = selectElement.options[selectElement.selectedIndex].text;
    //印鑑類別是管制章、申請原因=重製or註銷，顯示原保管人、舊印章處理方式
    if (val === 'Control') {
        if (selectedValue == "1" || selectedValue == "2") {
            $("#OldKeeper_div").show();//原保管人
            $("#OldSealUsage_div").show();//舊印章處理方式

            //$('#ddlSealDepartment input').attr('disabled', true);
            //$('#ddlSealDepartment select').val("行政（台北）");

            // 設定選項顯示為"行政（台北）"
            //document.getElementById("ddlSealDepartment").value = "行政（台北）";//無效
            var selectElement = document.getElementById('ext-element-21');
            selectElement.value = '行政（台北）'; // 這裡設置為其中一個選項，你可以根據需求更改
            document.getElementById('ext-element-22').value = '1';

            //管制章[舊印處理方式]自動選註銷
            var selectSealUsage = document.getElementById('ext-element-30');
            selectSealUsage.value = '0'; // '0' 代表註銷
            var inputSealUsageName = document.getElementById('ext-element-31');
            inputSealUsageName.value = '註銷';

        }
        else {
            document.getElementById('ext-element-21').value = '行政（台北）';
            document.getElementById('ext-element-21').disabled = true;
            document.getElementById('ext-element-22').value = '1';
            checkDuplicateSeal();//觸發重複印鑑明細撈取
        }
        getKeepUser();
    }
    else if (val === 'NotControl') {
        $("#OldKeeper_div").hide();
        $("#OldSealUsage_div").hide();
        
        document.getElementById('ext-element-21').disabled = false;//承辦刻印單位
        getKeepUser();
    } else if (val === '') {

        //印鑑類別為空時清空保管人，承辦刻印單位可供選擇
        document.getElementById('atcKeeper_txt_Text').value = '';
        document.getElementById('atcKeeper_txt_Value').value = '';
        document.getElementById('ext-element-21').disabled = false;//承辦刻印單位
        $("#OldKeeper_div").hide();
        $("#OldSealUsage_div").hide();

    }


    //帶入重複印鑑資訊表：當申請原因是原始申請 or 重製
    //且舊印章處理方式 = 保留
    //或申請原因 = 註銷申請 or 舊印章處理方式是保留
    //符合以上條件時，需再檢查印鑑的唯一屬性是Y時則將ERP保管人設定中的印鑑類別標題、資產編號、印鑑類別、印鑑內容、原保管人、原盤點人，帶入重複印鑑資訊表中，並寫入所對應欄位，如不符合以上條件則不需顯示
    //方法可以是寫在另一個function，符合條件return true，在執行下一個檢查印鑑的唯一 的function最後是y，顯示重複印鑑資訊表



    //底下邏輯應觸發在[舊印章處理方式]、[申請原因]
    // 設置註銷職務於 ddlOldSealUsage (select 元素)
    var selectSealUsage = document.getElementById('ext-element-30');
    var ddlOldSealUsageValue = selectSealUsage.value;
    //selectSealUsage.value = '0'; // '0' 代表註銷
    //當申請原因等於原始申請、重製、註銷申請(申請原因=0、1、2) 且舊印章處理方式 = 保留(ddlOldSealUsage=1)=>去呼叫handler執行sql，取得r1表的SealExclude 如果是Y，去撈取 dfx075的SQL將值取回塞入
    //if (ddlOldSealUsageValue === "1") {
    //    if (selectedValue == "0" || selectedValue == "1" || selectedValue == "2") {
            
    //        //var resultData = TOPCO.ajax('../../Handlers/eForm218.ashx?method=GetEmpName&newcocode=' + remitEmpNo + '&cocode=' + cocodeVal);
    //        //var empName = resultData.EmpName;
    //        debugger;
    //        var cocodeVal = "H";
    //        var sealType = "NotControl";
    //        var sealNo = "12";
    //        var sealName = "(非管制)其他";
    //        var keeperVal = "NULL";

    //        var resultData = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetSealExclude&cocode=' + cocodeVal + '&sealtype=' + sealType + '&sealno=' + sealNo + '&sealname=' + sealName + '&keeper=' + keeperVal);
    //        var sealExclude = resultData.SealExclude;




    //    }

    //}
    
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}

function ApplySealFORTZValueChange(val, e, target) {//印鑑類別

    

    //取得申請原因
    var selectedValue = document.getElementById("ext-element-17").value;
    var selectElement = document.getElementById("ext-element-17");
    var selectedText = selectElement.options[selectElement.selectedIndex].text;
    //印鑑類別是管制章、申請原因=重製or註銷，顯示原保管人、舊印章處理方式
    if (val === 'Control') {
        if (selectedValue == "1" || selectedValue == "2") {//重製、註銷申請
            $("#OldKeeper_div").show();//原保管人
            $("#OldSealUsage_div").show();//舊印章處理方式

        }
        else {//原始申請
            checkDuplicateSeal();//觸發重複印鑑明細撈取
        }
    }
    else if (val === 'NotControl') {
        $("#OldKeeper_div").hide();
        $("#OldSealUsage_div").hide();


    } else if (val === '') {
        document.getElementById('ddlApplySealType').value = "";
        //$('#ddlSealDepartment input').attr('disabled', true);
        //印鑑類別為空時清空保管人，承辦刻印單位可供選擇
        document.getElementById('atcKeeper_txt_Text').value = '';
        document.getElementById('atcKeeper_txt_Value').value = '';
        document.getElementById('ext-element-21').disabled = false;//承辦刻印單位
        $("#OldKeeper_div").hide();
        $("#OldSealUsage_div").hide();

    }

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}

function ApplySealFORMValueChange(val, e, target) {//印鑑類別

    checkDuplicateSeal();//觸發重複印鑑明細撈取

    //取得申請原因
    var selectedValue = document.getElementById("ext-element-17").value;
    var selectElement = document.getElementById("ext-element-17");
    var selectedText = selectElement.options[selectElement.selectedIndex].text;
    //印鑑類別是管制章、申請原因=重製or註銷，顯示原保管人、舊印章處理方式
    if (val === 'Control') {
        if (selectedValue == "1" || selectedValue == "2") {
            $("#OldKeeper_div").show();//原保管人
            $("#OldSealUsage_div").show();//舊印章處理方式

        }
        else {

        }
    }
    else if (val === 'NotControl') {
        $("#OldKeeper_div").hide();
        $("#OldSealUsage_div").hide();


    } else if (val === '') {
        document.getElementById('ddlApplySealType').value = "";
        //$('#ddlSealDepartment input').attr('disabled', true);

        //印鑑類別為空時清空保管人承辦刻印單位可供選擇
        document.getElementById('atcKeeper_txt_Text').value = '';
        document.getElementById('atcKeeper_txt_Value').value = '';
        document.getElementById('ext-element-21').disabled = false;//承辦刻印單位
        $("#OldKeeper_div").hide();
        $("#OldSealUsage_div").hide();

    }

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
//觸發重複印鑑明細撈取
function checkDuplicateSeal() {
    debugger;
    var cocodeVal = YZSoft.LoginUser.CoCode;
    //取得印鑑類別選擇
    var selectedOption = $('#ddlApplySealType select option:selected');
    var sealType = selectedOption.val(); // 取得選中的值 (value)
    var selectedText = selectedOption.text(); // 取得選中的顯示文字 (text)
    //var sealType = document.getElementById("ext-element-15").value;
    //var selectElement = document.getElementById("ext-element-15");
    //var selectedText = selectElement.options[selectElement.selectedIndex].text;//印鑑類別text
    //取得申請原因
    var ddlApplyScriptValue = document.getElementById("ext-element-17").value;
    var ddlApplyScriptValueElement = document.getElementById("ext-element-17");

    if (ddlApplyScriptValue == "0" || ddlApplyScriptValue == "1" || ddlApplyScriptValue == "2") {


        ////根據所選印鑑先去r1取回值
        var resultData = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetFRM023R1Value&cocode=' + cocodeVal + '&sealtype=' + sealType + '&sealname=' + selectedText);
        // 確保 resultData.data 是一個數組
        if (resultData && resultData.Data && resultData.Data.length > 0) {
            var sealNo = resultData.Data[0].SealNo; // 取得 SealNo
            var keeperVal = resultData.Data[0].Keeper; // 取得 Keeper

        } else {
            keeperVal = 'NULL'; // 使用預設值
        }


        var cocodeVal = cocodeVal;
        var sealType = sealType;
        var sealNo = sealNo;
        var sealName = selectedText;
        var keeperVal = keeperVal;

        if (keeperVal != "") {
            var resultDataNew = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetSealExclude&cocode=' + cocodeVal + '&sealtype=' + sealType + '&sealno=' + sealNo + '&sealname=' + sealName + '&keeper=' + keeperVal);
            var sealExclude = resultDataNew.SealExclude;
            if (sealExclude == "Y") {
                //去撈取 dfx075的SQL將值取回塞入
                var resultdfxData = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetERPKeeper&cocode=' + cocodeVal + '&queryDesc=' + sealName + '&keeper=' + keeperVal);
                //var asnoVal = resultdfxData.data.asno;
                //document.getElementById("lblOldAsno_Ex").innerHTML = asnoVal;

                if (resultdfxData.success && Array.isArray(resultdfxData.data) && resultdfxData.data.length > 0) {
                    // 取得第一筆資料
                    var dataItem = resultdfxData.data[0];

                    // 將各欄位的值設置到對應的 HTML 元素
                    document.getElementById("lblOldAsno_Ex").innerHTML = dataItem.asno;
                    document.getElementById("lblOldAsDesc_Ex").innerHTML = dataItem.asdesc;
                    document.getElementById("lblOldMemo_Ex").innerHTML = dataItem.memo;
                    document.getElementById("lblOldKeepUser_Ex").innerHTML = dataItem.empnamec_keepuser;
                    document.getElementById("lblOldErpEmpno_Ex").innerHTML = dataItem.empnamec_empno;
                } else {
                    console.error("取得的資料無效或為空");
                }

            }
        }


    }


}

function getKeepUser() {

    // 設置註銷職務於 ddlOldSealUsage (select 元素)
    var selectSealUsage = document.getElementById('ext-element-30');
    var ddlOldSealUsageValue = selectSealUsage.value;
    var cocodeVal = YZSoft.LoginUser.CoCode;
    //取得印鑑類別選擇
    var selectedOption = $('#ddlApplySealType select option:selected');
    var sealType = selectedOption.val(); // 取得選中的值 (value)
    var selectedText = selectedOption.text(); // 取得選中的顯示文字 (text)
    //var sealType = document.getElementById("ext-element-15").value;
    //var selectElement = document.getElementById("ext-element-15");
    //var selectedText = selectElement.options[selectElement.selectedIndex].text;//印鑑類別text
    //取得申請原因
    var ddlApplyScriptValue = document.getElementById("ext-element-17").value;
    var ddlApplyScriptValueElement = document.getElementById("ext-element-17");

    if (ddlOldSealUsageValue === "1") { //舊印章是保留



    }

    //取得r1表保管人腳色名稱
    var resultData = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetFRM023R1Value&cocode=' + cocodeVal + '&sealtype=' + sealType + '&sealname=' + selectedText);
    if (resultData && resultData.Data && resultData.Data.length > 0) {
        var sealNo = resultData.Data[0].SealNo; // 取得 SealNo
        var keeperVal = resultData.Data[0].Keeper; // 取得 Keeper

    } else {
        keeperVal = 'NULL'; // 使用預設值
    }

    var cocodeVal = cocodeVal;
    var sealType = sealType;
    var sealNo = sealNo;
    var sealName = selectedText;
    var keeperVal = keeperVal;

    if (keeperVal != "") {
        //使用腳色名稱取得保管人工號
        var resultdfxData = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetERPKeeperNo&cocode=' + cocodeVal + '&queryDesc=' + sealName + '&keeper=' + keeperVal);
        var keeperuser = resultdfxData.keeperUserName;
        //塞到畫面欄位atcKeeper
        document.getElementById('atcKeeper_txt_Text').value = keeperuser;
        document.getElementById('atcKeeper_txt_Value').value = keeperuser;

    }
}

function SealDepartmentValueChange(val, e, target) {//承辦刻印單位
    

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}



function OldSealUsageValueChange(val, e, target) {//舊印章處理方式

    //選擇保留=>顯示管理類別
    if (val == "1") {
        $("#ddlOldSealType_div").show();

        var cocodeVal = YZSoft.LoginUser.CoCode;
        //取得印鑑類別選擇
        var sealType = document.getElementById("ext-element-15").value;
        var selectElement = document.getElementById("ext-element-15");
        var selectedText = selectElement.options[selectElement.selectedIndex].text;//印鑑類別text
        //取得申請原因
        var ddlApplyScriptValue = document.getElementById("ext-element-17").value;
        var ddlApplyScriptValueElement = document.getElementById("ext-element-17");

        if (ddlApplyScriptValue == "0" || ddlApplyScriptValue == "1" || ddlApplyScriptValue == "2") {
            

            ////根據所選印鑑先去r1取回值
            var resultData = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetFRM023R1Value&cocode=' + cocodeVal + '&sealtype=' + sealType + '&sealname=' + selectedText);
            // 確保 resultData.data 是一個數組
            if (resultData && resultData.Data && resultData.Data.length > 0) {
                var sealNo = resultData.Data[0].SealNo; // 取得 SealNo
                var keeperVal = resultData.Data[0].Keeper; // 取得 Keeper

            } else {
                keeperVal = 'NULL'; // 使用預設值
            }


            var cocodeVal = cocodeVal;
            var sealType = sealType;
            var sealNo = sealNo;
            var sealName = selectedText;
            var keeperVal = keeperVal;

            if (keeperVal != "") {
                var resultDataNew = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetSealExclude&cocode=' + cocodeVal + '&sealtype=' + sealType + '&sealno=' + sealNo + '&sealname=' + sealName + '&keeper=' + keeperVal);
                var sealExclude = resultDataNew.SealExclude;
                if (sealExclude == "Y") {
                    //去撈取 dfx075的SQL將值取回塞入
                    var resultdfxData = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetERPKeeper&cocode=' + cocodeVal + '&queryDesc=' + sealName + '&keeper=' + keeperVal);
                    //var asnoVal = resultdfxData.data.asno;
                    //document.getElementById("lblOldAsno_Ex").innerHTML = asnoVal;

                    if (resultdfxData.success && Array.isArray(resultdfxData.data) && resultdfxData.data.length > 0) {
                        // 取得第一筆資料
                        var dataItem = resultdfxData.data[0];

                        // 將各欄位的值設置到對應的 HTML 元素
                        document.getElementById("lblOldAsno_Ex").innerHTML = dataItem.asno;
                        document.getElementById("lblOldAsDesc_Ex").innerHTML = dataItem.asdesc;
                        document.getElementById("lblOldMemo_Ex").innerHTML = dataItem.memo;
                        document.getElementById("lblOldKeepUser_Ex").innerHTML = dataItem.keepuser;
                        document.getElementById("lblOldErpEmpno_Ex").innerHTML = dataItem.empno;
                    } else {
                        console.error("取得的資料無效或為空");
                    }

                }
            }
            

        }


    }
    else {
        $("#ddlOldSealType_div").hide();
    }



    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}

function atcOldKeeperOnChange(e, row, text) { //原保管人
    if (!row) { return; } //// 如果 row 為空，則跳出函式
    //這裡需要將所選資料值塞入底下顯示
    var ASNO = row.ASNO;
    var ASDESC = row.ASDESC;
    var MEMO = row.MEMO;
    var EMPNO = row.EMPNO;
    var KEEPUSER = row.KEEPUSER;
    var SHOWTEXT = row.SHOWTEXT;
    var COCODE = row.EIP_COCODE;

    var resulData = TOPCO.ajax('../../Handlers/eForm023.ashx?method=GetUserNames&cocode=' + COCODE + '&empno=' + EMPNO + '&keepuser=' + KEEPUSER);
    var EMPNAME = resulData.EmpName;
    var KEEPUSERNAME = resulData.KeepUserName;

    $('#txtK01 input').val(ASNO);
    $('#txtK02 input').val(ASDESC);
    $('#txtK03 input').val(MEMO);
    $('#txtK04 input').val(EMPNAME);
    $('#txtK05 input').val(KEEPUSERNAME);
}


function ddlOldSealTypeValueChange(val, e, target) {

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}



function DocumentTypeIdValueChange(val, e, target) {//文件性質
    var cocodeval = $('#hfCocode').val();
    if (cocodeval === 'H' || cocodeval === 'H01') {

    }
    else {//預設公司*:顯示: 公函，儲存值: A，預設選取。

        var selectElement = document.getElementById("ext-element-19");//無簽核類別抓取
        // 找到要隐藏的<option>元素
        var optionToHide = selectElement.querySelector('option[value="B"]');

        // 将找到的<option>元素从<select>中移除
        if (optionToHide) {
            optionToHide.remove();
        }
    }
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function DocumentTypeIdValueProject(val, e, target) {//文件性質

    var cocodeval = $('#hfCocode').val();
    if (cocodeval === 'H' || cocodeval === 'H01') {

    }
    else {//預設公司*:顯示: 公函，儲存值: A，預設選取。

        var selectElement = document.getElementById("ext-element-21");//有簽核類別抓取
        // 找到要隐藏的<option>元素
        var optionToHide = selectElement.querySelector('option[value="B"]');

        // 将找到的<option>元素从<select>中移除
        if (optionToHide) {
            optionToHide.remove();
        }
    }
    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}

function SealTypeIdValueChange(val, e, target) {//用印種類

    var cocodeval = $('#hfCocode').val();
    if (cocodeval === 'H' || cocodeval === 'H01') {//建越、建越台中顯示: 公文條戳，儲存值: 16，預設選取。

        var selectElement = document.getElementById("ext-element-17");//無簽核類別抓取
        // 找到要隐藏的<option>元素
        var optionToHide = selectElement.querySelector('option[value="9"]');

        // 将找到的<option>元素从<select>中移除
        if (optionToHide) {
            optionToHide.remove();
        }
    }
    else {
        var selectElement = document.getElementById("ext-element-17");//無簽核類別抓取
        // 找到要隐藏的<option>元素
        var optionToHide = selectElement.querySelector('option[value="16"]');

        // 将找到的<option>元素从<select>中移除
        if (optionToHide) {
            optionToHide.remove();
        }
    }

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}

function SealTypeIdValueProject(val, e, target) {//用印種類
    var cocodeval = $('#hfCocode').val();
    if (cocodeval === 'H' || cocodeval === 'H01') {//建越、建越台中顯示: 公文條戳，儲存值: 16，預設選取。

        var selectElement = document.getElementById("ext-element-19");//有簽核類別抓取
        // 找到要隐藏的<option>元素
        var optionToHide = selectElement.querySelector('option[value="9"]');

        // 将找到的<option>元素从<select>中移除
        if (optionToHide) {
            optionToHide.remove();
        }
    }
    else {
        var selectElement = document.getElementById("ext-element-19");//有簽核類別抓取
        // 找到要隐藏的<option>元素
        var optionToHide = selectElement.querySelector('option[value="16"]');

        // 将找到的<option>元素从<select>中移除
        if (optionToHide) {
            optionToHide.remove();
        }
    }

    $(target).find('input').val($(target).parent().find('select option:selected').text());
    return true;
}
function chkIsGroupProjectChange(val, e, target) {

    // 將 val 值轉換為相應的字母
    var convertedValue = (val === 1) ? 'Y' : 'N';

    // 將轉換後的值設定給 input 元素
    $(target).find('input').val(convertedValue);
    return true;
}
function hidIsGroupProjectShow(val, e, target) {
    var checkbox = $(target).find('input');

    if (val === 'Y') {
        checkbox.prop('checked', true);
    } else {
        checkbox.prop('checked', false);
    }

    return false;
}
function ApproveIsGroupProjectShow(val, e, target) {
    debugger;
    var checkbox = $(target).find('input');
    var label = $(target).find('.yz-xform-field-label');

    if (val === 'Y') {
        checkbox.prop('checked', true);
        //label.text('是');
        label.text(valueText["yes"]);
    } else {
        checkbox.prop('checked', false);
        //label.text('否');
        label.text(valueText["no"]);
    }

    return false;
}