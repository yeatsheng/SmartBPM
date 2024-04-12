TOPCO.FnsReady.push(function () {
    $UceFormComment_txtComment.on('change', function (e) {
        var doms = window.parent.document.getElementsByTagName('textarea');
        if (doms.length > 0) {
            doms[doms.length - 1].value = $(this).val();
        }
    });
});