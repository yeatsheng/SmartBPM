Ext.application({
    name: 'TaskProcess',
    launch: function () {
        Ext.setKeyboardMode(false);
                
        chartPanel = Ext.create('YZSoft.bpm.tasktrace.FlowChart', {
            title: RS.$('All_Trace_FlowChart'),
            TaskID: params.tid
        });

        chartPanel.on({
            single: true,
            afterRender: function () {
                this.openTask(params.tid, {
                    waitMsg: {
                        msg: RS.$('All_Loading'),
                        target: this
                    }
                })
            }
        });

        YZSoft.frame = Ext.create('Ext.container.Viewport', {
            layout: 'card',
            items: [chartPanel]
        });
               
    }
});