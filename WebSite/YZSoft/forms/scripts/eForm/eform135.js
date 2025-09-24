var formId = "FRM135";

function addTableToSheet(workbook, sheetName, tableElement, coName, calYM) {
    const sourceSheet = workbook.getWorksheet('人員名單') || workbook.worksheets[0]; // 更保險的方式
    const safeSheetName = sheetName.substring(0, 31).replace(/[\]\\\/\?\*\[\]]/g, '');
    const sheet = workbook.addWorksheet(safeSheetName);

    // 工具函式：取欄位值
    function getVal(col, row) {
        const val = parseFloat(sourceSheet.getCell(`${col}${row}`)?.value ?? 0);
        return isNaN(val) ? 0 : val;
    }

    // 工具函式：欄位加總
    function sumCols(cols, row) {
        return cols.reduce((sum, col) => sum + getVal(col, row), 0);
    }

    // 設定欄寬
    ['A', 'B', 'C', 'D'].forEach((col, idx) => {
        /*const widths = [12, 10, 16, 8];*/
        const widths = [12, 8, 12, 8];
        sheet.getColumn(col).width = widths[idx];
    });

    // 表頭公司名稱與計算年月
    sheet.mergeCells('A1:H1');
    sheet.getCell('A1').value = coName;
    sheet.getCell('A1').font = { bold: true, size: 12 };
    sheet.getCell('A1').alignment = { horizontal: 'left' };

    sheet.mergeCells('A2:H2');
    sheet.getCell('A2').value = '計算年月：' + calYM;
    sheet.getCell('A2').font = { italic: true, size: 11 };
    sheet.getCell('A2').alignment = { horizontal: 'left' };

    const categories = [
        {
            title: '無薪假',
            columns: ['D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'AW', 'AX', 'AY', 'AZ'],
            headers: ['部門', '工號', '姓名', '總時數']
        },
        {
            title: '半薪假',
            columns: ['L', 'M', 'N', 'O'],
            headers: ['部門', '工號', '姓名', '總時數']
        },
        {
            title: '出勤加班',
            columns: ['AC', 'AF', 'AH', 'AD', 'AG', 'AI', 'AE', 'AJ', 'AK'], // 所有可能欄位
            headers: [
                '部門', '工號', '姓名',
                '加班\n(1.34)', '加班\n(1.67)',
                '國定假日\n加班(1+1)',
                '休息日加\n班(2.67)',
                '特殊加班\n(1+2)'
            ]
        },
        {
            title: '特休補休結薪',
            columns: ['AM', 'AN', 'AO', 'AP', 'AQ', 'AR', 'AS', 'AT', 'AU', 'AV'],
            headers: ['部門', '工號', '姓名', '特休', '補休結薪(1.34)', '補休結薪(1.67)', '補休結薪國定(1+1)', '補休結薪休息日(2.67)','補休結薪特殊(1+2)']
        }
    ];

    let writeRow = 3;

    categories.forEach(cat => {

        const startRow = writeRow; // 記錄框線開始列
        //let rowHasData = false;

        // 小標題列
        sheet.mergeCells(`A${writeRow}:D${writeRow}`);
        sheet.getCell(`A${writeRow}`).value = cat.title;
        sheet.getCell(`A${writeRow}`).font = { bold: true, size: 12 };
        sheet.getCell(`A${writeRow}`).alignment = { horizontal: 'left' };
        writeRow++;

        // 欄位標題列
        const headerRow = sheet.getRow(writeRow);
        headerRow.values = [, ...cat.headers]; // 留出空白欄位 A
        headerRow.font = { bold: true };
        // 加入換行設定
        headerRow.eachCell(cell => {
            cell.alignment = { horizontal: 'center', vertical: 'middle', wrapText: true };
        });
        writeRow++;

        // 資料列
        let sourceRow = 4;
        while (true) {
            const aVal = sourceSheet.getCell(`A${sourceRow}`).value;
            if (aVal === undefined || aVal === null || String(aVal).trim() === "") break;

            if (cat.title === '出勤加班') {
                // 各類加班加總
                const otValues = {
                    ot134: sumCols(['AC', 'AF', 'AH'], sourceRow),
                    ot167: sumCols(['AD', 'AG', 'AI'], sourceRow),
                    otNatl: sumCols(['AE'], sourceRow),
                    otRest: sumCols(['AJ'], sourceRow),
                    otSpec: sumCols(['AK'], sourceRow)
                };
                const totalOT = Object.values(otValues).reduce((a, b) => a + b, 0);
                if (totalOT === 0) {
                    sourceRow++;
                    continue;
                }

                // 寫入部門、工號、姓名
                ['A', 'B', 'C'].forEach(col => {
                    sheet.getCell(`${col}${writeRow}`).value = sourceSheet.getCell(`${col}${sourceRow}`).value;
                    sheet.getCell(`${col}${writeRow}`).alignment = { wrapText: true };
                });

                // 寫入加班資料
                sheet.getCell(`D${writeRow}`).value = otValues.ot134;
                sheet.getCell(`E${writeRow}`).value = otValues.ot167;
                sheet.getCell(`F${writeRow}`).value = otValues.otNatl;
                sheet.getCell(`G${writeRow}`).value = otValues.otRest;
                sheet.getCell(`H${writeRow}`).value = otValues.otSpec;

                ['D', 'E', 'F', 'G', 'H'].forEach(col => {
                    const cell = sheet.getCell(`${col}${writeRow}`);
                    cell.font = { bold: true };
                    cell.numFmt = '#,##0.00';
                });

            }
            else if (cat.title === '特休補休結薪') {
                // 特休補休結薪加總
                const otValues = {
                    otspeHo: sumCols(['AM'], sourceRow),
                    otsp134: sumCols(['AN', 'AQ', 'AS'], sourceRow),
                    otsp167: sumCols(['AO', 'AR', 'AT'], sourceRow),
                    otspNatl: sumCols(['AP'], sourceRow),
                    otspRest: sumCols(['AU'], sourceRow),
                    otspSpec: sumCols(['AV'], sourceRow)
                };
                const totalSPOT = Object.values(otValues).reduce((a, b) => a + b, 0);
                if (totalSPOT === 0) {
                    sourceRow++;
                    continue;
                }

                // 寫入部門、工號、姓名
                ['A', 'B', 'C'].forEach(col => {
                    sheet.getCell(`${col}${writeRow}`).value = sourceSheet.getCell(`${col}${sourceRow}`).value;
                    sheet.getCell(`${col}${writeRow}`).alignment = { wrapText: true };
                });

                // 寫入加班資料
                sheet.getCell(`D${writeRow}`).value = otValues.otspeHo;
                sheet.getCell(`E${writeRow}`).value = otValues.otsp134;
                sheet.getCell(`F${writeRow}`).value = otValues.otsp167;
                sheet.getCell(`G${writeRow}`).value = otValues.otspNatl;
                sheet.getCell(`H${writeRow}`).value = otValues.otspRest;
                sheet.getCell(`I${writeRow}`).value = otValues.otspSpec;

                ['D', 'E', 'F', 'G', 'H','I'].forEach(col => {
                    const cell = sheet.getCell(`${col}${writeRow}`);
                    cell.font = { bold: true };
                    cell.numFmt = '#,##0.00';
                });

            }
            else {
                const total = sumCols(cat.columns, sourceRow);
                if (total === 0) {
                    sourceRow++;
                    continue;
                }

                ['A', 'B', 'C'].forEach(col => {
                    sheet.getCell(`${col}${writeRow}`).value = sourceSheet.getCell(`${col}${sourceRow}`).value;
                    sheet.getCell(`${col}${writeRow}`).alignment = { wrapText: true };
                });

                const dCell = sheet.getCell(`D${writeRow}`);
                dCell.value = total;
                dCell.font = { bold: true };
                dCell.numFmt = '#,##0.00';
            }

            sourceRow++;
            writeRow++;
        }
        const endRow = writeRow - 1; // 類別結束列
        const totalCols = cat.headers.length; // 區塊總欄數

        // 套用外框 + 內框
        for (let r = startRow; r <= endRow; r++) {
            for (let c = 1; c <= totalCols; c++) {
                const cell = sheet.getRow(r).getCell(c);

                cell.border = {
                    top: { style: r === startRow ? 'thick' : 'thin', color: { argb: '000000' } },
                    bottom: { style: r === endRow ? 'thick' : 'thin', color: { argb: '000000' } },
                    left: { style: c === 1 ? 'thick' : 'thin', color: { argb: '000000' } },
                    right: { style: c === totalCols ? 'thick' : 'thin', color: { argb: '000000' } }
                };
            }
        }

        //const endRow = writeRow - 1;// 資料結束列
        //// 套用粗外框
        //for (let r = startRow; r <= endRow; r++) {
        //    for (let c = 1; c <= cat.headers.length; c++) {
        //        const cell = sheet.getRow(r).getCell(c);
        //        cell.border = {
        //            top: { style: r === startRow ? 'thick' : undefined, color: { argb: '000000' } },
        //            bottom: { style: r === endRow ? 'thick' : undefined, color: { argb: '000000' } },
        //            left: { style: c === 1 ? 'thick' : undefined, color: { argb: '000000' } },
        //            right: { style: c === cat.headers.length ? 'thick' : undefined, color: { argb: '000000' } }
        //        };
        //    }
        //}


        writeRow++; // 區隔空一行
    });

    return sheet;
}

function applyDoTransaction(data) {
    debugger;
    TOPCO.tempData = data;

    if (!validation(data)) return false;
    var msg = '';
    var cocodeVal = data['FormData']['APP_EFORM_COMMON']['Cocode'];
    var CoAbbvVal = $("#hfLoginUserCoAbbv").val();


    if (msg != '') {
        alert(msg);
        return false;
    }

    debugger;
    var resultData = TOPCO.ajax('../../Handlers/eForm135.ashx?method=DoTransaction', data['FormData']);
    var FRM135 = data['FormData']['FRM135'];
    var FRM135_D1 = data['FormData']['FRM135_D1'];
    var APP_EFORM_COMMON = data['FormData']['APP_EFORM_COMMON'];

    //var totalValue = $('#lblTotal').text();
    TOPCO.setFormValue('FRM135', 'DestinationUserA', resultData.DestinationUserA);
    TOPCO.setFormValue('FRM135', 'DestinationUserB', resultData.DestinationUserB);
    var SUser = APP_EFORM_COMMON.SUser;
    var ApplyDeptNO = APP_EFORM_COMMON.ApplyDeptNO;
    var ApplyDate = APP_EFORM_COMMON.ApplyDate; // "2025-08-13 17:20:58"
    if (ApplyDate && ApplyDate.includes(" ")) {
        var [datePart, timePart] = ApplyDate.split(" ");

        FRM135_D1.forEach(row => {
            // 設定到每一筆的 XDATE 與 XTIME
            TOPCO.setFormValue('FRM135_D1', 'XDATE', datePart, row.__index);
            TOPCO.setFormValue('FRM135_D1', 'XTIME', timePart, row.__index);
            TOPCO.setFormValue('FRM135_D1', 'SUser', SUser, row.__index);
            TOPCO.setFormValue('FRM135_D1', 'ApplyDeptNO', ApplyDeptNO, row.__index);
        });
    }

    //EX. 日週報缺繳月統計表-202502 崇越科技
    var title = "月請假時數彙總表";
    //var SalaryKind = frm135['SalaryKind'];
    var txtCalYM = FRM135['CalYM'];
    var txtSalayrName = "公司中文";//公司名稱
    var Issupervisor = "Y";

    var titleFolio = title + "-" + txtCalYM + " " + CoAbbvVal;
    TOPCO.setFormValue('APP_EFORM_COMMON', 'Folio', titleFolio);
    TOPCO.setFormValue('FRM135', 'Issupervisor', Issupervisor);//預設Y



    var EMPNO = FRM135_D1[0].EMPNO;
    //若月請假時數彙總無資料，請將Issupervisor欄位寫入N
    if (FRM135_D1[0].EMPNO) {

        TOPCO.setFormValue('FRM135', 'Issupervisor', 'Y');
    }
    else {
        TOPCO.setFormValue('FRM135', 'Issupervisor', 'N');
    }

    return true;
}

function approveDoTransaction(data) {
    debugger;
    TOPCO.tempData = data;

    //if (!validation(data)) return false;
    var msg = '';
    var cocodeVal = data['FormData']['APP_EFORM_COMMON']['Cocode'];
    var CoAbbvVal = $("#hfLoginUserCoAbbv").val();


    if (msg != '') {
        alert(msg);
        return false;
    }

    debugger;
    var resultData = TOPCO.ajax('../../Handlers/eForm135.ashx?method=DoTransaction', data['FormData']);
    var frm135 = data['FormData']['FRM135'];
    var frm135_D1 = data['FormData']['FRM135_D1'];
    



    return true;
}

function delD1Row(obj) {

    var grid = agent.findGridFromTableName('', 'FRM135_D1');//取得BPM明細物件
    var $btn = $(obj);//取得所按下的刪除按鈕物件
    var no = parseInt($btn.parent().parent().find('td').first().find('span').html());//取得XGridLineNo編號
    grid.deleteBlocks(no - 1, 1);//刪除該行資料列f
}

function validation(data) {
    var result = true;
    var msg = '';
    var frm135 = data['FormData']['FRM135'];
    var frm135d1row = data['FormData']['FRM135_D1'].length;

    var attachmentsContainer = document.getElementById("uceFormFileUpload_attAttachFiles");
    var attachmentItems = attachmentsContainer.getElementsByClassName("yz-xform-field-attachments-item");
    // 計算數量
    var attachmentCount = attachmentItems.length;

    //計薪年月CalYM、考勤區間SDATE、附加檔案、附加表單、會簽人員
    if (frm135['CalYM'] == '') {
        msg += (validateMsg['txtYMValue'] + '\n');
        result = false;
    }
    else {
        // 使用正則表達式檢查是否符合 YYYYMM 格式
        var regex = /^(19|20)\d{2}(0[1-9]|1[0-2])$/;

        if (!regex.test(frm135['CalYM'])) {
            //msg += ('請輸入有效的YYYYMM格式\n');
            msg += (validateMsg['txtYMERROR'] + '\n');
            result = false;
        }

    }

    if (frm135['SDATE'] == '') {
        msg += (validateMsg['txtSDATEValue'] + '\n');
        result = false;
    }

    var cocode = data['FormData']['APP_EFORM_COMMON']['Cocode'];
    var ym = frm135['CalYM'];
    var year = ym.substring(0, 4);
    var month = ym.substring(4, 6);

    // 拆出數字年、月
    let year1 = parseInt(ym.slice(0, 4), 10);        // 2024
    let month1 = parseInt(ym.slice(4, 6), 10);        // 12

    //取得下一個月度
    // 加 1 個月；若超過 12 就進位到下一年
    month1 += 1;
    if (month1 === 13) {
        month1 = 1;
        year1 += 1;
    }

    // 組成字串結果
    const nextyear = String(year1);                  // "2025"
    const nextmonth = String(month1).padStart(2, '0'); // "01"
    //檢查是否關帳
    var resultValue = TOPCO.ajax('../../Handlers/eForm135.ashx?method=GetAtMonth&cocode=' + cocode + '&year=' + year + '&month=' + nextmonth);
    if (resultValue && resultValue.success && resultValue.data && resultValue.data.length > 0) {
        var isClose = resultValue.data[0].IsClose;
        // 如果為 false，提示未關帳
        if (isClose === false) {
            msg += (validateMsg['isClosefalse'] + '\n');
            result = false;
        }
    }




    if (msg != '') {
        displayErrorMessages(msg);
        return false;
    }

    return result;
}
function formatErrorMessage(serialNumber, msg) {
    debugger;
    return '序號:' + serialNumber + ' ' + msg + '\n';
}

function displayErrorMessages(msg) {
    // 在這裡，你可以根據你的需求顯示錯誤訊息，這僅是一個簡單的範例
    alert(msg);
}

function fillDateInfoByCalYM() {
    var ym = $("#txtCalYM input").val()?.trim();
    if (!ym) return;

    var regex = /^(19|20)\d{2}(0[1-9]|1[0-2])$/;
    if (!regex.test(ym)) return;

    var year = parseInt(ym.substring(0, 4));
    var month = parseInt(ym.substring(4, 6));

    var firstDay = new Date(year, month - 1, 1);
    var lastDay = new Date(year, month, 0);
    var nextMonth = new Date(year, month, 1);
    var atym = nextMonth.getFullYear() + "/" + String(nextMonth.getMonth() + 1).padStart(2, '0');

    var formatDate = function (date) {
        var y = date.getFullYear();
        var m = String(date.getMonth() + 1).padStart(2, '0');
        var d = String(date.getDate()).padStart(2, '0');
        return y + "/" + m + "/" + d;
    };

    var sdate = formatDate(firstDay);
    var edate = formatDate(lastDay);

    $("#txtATYM input").val(atym);
    $("#txtSDATE input").val(sdate);
    $("#txtEDATE input").val(edate);
    $("#txtSEdate").text(sdate + " ~ " + edate);
}

function excludeDeptChange() {
    debugger;

    //var cocode = "J07";
    //var year = "2024";
    //var month = "01";
    
    var loginuser = $("#hfloginUserID").val()?.trim();
    var today = new Date();
    //var xDateStr = today.getFullYear() + "-"
    //    + String(today.getMonth() + 1).padStart(2, '0') + "-"
    //    + String(today.getDate()).padStart(2, '0');  // "2025-08-14"

    var xDateStr =
        String(today.getFullYear()) +
        String(today.getMonth() + 1).padStart(2, '0') +
        String(today.getDate()).padStart(2, '0');

    var xTimeStr = String(today.getHours()).padStart(2, '0') + ":"
        + String(today.getMinutes()).padStart(2, '0') + ":"
        + String(today.getSeconds()).padStart(2, '0'); // "17:25:30"

    var ym = $("#txtCalYM input").val()?.trim();
    //var LoginUserCocode = $("#hfLoginUserCocode").val()?.trim();
    var LoginUserCoAbbv = $("#hfLoginUserCoAbbv").val()?.trim();
    //var cocode = LoginUserCocode;
    var LoginUserCocode = $("#hfLoginUserCocode").val()?.trim();

    // 判斷是否為一碼，若是則補上 XX，例如 A => AXX
    var cocode = (LoginUserCocode && LoginUserCocode.length === 1)
        ? LoginUserCocode + 'XX'
        : LoginUserCocode;


    var year = ym.substring(0, 4);
    var month = ym.substring(4, 6);

    // 拆出數字年、月
    let year1 = parseInt(ym.slice(0, 4), 10);        // 2024
    let month1 = parseInt(ym.slice(4, 6), 10);        // 12

    //取得下一個月度
    // 加 1 個月；若超過 12 就進位到下一年
    month1 += 1;
    if (month1 === 13) {
        month1 = 1;
        year1 += 1;
    }

    // 組成字串結果
    const nextyear = String(year1);                  // "2025"
    const nextmonth = String(month1).padStart(2, '0'); // "01"

    if (!ym) {
        alert("請輸入年月 (YYYYMM)");
        return false;
    }

    // 使用正則表達式檢查是否符合 YYYYMM 格式
    var regex = /^(19|20)\d{2}(0[1-9]|1[0-2])$/;
    if (!regex.test(ym)) {
        alert("請輸入有效的YYYYMM格式");
        return false;
    }

    fillDateInfoByCalYM(); // 填入欄位值


    //範例
    var resultValue = TOPCO.ajax('../../Handlers/eForm135.ashx?method=GetWSMonthlyLeaveDataSummary&cocode=' + cocode + '&year=' + nextyear + '&month=' + nextmonth);
    if (resultValue && resultValue.success && Array.isArray(resultValue.data)) {
        var grid = agent.findGridFromTableName('', 'FRM135_D1'); // 取得 BPM 明細物件
        grid.clearBlocks();
        debugger;
        for (let i = 0; i < resultValue.data.length; i++) {
            let item = resultValue.data[i];
            grid.appendBlock(0);

            //產生顯示離職日
            let name = item.empnamec;
            const leaveTag = formatLeaveDate(item.lastWorkDate);
            if (leaveTag) name += "(" + leaveTag + "離職)";

            grid.Blocks[i].Eles[1].setValue(item.deptabbv);
            grid.Blocks[i].Eles[2].setValue(item.empno);
            /*grid.Blocks[i].Eles[3].setValue(item.empnamec);*/
            grid.Blocks[i].Eles[3].setValue(name);
            grid.Blocks[i].Eles[4].setValue(item.abs01);
            grid.Blocks[i].Eles[5].setValue(item.abs02);
            grid.Blocks[i].Eles[6].setValue(item.abs18);
            grid.Blocks[i].Eles[7].setValue(item.abs040);
            grid.Blocks[i].Eles[8].setValue(item.abs028); // 無薪安胎假
            grid.Blocks[i].Eles[9].setValue(item.abs048); // 無薪颱風假
            grid.Blocks[i].Eles[10].setValue(item.abs042); // 無薪產假(流產)
            /*grid.Blocks[i].Eles[10].setValue(item.maternityWithoutSalary); // 無薪產假(流產)*/
            grid.Blocks[i].Eles[11].setValue(item.abs07); // 曠職
            grid.Blocks[i].Eles[12].setValue(item.abs057); // 防疫照顧假
            grid.Blocks[i].Eles[13].setValue(item.abs058); // 自主健康管理
            grid.Blocks[i].Eles[14].setValue(item.abs059); // 防疫隔離假
            grid.Blocks[i].Eles[15].setValue(item.abs061); // 疫苗接種假
            grid.Blocks[i].Eles[16].setValue(item.abs098); // 特別請假(無薪)

            grid.Blocks[i].Eles[17].setValue(item.abs03);
            grid.Blocks[i].Eles[18].setValue(item.abs04);
            grid.Blocks[i].Eles[19].setValue(item.abs19);
            grid.Blocks[i].Eles[20].setValue(item.abs041);


            grid.Blocks[i].Eles[21].setValue(item.abs08);
            grid.Blocks[i].Eles[22].setValue(item.abs024);
            grid.Blocks[i].Eles[23].setValue(item.abs11);
            grid.Blocks[i].Eles[24].setValue(item.abs09);   // 婚假時數
            grid.Blocks[i].Eles[25].setValue(item.abs10);   // 一般產假時數
            grid.Blocks[i].Eles[26].setValue(item.abs033);  // 產假(流產)時數
            grid.Blocks[i].Eles[27].setValue(item.abs029);  // 陪產假時數
            grid.Blocks[i].Eles[28].setValue(item.abs12);   // 公假時數
            grid.Blocks[i].Eles[29].setValue(item.abs032);  // 公傷病假時數
            grid.Blocks[i].Eles[30].setValue(item.abs026);  // 謀職假時數
            grid.Blocks[i].Eles[31].setValue(item.abs049);  // 產檢假時數

            grid.Blocks[i].Eles[32].setValue(item.abs05);    // 忘刷卡次數
            grid.Blocks[i].Eles[33].setValue(item.abs06);    // 遲到早退次數
            grid.Blocks[i].Eles[34].setValue(item.abs14);    // 加班(1.34)
            grid.Blocks[i].Eles[35].setValue(item.abs15);    // 加班(1.67)
            grid.Blocks[i].Eles[36].setValue(item.abs16);    // 國定假日加班(1+1)
            grid.Blocks[i].Eles[37].setValue(item.abs050);
            grid.Blocks[i].Eles[38].setValue(item.abs051);

            grid.Blocks[i].Eles[39].setValue(item.abs044);   // 休息日加班(1.34)
            grid.Blocks[i].Eles[40].setValue(item.abs045);   // 休息日加班(1.67)
            grid.Blocks[i].Eles[41].setValue(item.abs046);
            grid.Blocks[i].Eles[42].setValue(item.abs047); //不能用，ABS047 WebService 無此欄位 → 保留不寫
            grid.Blocks[i].Eles[43].setValue(item.abs036);

            grid.Blocks[i].Eles[44].setValue(item.new_pay_hrs);               // 特休時數
            grid.Blocks[i].Eles[45].setValue(item.ottype4_abs014);            // 補休結薪(1.34)
            grid.Blocks[i].Eles[46].setValue(item.ottype4_abs015);            // 補休結薪(1.67)
            grid.Blocks[i].Eles[47].setValue(item.ottype4_abs016);            // 補休結薪國定(1+1)
            grid.Blocks[i].Eles[48].setValue(item.ottype4_abs052);            // 補休結薪國定(1.34)
            grid.Blocks[i].Eles[49].setValue(item.ottype4_abs053);            // 補休結薪國定(1.67)
            grid.Blocks[i].Eles[50].setValue(item.ottype4_abs044);
            grid.Blocks[i].Eles[51].setValue(item.ottype4_abs045);
            grid.Blocks[i].Eles[52].setValue(item.ottype4_abs046);            // 補休結薪休息日(2.67)
            grid.Blocks[i].Eles[53].setValue(item.ottype4_abs047);            // 補休結薪特殊(1+2)

            //grid.Blocks[i].Eles[54].setValue(item.deptno);
            grid.Blocks[i].Eles[54].setValue(item.deptno.slice(-5));
            grid.Blocks[i].Eles[55].setValue(item.dutyno);
            grid.Blocks[i].Eles[56].setValue(item.dclass);
            grid.Blocks[i].Eles[57].setValue(item.dlevel);
            grid.Blocks[i].Eles[58].setValue(item.signcode);
            grid.Blocks[i].Eles[59].setValue(item.fullabs);
            grid.Blocks[i].Eles[60].setValue(item.gender);
            grid.Blocks[i].Eles[61].setValue(item.educode);
            grid.Blocks[i].Eles[62].setValue(item.workyears);
            grid.Blocks[i].Eles[63].setValue(item.location);
            grid.Blocks[i].Eles[64].setValue(item.io);
            //grid.Blocks[i].Eles[65].setValue(item.ym);

            // 設定到 D1 欄位
            grid.Blocks[i].Eles[67].setValue(xDateStr);           // XDATE 67 65x
            grid.Blocks[i].Eles[68].setValue(xTimeStr);           // XTIME
            grid.Blocks[i].Eles[69].setValue(loginuser);       // XUSER
            grid.Blocks[i].Eles[70].setValue(item.deptno.slice(-5));     // G_DEPTNO（WebService 取到的）

            grid.Blocks[i].Eles[71].setValue(item.ABS043);
            grid.Blocks[i].Eles[72].setValue(item.ABS034);
            grid.Blocks[i].Eles[73].setValue(item.ABS035);
            grid.Blocks[i].Eles[74].setValue(item.ABS037);
            grid.Blocks[i].Eles[75].setValue(item.ABS038);
            grid.Blocks[i].Eles[76].setValue(item.ABS039);
           

        }


        //$('#Detail1D1').show();
        // 預設載入時顯示基本資料
        showColumnGroup('col-basic');
        applyRed();//發單頁需要紅字
    }



    else {
        alert("取得資料失敗！");
    }


}
//把格式化函式寫在迴圈外，方便重用(離職日期格式)
function formatLeaveDate(raw) {
    if (!raw) return null;

    // 1）在職：只要年 9999 就視為在職
    if (raw.indexOf("9999") !== -1) return null;

    // 2）先試 ISO 8601：yyyy-MM-dd
    let m = raw.match(/^(\d{4})-(\d{2})-(\d{2})/);
    if (m) return m[1] + m[2] + m[3];   // yyyyMMdd

    // 3）再試美式 / 本地：M/d/yyyy 或 MM/dd/yyyy
    m = raw.match(/^(\d{1,2})\/(\d{1,2})\/(\d{4})/);
    if (m) {
        const mm = m[1].padStart(2, "0");
        const dd = m[2].padStart(2, "0");
        return m[3] + mm + dd;          // yyyyMMdd
    }

    // 4）最後丟給 Date 嘗試；NaN 代表解析失敗
    const d = new Date(raw);
    if (!isNaN(d)) {
        if (d.getFullYear() === 9999) return null;
        const yyyy = d.getFullYear();
        const mm = String(d.getMonth() + 1).padStart(2, "0");
        const dd = String(d.getDate()).padStart(2, "0");
        return "" + yyyy + mm + dd;
    }
    return null; // 無法解析
}

//function applyRed() {
//    var ge16 = ['ABS01', 'ABS18', 'ABS048', 'ABS03'];
//    var gt0 = ['ABS01', 'ABS19', 'ABS10', 'ABS033', 'ABS09', 'ABS11'];

//    // 1. 先抓所有 id^="lblABS" 底下的 span
//    $("div[id^='lblABS'] span.yz-xform-field-label").each(function () {
//        var $span = $(this);
//        var txt = $span.text().trim();
//        //var val = parseFloat(txt) || 0;
//        // 嘗試轉為數字
//        var val = parseFloat(txt);

//        // 格式化為小數點兩位（只有當是數字時）
//        if (!isNaN(val)) {
//            $span.text(val.toFixed(2));
//        } else {
//            val = 0; // 若不是有效數字則視為 0
//        }

//        // 2. 往上找到那個真正有 id 的 div[id^='lblABS']
//        var $container = $span.closest("div[id^='lblABS']");    // :contentReference[oaicite:0]{index=0}
//        var id = $container.attr("id");                // e.g. "lblABS19"
//        var code = id.replace(/^lbl/, "");               // 變成 "ABS19"

//        // 3. 套規則：ge16 群大於等於16、gt0 群大於0
//        if ((ge16.indexOf(code) >= 0 && val >= 16) ||
//            (gt0.indexOf(code) >= 0 && val > 0)) {
//            $span.css("color", "red");
//        }
//    });
//}
function applyRed() {
    var ge16 = ['ABS01', 'ABS18', 'ABS048', 'ABS03'];
    var gt0 = ['ABS01', 'ABS19', 'ABS10', 'ABS033', 'ABS09', 'ABS11'];

    // 要排除不做數值處理的欄位 id
    var excludeIds = ['lbldeptabbv', 'lblempno', 'lblempnamec'];

    $("div[id^='lbl'] span.yz-xform-field-label").each(function () {
        var $span = $(this);
        var $container = $span.closest("div[id^='lbl']");
        var id = $container.attr("id");

        // 1. 排除不需要處理的 id
        if (excludeIds.indexOf(id) >= 0) {
            return; // continue
        }

        var txt = $span.text().trim();
        var val = parseFloat(txt);

        // 2. 格式化為小數點兩位（只有當是數字時）
        if (!isNaN(val)) {
            $span.text(val.toFixed(2));
        } else {
            val = 0; // 若不是有效數字則視為 0
        }

        // 3. 抓真正代碼 (id 去掉 lbl 前綴)
        var code = id.replace(/^lbl/, "");

        //// 4. 套規則：ge16 群大於等於16、gt0 群大於0
        //if ((ge16.indexOf(code) >= 0 && val >= 16) ||
        //    (gt0.indexOf(code) >= 0 && val > 0)) {
        //    $span.css("color", "red");
        //}

        // 4. 套規則
        if (
            (ge16.indexOf(code) >= 0 && val >= 16) ||        // ge16 群 >=16
            (gt0.indexOf(code) >= 0 && val > 0) ||         // gt0 群 >0
            (code === 'ABS08' && val >= 24) ||             // ABS08 >=24
            ((code === 'ABS05' || code === 'ABS06') && val >= 3) // ABS05、ABS06 >=3
        ) {
            $span.css("color", "red");
        }

    });
}

function showColumnGroup(group) {
    debugger;
    const allGroups = ['col-basic', 'col-leave', 'col-grid3',
        'col-grid4', 'col-grid5'];

    /* ---------- 1. 切換欄位顯示 ---------- */
    allGroups.forEach(g => {
        document.querySelectorAll('#tableD1 .' + g)
            .forEach(el => el.style.display = 'none');
    });
    document.querySelectorAll('#tableD1 .' + group)
        .forEach(el => el.style.display = '');

    /* ---------- 2. 逐列檢查並決定顯示 ---------- */
    document.querySelectorAll('#tableD1 tbody tr').forEach(row => {
        const cellsInGroup = row.querySelectorAll('.' + group);

        // 判斷這列在「目前群組」是否全為 0 或空
        const hasNonZero = Array.from(cellsInGroup).some(td => {
            const txt = td.textContent.replace(/,/g, '').trim(); // 去掉千分位與空白
            if (txt === '') return false;                       // 空值 → 視為 0
            if (!isNaN(txt)) return parseFloat(txt) !== 0;      // 數字 → 檢查 ≠ 0
            return true;                                        // 文字 → 視為有值
        });

        row.style.display = hasNonZero ? '' : 'none';
    });
}
document.addEventListener("DOMContentLoaded", () => {
    // 點擊 tab 時切換欄位
    document.querySelectorAll('.nav-link').forEach(tab => {
        tab.addEventListener('click', function (e) {
            e.preventDefault();

            // 切換 active 樣式
            document.querySelectorAll('.nav-link').forEach(t => t.classList.remove('active'));
            this.classList.add('active');

            // 切換顯示的欄位群組
            const target = this.dataset.target;
            showColumnGroup(target);
        });
    });

    setTimeout(() => {
        showColumnGroup('col-basic'); // 延遲執行(approve)
    }, 100); // 可依情況調整毫秒數（例如 200~300ms）
    // 預設載入時顯示基本資料
    showColumnGroup('col-basic');
});
function setXTextBoxValue(ctrlId, rowIndex, value) {
    debugger;
    var inputId = ctrlId + "_" + rowIndex;
    var $input = $("#" + inputId);
    if ($input.length) {
        $input.val(value).change();           // 顯示 + 更新資料結構
        if ($input[0]) $input[0]._changed = true; // 通知 BPM 控制項有變更
    }
}
function addD1Row(e, row, val) {

    var grid = agent.findGridFromTableName('', 'FRM135_D1');
    grid.appendBlock(0);
    everyDataRow = row;

}
function removeD1(obj) {
    debugger;
    var index = parseInt($(obj).parent().parent().find('td span').first().html());
    if (isNaN(index)) return;

    var grid = agent.findGridFromTableName('', 'FRM135_D1');
}
function rblSalaryKindIdValueChange(val, e, target) {
    $(target).find('input').val($(target).parent().find(':checked').next('label:first').html());
    return true;
}

function FinishHandle(tempData) {
    debugger;
    var resultData = TOPCO.ajax('../../Handlers/eForm135.ashx?method=FinishHandle', tempData['FormData']);
    if (resultData.DestinationFinish == "") {
        return false;
    }
    return true;
}

