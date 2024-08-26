TOPCO.FnsReady.push(function () {
    var cocode = UceFormHeader['$hidCoCode'].val();

    if (cocode == '') {
        cocode = UceFormHeader['LoginUserCoCode'];
        UceFormHeader['$hidCoCode'].val(cocode);
    }

    YZSoft.LoginUser.CoCode = cocode;

    if (TOPCO.getUrlParams().tid != undefined
        && location.href.indexOf('/apply.aspx') >= 0
        && agent.FormTablesByName.APP_EFORM_COMMON.Rows[0].Folio != UceFormHeader['pureFormName']) {
        UceFormHeader['$hidFolio'].val(UceFormHeader['pureFormName']);
    }

    if (agent.FormTablesByName.APP_EFORM_COMMON !== undefined && agent.FormTablesByName.APP_EFORM_COMMON.Rows[0].FormInstID !== undefined) {
        this.parent.document.title += '(' + agent.FormTablesByName.APP_EFORM_COMMON.Rows[0].FormInstID + ')';
    }

    if (UceFormHeader['$imgLogo'] !== undefined) UceFormHeader['$imgLogo'].attr('src', UceFormHeader['imgSrcSource'] + YZSoft.LoginUser.CoCode + '.gif');
});
function logoOnError(obj) {
    var $img = $(obj);
    TOPCO.log(TOPCO.LogLevel.Information, `logo載入失敗:${$img.attr('src')}`);
    $img.attr('src', '../../images/eform/form_logo_A.gif');
}