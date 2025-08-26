var pageLoadsStartTime = new Date();
var confirmButtonText = '確認';
var cancelButtonText = '取消';
var validateInputSizeText = '以下資料長度超出限制，請調整輸入內容';
var hintInputSizeText = '上限字數';

TOPCO = {
    INBOX_URL: '/TopcoWebCore/InBox',
    LogLevel: { Trace: 'Trace', Debug: 'Debug', Information: 'Information', Warning: 'Warning', Error: 'Error', Critical: 'Critical' },
    FnsReady: [],
    FnAttachmentsReady: undefined,//附加檔案載入後事件
    FnAfterPost: undefined,//送件提交後事件
    FnBeforeDraft: undefined,//暫存前事件
    FnBeforeSubmit: undefined,//送件前事件
    FnAfterSave: undefined,//暫存後事件
    FnBeforeRecede: undefined,//退件前觸發事件
    FnAfterRecedeApply: undefined,// 退回申請人後事件
    FnAfterRecedeOther: undefined,//退回指定退件人後事件
    FnAfterRecedeBackOptions: undefined,//指定退件人選項載入
    tempData: {},//暫存資料
    isShowLoading: false, //是否顯示遮罩
    isValidateRecedeBackReason: false,//是否驗證必填意見
    getOwnerCt: function () {
        return window.frameElement.containerPanel.ownerCt.ownerCt;
    },//取得BPM表單工具列物件
    getOwnerCtItems: function (targetOwnerCt) {
        if (targetOwnerCt === undefined) targetOwnerCt = TOPCO.getOwnerCt();
        return targetOwnerCt.toolbar.items.items;
    },//取得BPM表單工具列項目
    triggerClick: function (index) {
        var targetOwnerCt = TOPCO.getOwnerCt();
        var items = TOPCO.getOwnerCtItems(targetOwnerCt);
        targetOwnerCt.post(items[index].link);
        return false;
    },//觸發BPM工具列按鈕
    triggerClickByName: function (name) {
        var index = TOPCO.getToolBarItmeIndex(name);
        TOPCO.triggerClick(index);
        return false;
    },//觸發BPM工具列按鈕
    gotoInBox: function (type) {

        if (window.parent.location.href === window.parent.parent.location.href) {
            window.parent.location.href = '/BPM/yzsoft/forms/CloseWindow.html';
            return;
        }
        type = type === undefined ? 'INBOX' : type;
        var extentParams = '?Type=' + type;

        if (decodeURIComponent(document.cookie).indexOf(('&Type=' + type + '&')) > 0 && localStorage.getItem('CLEAR_INBOX_RECORD') == null) {
            extentParams = '';
        }

        localStorage.removeItem('CLEAR_INBOX_RECORD');
        window.parent.location.href = TOPCO.INBOX_URL + extentParams;
    },//回到收件匣
    showLoading: function (isShow) {
        if (isShow == undefined) isShow = true;

        try {
            if (isShow === true) {
                TOPCO.isShowLoading = true;
                loadingModal.show(loadingModalEL);
                return;
            }

            loadingModal.hide(loadingModalEL);
        } catch (e) {

        }
        TOPCO.isShowLoading = false;
    }, //遮罩開關
    getToolBarItmeIndex: function (name) {
        var items = GetOwnerCtItems();
        var length = items.length;
        for (var i = 0; i < length; i++) {
            if (items[i].text == name) return i;
        }
        return -1;
    }, //依照BPM工具列按鈕名稱取得索引位置
    handleNoPermisson: function (msg) {
        $(document).ready(function () {
            alert(msg);
            $('form').remove();
            window.parent.history.go(-1);
        });
    },//沒有權限的表單處理
    convertToHTML: function (val) {
        if (val === undefined || val == null) return "";
        return val.substring(1, val.length - 1).replaceAll('\\r', '').replaceAll('\\n', '').replaceAll('\\t', '').replaceAll('\\', '');
    },//將文字內容轉換成html
    setFormValue: function (tableName, colName, value) {
        if (TOPCO.tempData['FormData'] === undefined) {
            console.log('setFormValue前要設定資料給TOPCO.tempData');
            return;
        }
        if (TOPCO.tempData['FormData'][tableName] === undefined) TOPCO.tempData['FormData'][tableName] = {};

        TOPCO.tempData['FormData'][tableName][colName] = value;
    },//附加寫入資料至BPM(單筆)
    setFormValues: function (tableName, values) {
        TOPCO.tempData['FormData'][tableName] = values;
    },//附加寫入資料至BPM(多筆)
    getUploadFiles: function () {
        var $divWrap = $('#uceFormFileUpload_attAttachFiles div.yz-xform-field-wrap');
        var $child = $divWrap.find('div.yz-xform-field-attachments-items').children();
        var filesInfo = [];
        $child.each(function (index, el) {
            var fileid = $(el).attr('fileid');
            var filename = $(el).attr('filename');
            if (fileid === undefined) return;

            filesInfo.push({
                fileid: fileid,
                filename: filename,
                isUploading: $(el).find('b').length > 0 && $(el).find('b').html().length > 0
            });
        });
        return filesInfo;
    },//取得當前附加檔案的資訊
    clearUploadFiles: function (files) {
        if (files === undefined) files = TOPCO.getUploadFiles();

        $divAttachWrap = $('#uceFormFileUpload_attAttachFiles div.yz-xform-field-wrap');
        $attachValue = $divAttachWrap.find('input[type="text"]');

        files.forEach(function (f) {
            var fileid = f['fileid'];

            $attachValue.val($attachValue.val().replace(fileid, '').replace(';;', ';'));
            $divAttachWrap.find('div[fileid="' + fileid + '"]').remove();
        });
    },//刪除附加檔案
    getCosignUsers: function () {
        var grid = agent.findGridFromTableName('', 'APP_EFORM_COSIGN');
        var users = [];
        grid.Blocks.forEach(function (b) {
            users.push({
                LineNo: b.Eles[0].getValue(),
                CosignUser: b.Eles[1].getValue(),
                CosignUserName: b.Eles[2].getValue(),
            });
        });
        return users;
    },//取得當前會簽人員資料
    clearCosignUsers: function () {
        var coSignUserGrid = agent.findGridFromTableName('', 'APP_EFORM_COSIGN');
        if (coSignUserGrid === undefined) return;
        coSignUserGrid.clearBlocks();
        $('#ucSelectCoSign_macCoSign').val('');
    },//清空會簽人員
    appendCosignUsers: function (userids) {

        if (userids === '' || userids === undefined) return;

        if (userids.indexOf(';') >= 0) userids = userids.split(';');
        else if (userids.indexOf(',') >= 0) userids = userids.split(',');

        if (Array.isArray(userids) === false) return;

        var coUsers = TOPCO.getCosignUsers();

        //過濾掉重複工號
        for (var i = 0; i < coUsers.length; i++) {
            userids = userids.filter(function (u) { return u != coUsers[i].CosignUser });
        }

        var postData = {
            formCocode: YZSoft.LoginUser.CoCode,
            userids: userids
        };

        try {

            var data = TOPCO.ajax('../../Handlers/Shared.ashx?method=GetCoSigns', postData);

            $sourceData = $('#ucSelectCoSign_lbSource');
            $macCoSign = $('#ucSelectCoSign_macCoSign');
            coSignUserGrid = agent.findGridFromTableName('', 'APP_EFORM_COSIGN');
            coSignUserGridIndex = coSignUserGrid.Blocks.length - 1;

            data.forEach(function (d) {
                var cosignUser = d.empno;
                var cosignUserName = d.empnamec;

                coSignUserGrid.appendBlock(0);
                coSignUserGridIndex++;

                coSignUserGrid.Blocks[coSignUserGridIndex].Eles[1].setValue(cosignUser);
                coSignUserGrid.Blocks[coSignUserGridIndex].Eles[2].setValue(cosignUserName);

                $macCoSign.val($macCoSign.val() + '"' + cosignUserName + '"(' + cosignUser + ');');
            })
        } catch (e) {
            console.log(e);
        }
    },//附加會簽人員
    getBPRoleUser: function (roleid, cocode) {
        var url = '../../Handlers/Shared.ashx?method=getBPRoleUser';
        if (roleid !== undefined) url += '&roleid=' + roleid;
        if (cocode !== undefined) url += '&rolecocode=' + cocode;

        return TOPCO.ajax(url);
    },//取得簽核腳色資料
    isSimulationMode: function () {
        return !$('div[role="toolbar"]', parent.document).is(':hidden');
    },//是否為流程模擬模式
    getUrlParams: function () {
        var urlSearchParams = new URLSearchParams(window.location.search);
        return Object.fromEntries(urlSearchParams.entries());
    },//取得網址參數
    getDClassNamec: function (d) {
        var arr = ["零", "一", "二", "三", "四", "五", "六", "七", "八", "九", "十", "十一", "十二", "十三", "十四"];
        var dclass = parseInt(d);
        if (isNaN(dclass)) return '';

        return arr[dclass] + '職等';
    },//取得職等中文字串
    ajax: function (url, postData, async) {
        var type = postData === undefined ? 'Get' : 'Post';
        var queryString = location.search.substring(1);
        var urlAppendSign = url.indexOf('?') < 0 ? '?' : '&';
        var qParams = queryString.split('&');

        if (async === undefined) async = false;

        for (var i = 0; i < qParams.length; i++) {
            var nv = qParams[i].split('=');
            if (url.toUpperCase().indexOf(nv[0].toUpperCase()) >= 0) continue;

            url += '&' + qParams[i];
        }

        if (url.indexOf('tid=') < 0 && agent !== undefined && agent.urlParams.tid !== undefined) url += ('&tid=' + agent.urlParams.tid);
        if (url.indexOf('pid=') < 0 && agent !== undefined && agent.urlParams.pid !== undefined) url += ('&pid=' + agent.urlParams.pid);

        returnData = null;
        $.ajax({
            type: type,
            url: url,
            async: async,
            data: JSON.stringify(postData),
            success: function (result) {
                try {
                    var data = TOPCO.jsonStringToObj(result);
                    if (data.success !== undefined && !data.success) {
                        alert(data.errorMessage);
                        return;
                    }
                    returnData = data;

                } catch (e) {
                    return;
                }
            },
            error: function (jqXHR, textStatus, errorThrown) {
                returnData = null;
                return;
            }
        });

        return returnData;
    },
    jsonStringToObj: function (json) {
        var count = 1;
        var maxCount = 10;

        if (json === undefined) return undefined;

        while (typeof (json) == 'string' && count <= maxCount) {

            json = Ext.decode(json);
            count++;
        }

        if (typeof (json) == 'object') return json;

        return undefined;
    },
    print: function () {
        $('#divSignHistory').find('table').removeClass('SignTraceDefault');
        TOPCO.getOwnerCt().btnPrint.click();
        $('#divSignHistory').find('table').addClass('SignTraceDefault');
    },//列印表單
    lockRejectForm: function () {
        var isReject = agent.urlParams.tid !== undefined && agent.urlParams.pid !== undefined;
        if (!isReject) return;

        //避免時間差處理兩次
        TOPCO.FnAttachmentsReady = function () {
            TOPCO.showAllAttachDel(false);
        };
        TOPCO.showAllAttachDel(false);

        $('input').attr('disabled', true);
        $('select').attr('disabled', true);
        $('textarea').attr('disabled', true);
        $('button').attr('disabled', true);
        $('div.yz-xform-field-trigger-date').remove();

        $('label').removeAttr('for');
        $('label').removeAttr('id');

        var $extraButtons = $('div.Btns');
        $extraButtons.find('input').removeAttr('disabled');
        $extraButtons.find('select').removeAttr('disabled');
        $extraButtons.find('button').removeAttr('disabled');
        var $actionButtons = $('div.action-buttons');
        $actionButtons.find('input').removeAttr('disabled');
        $actionButtons.find('select').removeAttr('disabled');
        $actionButtons.find('button').removeAttr('disabled');
        $('div[id*="_divComment"]').find('textarea').removeAttr('disabled');
        $('div[id*="divRecedeBack"]').find('select').removeAttr('disabled');
        $('div[id*="divRemind"]').find('input').removeAttr('disabled');

        $('div.FBtn button').removeAttr('disabled');


    },//鎖住表單上所有控件
    clearEmptyItem: function (data, tableName, mustHasValColNames) {
        var items = data.FormData[tableName];

        if (mustHasValColNames === undefined) mustHasValColNames = [];

        for (var i = 0; i < items.length; i++) {
            var item = items[i];
            var keys = Object.keys(item);
            var hasData = true;

            for (var k = 0; k < keys.length; k++) {
                var key = keys[k];

                if (mustHasValColNames.indexOf(key) < 0) continue;

                if (item[key] != '') continue;
                hasData = false;
            }

            if (hasData) continue;
            items.splice(i, 1);
        }
    },//清除明細內必填欄位沒輸入項目
    alert: function (msg, func, icon) {
        if (msg === undefined) return;
        TOPCO.initSwal(function () {
            msg = msg.replaceAll('\n', '<br>');
            Swal.fire({
                icon: icon,
                html: msg,
                confirmButtonText: confirmButtonText
            }).then((result) => {
                if (func === undefined) return;
                func(result.isConfirmed, result);
            });
        });
    },//跳出提示訊息
    confirm: function (msg, func, icon) {
        TOPCO.initSwal(function () {
            Swal.fire({
                icon: icon,
                text: msg,
                showCancelButton: true,
                confirmButtonText: confirmButtonText,
                cancelButtonText: cancelButtonText
            }).then((result) => {
                func(result.isConfirmed, result);
            });
        });
    },
    initSwal(func) {

        if (func === undefined) return;

        if (typeof (Swal) != 'undefined') {
            func();
            return;
        }

        $.getScript('/BPM/YZSoft/forms/scripts/eForm/sweetalert2.min.js', func);

        $('<link/>', {
            rel: 'stylesheet',
            type: 'text/css',
            href: '/BPM/YZSoft/forms/style/eForm/sweetalert2.min.css'
        }).appendTo('head');
    },
    allowFormCopy: function (isAllow) {
        if (isAllow === true) {
            $('body').removeClass('no-select');
            return;
        }
        $('body').addClass('no-select');
    },//禁止/開放頁面選取功能
    allowFormReadFiles: function (isAllow) {
        if (isAllow === true) {
            $('#divFormFileUpload').find('a').addClass('link');
            return;
        }
        $('#divFormFileUpload').find('a').removeClass('link');
    },//禁止/開放附加檔案下載
    allowFormPrint: function (isAllow) {
        if (isAllow === true) {
            $('head').find('[media="print"]').remove();
            $('body').removeAttr('oncontextmenu');
            return;
        }

        $('head').append('<link href="../../style/eForm/NoPrint.css" rel="stylesheet" type="text/css" media="print">');
        $('body').attr('oncontextmenu', 'return false;');
        //oncontextmenu ="return false"
    },//禁止/開放表單列印
    allowFormReadForm: function (isAllow) {

        var $link = $('div#divUsereFormHistory a');

        if (isAllow === true) {

            if (TOPCO.ReadForm === undefined) return;

            for (var i = 0; i < TOPCO.ReadForm.length; i++) {
                var $a = $('a#' + TOPCO.ReadForm[i].id);
                $a.attr('href', TOPCO.ReadForm[i].href);
                $a.attr('target', TOPCO.ReadForm[i].target);
            }
            return;
        }

        TOPCO.ReadForm = [];
        for (var i = 0; i < $link.length; i++) {
            var $a = $($link[i]);
            TOPCO.ReadForm.push({
                id: $a.attr('id'),
                href: $a.attr('href'),
                target: $a.attr('target')
            });
        }
        $link.attr('href', 'javascript:void(0)');
        $link.removeAttr('target');


    },//禁止/開放開啟附加表單
    validateInputSize(data) {
        var invalidated = [];

        for (var t = 0; t < agent.FormTables.length; t++) {
            var table = agent.FormTables[t];
            var tableName = table['TableName'];
            var fValue = data.FormData[tableName];

            if (fValue === undefined) continue;

            for (var c = 0; c < table.Columns.length; c++) {
                var cName = table.Columns[c].ColumnName;
                var cLength = table.Columns[c].Length;

                if (cLength < 0) continue;



                var cValue = fValue[cName];

                if (cValue === undefined || cValue === null || cValue.length <= cLength) continue;

                invalidated.push({ value: cValue, size: cLength, colName: cName });
            }
        }

        if (invalidated.length === 0) return true;

        var text = `${validateInputSizeText}\r\n\r\n`;
        for (var i = 0; i < invalidated.length; i++) {
            text += `${invalidated[i].colName}${hintInputSizeText}(${invalidated[i].size})：${invalidated[i].value}\r\n\r\n`;
        }
        TOPCO.alert(text);
        return false;
    },//驗證送出的資料是否符合資料庫欄位長度
    IsAgent() {
        var result = false;
        var $runningSigns = $('#divSignHistory table.SignTraceDefault tr.Running td.SignCell');
        for (var i = 0; i < $runningSigns.length; i++) {
            var $runningSign = $($runningSigns[i]);

            if ($runningSign.find('.Owner').length < 0) continue;

            result = $runningSign.html().indexOf(YZSoft.LoginUser.DisplayName) == 0;
            break;
        }
        return result;
    },
    toHtmlText(text) {

        if (text === null || text === undefined) return '';

        text = text.replaceAll(' ', '&nbsp;');
        text = text.replaceAll('\r\n', '<br/>');
        text = text.replaceAll('\n', '<br/>');
        text = text.replaceAll('\n\r', '<br/>');
        text = text.replaceAll('\r', '<br/>');
        return text;
    },//轉換字串格式為html
    deleteblock: function (tableName, e) {
        var index = $(e).parent().parent().index();
        var ev = window.event;
        var el = ev.target || ev.srcElement;
        var vp = { x: ev.pageX, y: ev.pageY };
        var g = YZSoft.forms.field.GridBase.hitTestGrid(vp);
        var bi = -1;
        if (g)
            bi = YZSoft.forms.field.GridBase.hitTestBlock(g, vp.y);
        if (typeof (e) == "undefined") {
            if (agent.findGridFromTableName('', tableName))
                agent.findGridFromTableName('', tableName).deleteBlocks(bi, 1);
        } else {
            agent.findGridFromTableName(Ext.getDom(e), tableName).deleteBlocks(index - 1, 1);
        }
    },//刪除當前明細行
    resetAutoComplete: function ($table, rowNum) {

        var matchParams = window[$table.attr('id') + '_txt_Text_parameter'];

        if ($table.length === 0) return '';

        var id = $table.attr('id');

        if (matchParams === undefined) return id;

        var cloneParams = Object.assign({}, matchParams);
        var $input = $table.find('#' + cloneParams.InputID);
        var $hidden = $table.find('#' + cloneParams.hiddenInputID);
        var $bpmInput = $table.find('#' + id + '_xtxt_Text');
        var $bpmHidden = $table.find('#' + id + '_xtxt_Value');
        var $span = $table.find('#span_' + cloneParams.InputID);
        var newID = rowNum != undefined ? 'RowNum' + rowNum + id : TOPCO.generateGUID();

        cloneParams.InputID = cloneParams.InputID.replaceAll(id, newID);
        cloneParams.hiddenInputID = cloneParams.hiddenInputID.replaceAll(id, newID);

        $table.attr('id', newID);
        $input.attr('id', cloneParams.InputID);
        $hidden.attr('id', cloneParams.hiddenInputID);
        $bpmInput.attr('id', $bpmInput.attr('id').replaceAll(id, newID));
        $bpmHidden.attr('id', $bpmHidden.attr('id').replaceAll(id, newID));
        $span.attr('id', $span.attr('id').replaceAll(id, newID));

        AutoComplete_Init('AutoComplete_GetDataSource.aspx', cloneParams);

        return newID;
    },//明細自動初始設定
    generateGUID: function () {
        return 'xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx'.replace(/[xy]/g, function (c) {
            const r = Math.random() * 16 | 0;
            const v = c == 'x' ? r : (r & 0x3 | 0x8);
            return v.toString(16);
        });
    },//取得GUID
    log: function (level, msg) {

        msg = YZSoft.LoginUser.Account + ' \r\n ' + location.href + ' \r\n ' + msg;

        var postData = {
            Level: level,
            Message: msg,
        };
        $.ajax({
            type: 'Post',
            url: '../../Handlers/Shared.ashx?method=SendLog',
            async: true,
            data: JSON.stringify(postData),
            success: function () {

            },
            error: function (jqXHR, textStatus, errorThrown) {
                console.log(errorThrown);
            }
        });
    },//傳送LOG紀錄
    clearAutoComplete($acTableObj) {

        var id = $acTableObj.attr('id');
        var $result = $('div#' + id + '.ac_results');
        if ($result.length === 0) return;

        $acTableObj.find('input').val('');
        $result.remove();
        AutoComplete_Init('AutoComplete_GetDataSource.aspx', window[id + '_txt_Text_parameter']);
    },//清空自動完成舊資料來源選項(配合CacheName)
    stepRollBack: function (data) {
        var info = TOPCO.getUrlParams();
        var postData = {
            TaskID: info.tid,
            StepID: info.pid,
        };

        if (postData['TaskID'] == undefined) postData['TaskID'] = data['TaskID'];

        TOPCO.showLoading(true);
        TOPCO.ajax('../../Handlers/Shared.ashx?method=StepRollBack', postData);
        TOPCO.showLoading(false);
    },//將剛發出的流程回朔
    gotoWebGUI: function (url) {
        window.parent.location = url;
    },
    showAllAttachDel: function (isShow, prefixId) {
        var prefixSelector = '';

        if (prefixId !== undefined) prefixSelector = 'div[id*="' + prefixId + '"] ';

        var delSelector = prefixSelector + 'div[uploadid]';
        var $del = $(delSelector).find('span.del.yz-xform-field-notprint');

        if (isShow === true) {
            $del.show();
            return;
        }
        $del.hide();
    },//是否顯示檔案刪除按鈕
    showAttachDel: function (fileId, isShow) {
        var selector = 'div[fileid="' + fileId + '"] span.del.yz-xform-field-notprint';
        var $target = $(selector);

        if (isShow === true) {
            $target.show();
            return;
        }

        $target.hide();
    },//隱藏或顯示指定檔案編號的刪除按鈕
    getBPStation: function () {
        return agent.StepName.split('-')[0].trim();
    },//取得當前關卡編號
    IsNullOrEmpty: function (val) {
        if (val === null || val === undefined) return true;

        if ((val + '').length === 0) return true;

        return false;
    },//判斷是否為無用屬性或空值
    doTransaction: function (handlerName, methodName, data, handFunc) {

        var urlParams = TOPCO.getUrlParams();
        var url = '../../Handlers/' + handlerName + '.ashx?method=' + methodName;

        if (!isNaN(urlParams.tid)) url += '&tid=' + urlParams.tid;
        if (!isNaN(urlParams.pid)) url += '&pid=' + urlParams.pid;

        TOPCO.tempData = data;
        TOPCO.showLoading();
        $.ajax({
            type: 'Post',
            url: url,
            async: false,
            data: JSON.stringify(data['FormData']),
            success: function (result) {
                try {
                    TOPCO.showLoading(false);
                    var data = JSON.parse(result);
                    handFunc(data);
                    return true;
                } catch (e) {
                    TOPCO.log(TOPCO.LogLevel.Information, e.stack);
                    return false;
                }
            },
            error: function (jqXHR, textStatus, errorThrown) {
                TOPCO.showLoading(false);
                return false;
            }
        });
    },//送件前呼叫Handler
    setAutoComplete: function (acId, text, value) {

        if (typeof (TOPCO.SetACQue) === 'undefined') TOPCO.SetACQue = [];
        TOPCO.SetACQue.push({ acId: acId, text: text, value: value });
        $(document).ready(function () {
            if (typeof (TOPCO.SetACQue) === 'undefined') return;
            if (Array.isArray(TOPCO.SetACQue) === false) return;
            if (TOPCO.SetACQue.length === 0) return;

            var data = TOPCO.SetACQue.pop();
            var $target = $('#' + data.acId);
            $target.find('#' + data.acId + '_txt_Text').val(data.text);
            $target.find('#' + data.acId + '_txt_Value').val(data.value);

            $target.find('#' + data.acId + '_xtxt_Text input').val(data.text);
            $target.find('#' + data.acId + '_xtxt_Value input').val(data.value);

        });
    },
    appendFilesFromHisForm: function (data) {
        var formAttaches = $('#divUsereFormHistory').find('#divFormAttach a');
        var attachFiles = data.FormData['APP_EFORM_COMMON'].AttachFiles;

        for (let index = 0; index < formAttaches.length; index++) {
            var $a = $(formAttaches[index]);
            var fileid = $a.data('fileid');
            var from = $a.data('from');

            if (from != 'BPM') fileid = from + '^' + fileid;

            if (attachFiles.indexOf(fileid) === -1) attachFiles += (fileid + ';');
        }
        data.FormData['APP_EFORM_COMMON'].AttachFiles = attachFiles;
    }//將附加表單的附件夾帶至表單附加檔案
};

try {

    TOPCO.initSwal();
    TOPCO.OrigAlert = window.alert;
    alert = function (msg, func, icon) {
        TOPCO.alert(msg, func, icon);
    }

} catch (e) {
    console.log(e);
}

agent.on({
    ready: function () {

        try {
            TOPCO.isExecDatePickerOnChange = true;
            //表單送件時轉址位置設定
            parent.yzfuncbuffer_windowclose = TOPCO.gotoInBox;

            try {
                loadingModalEL = document.getElementById('loadingModal');
                if (loadingModalEL != null) {
                    loadingModal = new bootstrap.Modal(loadingModalEL);
                    loadingModalEL.addEventListener('shown.bs.modal', function (event) {
                        if (TOPCO.isShowLoading === false) loadingModal.hide(loadingModalEL);
                    })
                }
            } catch (e) {

            }

            if (TOPCO.getUrlParams().did !== undefined) {
                $('#uceFormApplyInfoHR_lblFormInstID span').html(TOPCO.getUrlParams().did);
            }

            //有EIP外框
            if (window.parent.parent.location.href != window.parent.location.href) {
                var eipPrint = window.parent.parent.parent.document.getElementById('panelicon');
                if (eipPrint !== null) {
                    eipPrint.style.display = "none";
                }
            }

            TOPCO.FnsReady.forEach(function (f) {
                f();
            });

            if (!isNaN(TOPCO.getUrlParams().tid)) handlerPermission();

            if (/(iPhone|iPad)/i.test(navigator.userAgent)) {
                console.log('is iphone');
            }

            intervalId = window.setInterval(function () {
                var parentBody = window.parent.document.getElementsByTagName('body')[0];
                if (parentBody.className === '') {
                    window.clearInterval(intervalId);
                    return;
                }

                console.log('remove all class');

                var targetDiv = window.parent.document.getElementsByClassName('yz-border-t')[0];
                var body = document.getElementsByTagName('body')[0];
                parentBody.className = '';
                body.className = '';

                if (targetDiv === undefined) {
                    window.clearInterval(intervalId);
                    return;
                }

                targetDiv.className = targetDiv.className.replaceAll('yz-border-t', '');
            }, 10);

        } catch (e) {
            TOPCO.log(TOPCO.LogLevel.Warning, e.stack);
        }

        var executionTimeInSeconds = (new Date() - pageLoadsStartTime) / 1000;
        TOPCO.log(TOPCO.LogLevel.Information, agent.FormTables[2].TableName + ' frontend exec time: ' + executionTimeInSeconds);

        function handlerPermission() {

            var postData = {
                CoCode: YZSoft.LoginUser.CoCode,
                Formid: YZSoft.TOPCO.FORMID,
                Empno: YZSoft.LoginUser.Account,
                Detpno: YZSoft.LoginUser.DeptNo
            };

            if (agent.FormTablesByName.APP_EFORM_COMMON.Rows[0].Cocode !== undefined) postData.AssignFormCoCode = agent.FormTablesByName.APP_EFORM_COMMON.Rows[0].Cocode;
            if (agent.FormTablesByName.APP_EFORM_COMMON.Rows[0].FormInstID !== undefined) postData.AssignFormInstID = agent.FormTablesByName.APP_EFORM_COMMON.Rows[0].FormInstID;

            $.ajax({
                type: 'Post',
                url: '../../Handlers/Shared.ashx?method=GetPermission',
                data: JSON.stringify(postData),
                success: function (result) {
                    try {
                        var data = TOPCO.jsonStringToObj(result);
                        if (data.success !== undefined && !data.success) {
                            alert(data.errorMessage);
                            return;
                        }

                        YZSoft.TOPCO.AllowCopy = data.AllowCopy;
                        YZSoft.TOPCO.AllowPrint = data.AllowPrint;
                        YZSoft.TOPCO.AllowReadFiles = data.AllowReadFiles;
                        YZSoft.TOPCO.AllowReadForm = data.AllowReadForm;

                        if (YZSoft.TOPCO.AllowCopy != 'Y') TOPCO.allowFormCopy();
                        if (YZSoft.TOPCO.AllowReadFiles != 'Y') TOPCO.allowFormReadFiles();
                        if (YZSoft.TOPCO.AllowPrint != 'Y') TOPCO.allowFormPrint();
                        if (YZSoft.TOPCO.AllowReadForm != 'Y') TOPCO.allowFormReadForm();

                        if (TOPCO.IsContractForm === true) {
                            $.getScript('/BPM/YZSoft/forms/scripts/eForm/ExtraFormPermission.js', function () {
                                handleContractForm();
                            });
                        }

                    } catch (e) {
                        return;
                    }
                },
                error: function (jqXHR, textStatus, errorThrown) {
                    return;
                }
            });
        }
    },
    Submit: function (event, action, validationGroup, data, params_data, params) {
        var result = true;

        try {

            var filesInfo = TOPCO.getUploadFiles();
            var notReadyFiles = filesInfo.filter(function (f) { return f.isUploading });
            for (var i = 0; i < notReadyFiles.length; i++) {
                alert(UceFormApply_hintUploadingText + '(' + notReadyFiles[i].filename + ')');
                TOPCO.showLoading(false);
                return false;
            }

            if (TOPCO.FnBeforeSubmit !== undefined) result = TOPCO.FnBeforeSubmit(data, action);

            if (typeof (isAttachOptionFiles) !== 'undefined' && isAttachOptionFiles === true && result === true) {
                TOPCO.appendFilesFromHisForm(data);
            }
            //埋LOG紀錄看附加檔案遺漏問題
            var filedataresult = [];
            for (var i = 0; i < filesInfo.length; i++)
                filedataresult.push(filesInfo[i].fileid + '(' + filesInfo[i].filename + ')');
            TOPCO.log(TOPCO.LogLevel.Information, data.FormData['APP_EFORM_COMMON'].FormInstID + '_' + TOPCO.getBPStation() + '關卡表單送出:' + filedataresult + '[FileID:' + data.FormData['APP_EFORM_COMMON'].AttachFiles + ']');
        } catch (e) {
            TOPCO.log(TOPCO.LogLevel.Warning, e.stack);
            return false;
        }

        TOPCO.showLoading(false);
        return result;
    },
    Save: function (event, data) {
        var result = true;

        if (!(TOPCO.isFromPostSave === true)) return result;

        TOPCO.isFromPostSave = undefined;

        try {

            var filesInfo = TOPCO.getUploadFiles();
            var notReadyFiles = filesInfo.filter(function (f) { return f.isUploading });
            for (var i = 0; i < notReadyFiles.length; i++) {
                alert(UceFormApply_hintUploadingText + '(' + notReadyFiles[i].filename + ')');
                TOPCO.showLoading(false);
                return false;
            }

            if (TOPCO.FnBeforeDraft !== undefined) result = TOPCO.FnBeforeDraft(data);

            if (typeof (isAttachOptionFiles) !== 'undefined' && isAttachOptionFiles === true && result === true) {
                TOPCO.appendFilesFromHisForm(data);
            }

            if (typeof (data.FormData.APP_EFORM_COMMON.IsCosignByAdd) === 'number') data.FormData.APP_EFORM_COMMON.IsCosignByAdd = data.FormData.APP_EFORM_COMMON.IsCosignByAdd === 1;

        } catch (e) {
            TOPCO.log(TOPCO.LogLevel.Warning, e.stack);
            return false;
        }

        TOPCO.showLoading(false);
        return result;
    },
    afterSubmit: function (proc, info) {
        if (info.success != true) TOPCO.showLoading(false);

        var urlParams = TOPCO.getUrlParams();
        var postData = {
            TaskID: info.TaskID,
            StepID: parseInt(urlParams.pid),
            HasReportTo: !$('#Custom_ReportTo_XButton').hasClass('d-none')
        };

        if (postData.HasReportTo === true) TOPCO.ajax('../../Handlers/Shared.ashx?method=SetExtraStepInfo', postData);

        if (TOPCO.FnAfterPost !== undefined && TOPCO.FnAfterPost(info) === false) {
            try {
                TOPCO.stepRollBack(info);
            } catch (e) {
                TOPCO.log(TOPCO.LogLevel.Warning, `送件後異動資料異常，流程回朔失敗(TaskID:${info.TaskID},StepID:${urlParams.pid})`);
                throw e;
            }
            throw new Error('送件後異動資料異常，流程回朔');
        }
    },
    afterSave: function (actioName, result) {
        if (TOPCO.FnAfterSave !== undefined) result = TOPCO.FnAfterSave(actioName, result);
    }
});


$(document).keydown(function (e) {
    var key = e.keyCode;
    var targetName = $(e.target).prop("tagName");

    if (targetName == 'TEXTAREA') return true;//不限制ENTER鎖定

    if (key === 13) return false;

});

$(window).bind('beforeunload', function (e) {
    var eipPrint = window.parent.parent.parent.document.getElementById('panelicon');
    if (eipPrint === null || eipPrint === undefined) return;
    eipPrint.style.removeProperty('display');
});