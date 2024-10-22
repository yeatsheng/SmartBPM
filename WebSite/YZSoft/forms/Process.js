Ext.application({
    name: 'TaskProcess',
    launch: function () {
        Ext.setKeyboardMode(false);
        if (params.NeedConfirm) {
            Ext.Msg.confirm("提示", "目前該單由代理人處理，是否轉回？", function (button) {
                if (button == "yes") {
                    Ext.Ajax.request({
                        url: YZSoft.$url('test/Transfer.ashx'),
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
                }
                else {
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
                
            }, this);
        } else {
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
    }
});