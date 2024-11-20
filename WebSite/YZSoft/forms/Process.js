Ext.application({
    name: 'TaskProcess',
    launch: function () {
        Ext.setKeyboardMode(false);
        if (params.HasCosignAgent) {
            Ext.Ajax.request({
                url: YZSoft.$url('YZSoft/forms/Handlers/Shared.ashx?method=TransferLoginUser'),
                params: params,
                scope: this,
                sync: true,
                success: function (request) {
                    var result = Ext.decode(request.responseText);
                    params.pid = result.pid;
                    var mainWin = Ext.create('YZSoft.bpm.form.Process', {
                        topmost: true,
                        cls: 'yz-bpmform-topmost',
                        params: params,
                        fireEventExt: function (eventName) {
                            var args = Array.prototype.slice.call(arguments, 1);
                            args.push(true);
                            YZSoft.window.fireEventArgs(eventName, args);
                        },
                        close: function (rv) {
                            this.hide();
                            CloseWindow(rv);
                        }
                    });

                    YZSoft.frame = Ext.create('Ext.container.Viewport', {
                        layout: 'card',
                        items: [mainWin]
                    });
                }
            });
            return;
        }
        var mainWin = Ext.create('YZSoft.bpm.form.Process', {
            topmost: true,
            cls: 'yz-bpmform-topmost',
            params: params,
            fireEventExt: function (eventName) {
                var args = Array.prototype.slice.call(arguments, 1);
                args.push(true);
                YZSoft.window.fireEventArgs(eventName, args);
            },
            close: function (rv) {
                this.hide();
                CloseWindow(rv);
            }
        });
        YZSoft.frame = Ext.create('Ext.container.Viewport', {
            layout: 'card',
            items: [mainWin]
        });
    }
});