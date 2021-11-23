
Ext.application({
    name: 'SmartBPM',

    launch: function () {
        var me = this;

        //流程執行
//        me.pnl = Ext.create('YZSoft.src.frame.ClassicModule', {
//            dataURL: YZSoft.$url('BPM/EXECUTE.ashx'),
//            activeNode: 'Worklist'
//        });
        
        //組織管理
        //me.pnl = Ext.create('YZSoft.bpm.org.admin.ModulePanel', {
        //});

        //表單管理
        me.pnl = Ext.create('YZSoft.bpm.xformadmin.ModulePanel', {
        });

        Ext.create('Ext.container.Viewport', {
            layout: 'fit',
            items: [me.pnl]
        });
    }
});