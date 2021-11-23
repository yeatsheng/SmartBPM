Ext.define('Demo.CustomDataBrowserButton.Exercise', {
    extend: 'YZSoft.forms.field.AspxBrowserButton',
    //用與在設計表單，設置DataMap時，顯示可map資料列 
    datasourceColumns: ['Account','DisplayName','HRID'], 
    datasourceParams: ['UserAccs'],
    multiSelect: true,
    dlgConfig: {
        width:850,
        height:300
    },
    constructor: function (config) {
        var me = this;

        me.url = YZSoft.$url('YZSoft/Forms/XForm/教育訓練/自訂義開窗頁面一.aspx');
        me.callParent(arguments);

       

    }
});