

Ext.define('Demo.CustomDataBrowserButton.SelectProcessesButton', {
    extend: 'YZSoft.forms.field.CustomBrowserButton',
    datasourceColumns: ['ProcessName'], //用與在設計表單，設置DataMap時，顯示可map資料列
    datasourceParams: ['Path'],
    multiSelect: true,

    onClick: function (e) {
        var me = this;

        //讀取過濾訊息
        //var filters = me.getCurrentFilters();
        //alert(Ext.encode(filters));

        Ext.create('YZSoft.bpm.src.dialogs.SelProcessesDlg', {
            autoShow: true,
            fn: function (data) {
                me.mapvalues = data;
                me.agent.onDataAvailable(me);
            }
        });
    }
});