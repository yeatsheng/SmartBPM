function UceFormFileUploadInit(ctlID, IsShowUploader, IsShowUploadTime, BindTable, BindColumn, AfterReady) {
    if (TOPCO.ShowUploaderInfo === undefined) TOPCO.ShowUploaderInfo = {};
    if (TOPCO.AfterReady === undefined) TOPCO.AfterReady = {};
    TOPCO.HandlerUploadDelBtn = {};

    TOPCO.HandlerUploadDelBtn[ctlID] = function (files, target) {
        if (TOPCO.FnAttachmentsReady !== undefined) TOPCO.FnAttachmentsReady(files, target);
    };

    TOPCO.ShowUploaderInfo[ctlID] = function (files, target) {
        var isShowUploader = IsShowUploader.toLowerCase() == true.toString();
        var isShowUploadTime = IsShowUploadTime.toLowerCase() == true.toString();

        if (files === undefined || files.length === 0) return;
        if (isShowUploader === false && isShowUploadTime === false) return;

        var tid = TOPCO.getUrlParams().tid;

        if (isNaN(tid)) return;

        var postData = {
            taskid: tid,
            bindTable: BindTable,
            bindColumn: BindColumn
        };
        $.ajax({
            type: 'Post',
            url: '../../Handlers/Shared.ashx?method=AttachFileInfo',
            async: true,
            data: JSON.stringify(postData),
            success: function (result) {
                try {
                    var data = TOPCO.jsonStringToObj(result);
                    if (data.success !== undefined && !data.success) {
                        alert(data.errorMessage);
                        return;
                    }
                    
                    for (var i = 0; i < data.length; i++) {
                        var info = data[i];
                        var $target = $('div[fileid="' + info.FileID + '"] a span.size');

                        if (isShowUploadTime === true) $target.after(' <small class="lastUpdate">' + info.LastUpdate + '</small>');
                        if (isShowUploader === true) $target.after(' <span class="uploader"><i class="fa fa-user"></i> ' + info.OwnerName + '</span>');
                    }
                    //埋LOG紀錄看附加檔案遺漏問題
                    var filedataresult = [];
                    for (var i = 0; i < files.length; i++)
                        filedataresult.push(files[i].fileid + '(' + files[i].name + ')');
                    TOPCO.log(TOPCO.LogLevel.Information, $('[id*="lblFormInstID"] span').text() + '_' + TOPCO.getBPStation() + '關卡表單載入:' + filedataresult + '[FileID:' + data[0].AttachFiles + ']');
                } catch (e) {
                    return;
                }
            },
            error: function (jqXHR, textStatus, errorThrown) {
                returnData = null;
                return;
            }
        });
    };

    if (typeof (AfterReady) === 'function') TOPCO.AfterReady[ctlID] = window[AfterReady];
}