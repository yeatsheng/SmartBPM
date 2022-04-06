
Ext.define('Demo.CustomDataBrowserButton.DemoAspxBrowserButton', {
    extend: 'YZSoft.forms.field.AspxBrowserButton',
    datasourceColumns: ['Product', 'Price', 'Qty'], //用與在設計表單，設置DataMap時，顯示可map資料列
    datasourceParams: ['ProductCode'],
    multiSelect: false,
    dlgConfig: {
        width:320,
        height:200
    },

    constructor: function (config) {
        var me = this;

        me.url = YZSoft.$url(me,'CustomDataBrowser.aspx');
        me.callParent(arguments);
    }
});