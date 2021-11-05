/*
reportName
reportDefine
*/

Ext.define('YZSoft.report.testing.Dialog', {
    extend: 'Ext.window.Window',
    modal: true,
    scrollable: false,
    bodyPadding: 0, //重要，否則第二次顯示右側會出現空白
    minWidth: 800,

    constructor: function (config) {
        var me = this,
            reportDefine = config.reportDefine,
            cfg;

        me.reportPanel = Ext.create('YZSoft.report.testing.ReportPanel', {
            bodyPadding: 10,
            reportDefine: reportDefine
        });

        cfg = {
            layout: 'fit',
            items: [me.reportPanel]
        };

        Ext.apply(cfg, config);
        me.callParent([cfg]);
    }
});