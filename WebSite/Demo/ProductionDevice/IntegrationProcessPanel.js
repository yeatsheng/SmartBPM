
Ext.define('Demo.ProductionDevice.IntegrationProcessPanel', {
    extend: 'Ext.panel.Panel',
    requires: [
        'YZSoft.bpm.src.ux.FormManager',
        'YZSoft.src.ux.RecordSecurityManager'
    ],
    title: '設備檔案訊息',
    layout: 'fit',
    dlgCfg: {
        dlgModel: 'Dialog', //Tab,Window,Dialog
        width: 700,
        height: 650
    },

    constructor: function (config) {
        var me = this,
            cfg;

        //除錯時顯示模組的權限
        //alert(Ext.encode(config.perm));
        me.store = Ext.create('Ext.data.JsonStore', {
            remoteSort: true,
            pageSize: YZSoft.EnvSetting.pageSize.defaultSize,
            model: 'Ext.data.Model',
            sorters: {
                property: 'id', direction: 'ASC'
            },
            proxy: {
                type: 'ajax',
                url: YZSoft.$url(me, 'Services.ashx'),
                extraParams: {
                    method: 'GetData'
                },
                reader: {
                    rootProperty: 'children'
                }
            }
        });

        me.grid = Ext.create('Ext.grid.Panel', {
            cls: 'yz-border-t',
            store: me.store,
            selModel: {
                selType: 'checkboxmodel',
                mode: 'MULTI'
            },
            columns: {
                defaults: {
                },
                items: [
                    { header: '編號', dataIndex: 'id', width: 30, hidden: true },
                    { header: '設備編號', dataIndex: 'Number', width: 100, align: 'left', sortable: true },
                    { header: '設備名稱', dataIndex: 'Name', width: 150, align: 'left', sortable: true },
                    { header: '設備類別', dataIndex: 'Type', width: 100, align: 'left', sortable: true },
                    { header: '型號', dataIndex: 'Model', width: 100, align: 'left', hidden: true },
                    { header: '規格', dataIndex: 'Standard', flex: 1, align: 'left', sortable: true },
                    { header: '原值', dataIndex: 'Price', width: 100, align: 'left', sortable: true },
                    { header: 'KW', dataIndex: 'Power', width: 50, align: 'left', sortable: true },
                    { header: '廠商名稱', dataIndex: 'Manufacture', width: 150, align: 'left', hidden: true },
                    { header: '供應商', dataIndex: 'Provider', width: 150, align: 'left', hidden: true },
                    { header: '所屬系統', dataIndex: 'SystemName', width: 100, align: 'left', sortable: true },
                    { header: '設齡', dataIndex: 'IntendAge', width: 50, align: 'left', sortable: true },
                    { header: '安裝地點', dataIndex: 'Location', width: 100, align: 'left', hidden: true },
                    { header: '狀態', dataIndex: 'Status', width: 100, align: 'left', sortable: true }
                ]
            },
            bbar: Ext.create('Ext.toolbar.Paging', {
                store: me.store,
                displayInfo: true
            }),
            listeners: {
                rowdblclick: function (grid, record, tr, rowIndex, e, eOpts) {
                    me.read(record);
                }
            }
        });

        me.btnNew = Ext.create('Ext.button.Button', {
            text: '新增',
            glyph: 0xe61d,
            disabled: !config.perm['New'],
            handler: function () {
                me.addNew();
            }
        });

        me.btnEdit = Ext.create('YZSoft.src.button.Button', {
            text: '編輯',
            glyph: 0xe61c,
            perm: 'Edit',
            updateStatus: function () {
                this.setDisabled(!YZSoft.UIHelper.IsOptEnable(null, me.grid, this.perm, 1, 1));
            },
            handler: function () {
                var sm = me.grid.getSelectionModel(),
                    recs = sm.getSelection() || [];

                if (recs.length != 1)
                    return;

                me.edit(recs[0]);
            }
        });

        me.btnDelete = Ext.create('YZSoft.src.button.Button', {
            text: '刪除',
            glyph: 0xe64d,
            perm: 'Delete',
            updateStatus: function () {
                this.setDisabled(!YZSoft.UIHelper.IsOptEnable(null, me.grid, this.perm, 1, -1));
            },
            handler: function () {
                me.deleteSelection();
            }
        });

        me.btnPublic = Ext.create('YZSoft.src.button.Button', {
            iconCls: 'yz-glyph yz-glyph-e60e',
            text: '公開',
            perm: 'Public',
            updateStatus: function () {
                this.setDisabled(!YZSoft.UIHelper.IsOptEnable(null, me.grid, this.perm, 1, -1));
            },
            handler: function () {
                YZSoft.src.ux.RecordSecurityManager.public(me.grid, 'iDemoDevice', 'RecordRead', false, null);
            }
        });

        me.btnAssignPerm = Ext.create('YZSoft.src.button.Button', {
            iconCls: 'yz-glyph yz-glyph-e611',
            text: '修改授權',
            perm: 'AssignPerm',
            updateStatus: function () {
                this.setDisabled(!YZSoft.UIHelper.IsOptEnable(null, me.grid, this.perm, 1, -1));
            },
            handler: function () {
                var recs = me.grid.getSelectionModel().getSelection();

                if (recs.length != 1)
                    return;

                Ext.create('YZSoft.security.RecordAssignPermDlg', {
                    autoShow: true,
                    title: Ext.String.format('修改授權 - {0}', recs[0].data.Number),
                    rsid: me.perm.rsid,
                    table: 'iDemoDevice',
                    datasource: null,
                    key: recs[0].getId(),
                    fn: function (resource) {
                        me.store.reload({
                            loadMask: false
                        });
                    }
                });
            }
        });

        /*---------------新增的代碼 - 定義按鈕 - 開始---------------------------*/
        me.btnStartRepairProcess = Ext.create('YZSoft.src.button.Button', {
            iconCls: 'yz-glyph yz-glyph-e612',
            text: '設備維修登記',
            sm: me.grid.getSelectionModel(),
            updateStatus: function () {
                this.setDisabled(!YZSoft.UIHelper.IsOptEnable(null, me.grid, '', 1, 1));
            },
            handler: function () {
                var recs = me.grid.getSelectionModel().getSelection();

                if (recs.length != 1)
                    return;

                var rec = recs[0];
                YZSoft.bpm.src.ux.FormManager.openPostWindow('設備維修', {         
                    sender: me,
                    title: '設備維修登記 - ' + rec.data.Number,
                    dlgModel: 'Dialog', //Tab,Window,Dialog
                    width: 600,
                    height: 430,
                    params: {
                        id: rec.getId()
                    },
                    listeners: {
                        submit: function (name, result) {
                            //me.store.reload({ loadMask: false });
                        }
                    }
                });
            }
        });
        /*---------------新增的代碼 - 定義按鈕 - 結束---------------------------*/

        me.btnExcelExport = Ext.create('YZSoft.src.button.ExcelExportButton', {
            grid: me.grid,
            templateExcel: YZSoft.$url(me, '設備清單樣板.xls'), //導出樣板，不設置則按預設方式導出
            params: {},
            fileName: '設備清單',
            allowExportAll: true, //可選項，預設使用YZSoft.EnvSetting.Excel.AllowExportAll中的設置，默認值false
            //maxExportPages: 10, //可選項，預設使用YZSoft.EnvSetting.Excel.MaxExportPages中的設置，默認值100
            listeners: {
                beforeload: function (params) {
                    params.ReportDate = new Date()
                }
            }
        });

        me.sts = Ext.create('YZSoft.src.sts', {
            items: [me.btnEdit, me.btnDelete, me.btnPublic, me.btnAssignPerm],
            store: me.store,
            sm: me.grid.getSelectionModel(),
            request: {
                params: {
                    method: 'GetRecordPermision',
                    rsid: 'iDemoDevice' //通常用TableName作為rsid
                }
            }
        });

        cfg = {
            tbar: {
                cls: 'yz-tbar-module',
                items: [
                    me.btnNew,
                    me.btnEdit,
                    me.btnDelete,
                    '|',
                    me.btnPublic,
                    me.btnAssignPerm,
                    '|',
                    me.btnStartRepairProcess,
                    '|',
                    me.btnExcelExport,
                    '->',
                    '查詢條件', {
                    xclass: 'YZSoft.src.form.field.Search',
                    store: me.store,
                    width: 220
                }]
            },
            items: [me.grid]
        };

        Ext.apply(cfg, config);
        me.callParent([cfg]);
    },

    onActivate: function (times) {
        if (times == 0)
            this.store.load($S.loadMask.first);
        else
            this.store.reload($S.loadMask.activate);
    },

    addNew: function () {
        var me = this;

        YZSoft.bpm.src.ux.FormManager.openFormApplication('Demo/ProductionDevice/ProductionDevice', '', 'New', Ext.apply({
            sender: me,
            title: '新增設備',
            listeners: {
                submit: function (action, data) {
                    me.store.reload({
                        loadMask: {
                            msg: '保存已成功',
                            start: 0,
                            stay: 300
                        },
                        callback: function () {
                            var rec = me.store.getById(data.Key);
                            if (rec)
                                me.grid.getSelectionModel().select(rec);
                        }
                    });
                }
            }
        }, me.dlgCfg));
    },

    edit: function (rec) {
        var me = this;

        YZSoft.bpm.src.ux.FormManager.openFormApplication('Demo/ProductionDevice/ProductionDevice', rec.data.id, 'Edit', Ext.apply({
            sender: me,
            title: Ext.String.format('設備屬性 - {0}', rec.data.Name),
            listeners: {
                submit: function (action, data) {
                    me.store.reload({
                        loadMask: {
                            msg: '保存已成功',
                            start: 0,
                            stay: 300
                        }
                    });
                }
            }
        }, me.dlgCfg));
    },

    read: function (rec) {
        var me = this;

        YZSoft.bpm.src.ux.FormManager.openFormApplication('Demo/ProductionDevice/ProductionDevice', rec.data.id, 'Read', Ext.apply({
            sender: me,
            title: Ext.String.format('設備屬性 - {0}', rec.data.Name)
        }, me.dlgCfg));
    },

    deleteSelection: function () {
        var me = this,
            recs = me.grid.getSelectionModel().getSelection(),
            ids = [];

        if (recs.length == 0)
            return;

        Ext.each(recs, function (rec) {
            ids.push(rec.getId());
        });

        Ext.Msg.show({
            title: '刪除確認',
            msg: '您確定要刪除選中項嗎？',
            buttons: Ext.Msg.OKCANCEL,
            defaultButton: 'cancel',
            icon: Ext.MessageBox.INFO,

            fn: function (btn, text) {
                if (btn != 'ok')
                    return;

                YZSoft.Ajax.request({
                    url: YZSoft.$url(me, 'Services.ashx'),
                    method: 'POST',
                    params: {
                        method: 'Delete'
                    },
                    jsonData: ids,
                    waitMsg: {
                        msg: '正在刪除...',
                        target: me.grid
                    },
                    success: function (action) {
                        me.store.reload({
                            loadMask: {
                                msg: Ext.String.format('{0}個對象已刪除！', recs.length),
                                start: 0,
                                stay: 300
                            }
                        });
                    },
                    failure: function (action) {
                        var mbox = Ext.Msg.show({
                            title: '錯誤提示',
                            msg: Ext.util.Format.text(action.result.errorMessage),
                            buttons: Ext.Msg.OK,
                            icon: Ext.MessageBox.WARNING
                        });

                        me.store.reload({ mbox: mbox });
                    }
                });
            }
        });
    }
});