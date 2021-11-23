Ext.define('YZSoft.forms.scripts.eform.CustomDataBrowserButton.SelectCoSignBroswer', {
    extend: 'YZSoft.forms.field.AspxBrowserButton',
    dlgConfig: {
        width: 850,
        height: 500
    },
    constructor: function (config) {
        var me = this;
        me.url = YZSoft.$url('YZSoft/Forms/CustomDataBrowser/SelectCoSignBroswer.aspx');
        me.callParent(arguments);
    }
});