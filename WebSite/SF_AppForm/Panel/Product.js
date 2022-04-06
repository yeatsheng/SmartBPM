
Ext.define('SF_AppForm.Panel.Product', {//**修改處標記**  若有需要新增第二個頁面時需將Custom改名(不然可能會引用到不同頁面上的Code)
    extend: 'Ext.panel.Panel',
    requires: [
        'Ext.data.JsonStore',
        'SF_AppForm.Model.Product',//**修改處標記**  若有需要新增第二個頁面時需將Custom改名(不然可能會引用到不同頁面上的Code)
        'YZSoft.src.button.Button',
        'Ext.button.Button',
        'Ext.grid.Panel',
        'Ext.toolbar.Paging',
        'YZSoft.src.sts',
        'YZSoft.src.button.PanelExpandButton',
        'YZSoft.bpm.src.ux.FormManager'
    ],

    constructor: function (config) {
        var me = this;

        me.store = Ext.create('Ext.data.JsonStore', {
            remoteSort: true,
            //pageSize: YZSoft.EnvSetting.PageSize.defaultSize,

            pageSize: $S.pageSize.defaultSize,
            model: 'SF_AppForm.Model.Product',//**修改處標記**  若有需要新增第二個頁面時需將Custom改名(不然可能會引用到不同頁面上的Code)
            proxy: {
                type: 'ajax',
                url: YZSoft.$url('SF_AppForm/Ashx/Product.ashx'),
                extraParams: {
                    method: 'GetSQLData',
                    DBName: 'BPMDB',//**修改處標記**  搜尋的資料庫(需先於Web.config設定連接字串)
                    TableName: '示範_產品主檔',//**修改處標記**  搜尋的資料表名稱
                    DefaultOrder: '產品編號',//**修改處標記**  預設的排序欄位
                    SearchType: 'NoSearch'
                },
                reader: {
                    rootProperty: 'children'
                }
            },
            listeners: {
                beforeload: function (store, operation, eOpts) {
                }
            }
        });
        me.grid = Ext.create('Ext.grid.Panel', {
            border: false,
            store: me.store,
            region: 'center',
            sm: me.sm,
            selModel: {
                selType: 'checkboxmodel',
                mode: 'MULTI'
            },

            columns: [
                //**修改處標記**  View的顯示欄位
                { header: "產品編號", dataIndex: '產品編號', width: 100, align: 'center', sortable: true },
                { text: "產品編碼", dataIndex: '產品編碼', width: 100, align: 'center', sortable: true },
                { text: "產品名稱", dataIndex: '產品名稱', width: 100, align: 'center', sortable: true },                
                { text: "初期單價", dataIndex: '初期單價', width: 100, align: 'center', sortable: true },
                { text: "單位", dataIndex: '單位', width: 100, align: 'center', sortable: true },
                { text: "規格", dataIndex: '規格', width: 300, align: 'center', sortable: true },
                { text: "提供廠商", dataIndex: '提供廠商', width: 100, align: 'center', sortable: true },
                { text: "產品類別代號", dataIndex: '產品類別代號', width: 100, align: 'center', sortable: true },
                { text: "最低安全庫存", dataIndex: '最低安全庫存', width: 100, align: 'center', sortable: true },
                { text: "最大庫存上限", dataIndex: '最大庫存上限', width: 100, align: 'center', sortable: true },
                { text: "目前庫存量", dataIndex: '目前庫存量', width: 100, align: 'center', sortable: true }
                //**修改處標記**  
            ],
            bbar: Ext.create('Ext.toolbar.Paging', {
                store: me.store,
                displayInfo: true
            }),
            listeners: {
                itemdblclick: function (grid, record, item, index, e, eOpts) {
debugger;
                    me.Read(record);
                }
            }
        });

        me.btnNew = Ext.create('YZSoft.src.button.Button', {
            iconCls: 'yz-glyph yz-glyph-e627',
            text: "新增",
            handler: function () {
                me.New(); 
            }
        });

        me.btnEdit = Ext.create('YZSoft.src.button.Button', {
            iconCls: 'yz-glyph yz-glyph-e627',
            text: "修改",
            updateStatus: function () {
                var sm = me.grid.getSelectionModel(),
                    recs = sm.getSelection() || [];

                if (recs.length != 1)
                    this.setDisabled(true);
                else
                    this.setDisabled(false);
            },
            handler: function () {
                var sm = me.grid.getSelectionModel(),
                    recs = sm.getSelection() || [];

                if (recs.length != 1)
                    return;

                me.Edit(recs[0]);
            }
        });

        me.btnDel = Ext.create('YZSoft.src.button.Button', {
            iconCls: 'yz-glyph yz-glyph-e627',
            text: "刪除",
            updateStatus: function () {
                var sm = me.grid.getSelectionModel(),
                    recs = sm.getSelection() || [];

                if (recs.length == 0)
                    this.setDisabled(true);
                else
                    this.setDisabled(false);

            },
            handler: function () {

                var sm = me.grid.getSelectionModel(),
                    recs = sm.getSelection() || [];

                if (recs.length == 0)
                    return;

                me.Del(me, recs);
            }
        });        

        me.searchPanel = Ext.create('SF_AppForm.Search.Product', {//**修改處標記**  若有需要新增第二個頁面時需將Custom改名(不然可能會引用到不同頁面上的Code)
            hidden: true,
            region: 'north',
            store: me.store
        });

        me.btnSearch = Ext.create('YZSoft.src.button.PanelExpandButton', {
            text: RS.$('All_Search'),
            expandPanel: me.searchPanel
        });

        me.btnExcelExport = Ext.create('YZSoft.src.button.ExcelExportButton', {
            grid: me.grid,
 	        templateExcel: YZSoft.$url('SF_AppForm/ExcelTemplates/產品.xls'),
            //templateExcel: YZSoft.$url(me, '產品.xls'),//**修改處標記**  範例Excel檔案名稱
            params: {},
            fileName: '產品',//**修改處標記**  Excel檔案名稱
            allowExportAll: true,
            listeners: {
                beforeload: function (params) {
                   
                    params.LoginUserDisplay = YZSoft.LoginUser.DisplayName;
                    params.ReportDate = new Date();
                }
            }
        });

        me.toolBar = Ext.create('Ext.toolbar.Toolbar', {
            items: [
                me.btnNew,
                me.btnEdit,
                me.btnDel,
                me.btnExcelExport,
                '->', me.btnSearch
            ]
        });

        me.sts = Ext.create('YZSoft.src.sts', {
            tbar: me.toolBar,
            store: me.store,
            sm: me.grid.getSelectionModel(),
            request: {
                params: {
                    Method: 'GetProcessingPermision'
                }
            }
        });

        var cfg = {
            closable: true,
            border: false,
            layout: 'border',
            tbar: me.toolBar,
            items: [me.searchPanel, me.grid]
        };

        Ext.apply(cfg, config);
        me.callParent([cfg]);

        me.store.on({
            single: true,
            load: function () {
                YZSoft.src.ux.Push.subscribe({
                    cmp: me,
                    channel: 'worklistChanged',
                    fn: function () {
                        YZSoft.src.ux.Push.on({
                            worklistChanged: 'onWorkListChanged',
                            scope: me
                        });
                    }
                });
                me.on({
                    destroy: function () {
                        YZSoft.src.ux.Push.unsubscribe({
                            cmp: me,
                            channel: 'worklistChanged'
                        });
                    }
                });
            }
        });
    },

    onWorkListChanged:function(){
        this.store.loadPage(1, { loadMask: false });
    },

    onActivate: function (times) {
        if (times == 0)
            this.store.load(YZSoft.EnvSetting.storeFirstLoadMask);
        else
            this.store.reload({ loadMask: false });
    },

    renderSN: function (value, p, record) {
        return Ext.String.format("<a href='#'>{0}</a>", YZSoft.HttpUtility.htmlEncode(value));
    },

    New: function () {
        var me = this;
        YZSoft.bpm.src.ux.FormManager.openFormApplication(/*修改處標記 表單服務路徑*/'應用表單\\產品主檔', '', 'New', Ext.apply({
            sender: me,
            title: '新增產品',//**修改處標記**  
            listeners: {
                submit: function (action, data) {
                    me.store.reload({
                        loadMask: {
                            msg: '保存已成功',
                            delay: 'x'
                        }
                    });
                }
            }
        }, this.dlgCfg));
    },
    Read: function (rec) {
        YZSoft.bpm.src.ux.FormManager.openFormApplication(/*修改處標記 表單服務路徑*/'應用表單\\產品主檔', rec.data.產品編號, 'Read', Ext.apply({
            sender: this,
            title: Ext.String.format('產品主檔 - {0}', rec.data.產品編號)
        }, this.dlgCfg));
    },
    Edit: function (rec) {
        var me = this;
        YZSoft.bpm.src.ux.FormManager.openFormApplication(/*修改處標記 表單服務路徑*/'應用表單\\產品主檔', rec.data.產品編號, 'Edit', Ext.apply({//**修改處標記**  
            sender: me,
            title: '修改產品',//**修改處標記**  
            listeners: {
                submit: function (action, data) {
                    me.store.reload({
                        loadMask: {
                            msg: '保存已成功',
                            delay: 'x'
                        }
                    });
                }
            }
        }, this.dlgCfg));
    },

    Del: function (me, recs) {
        var params = {}; 
        params["Count"] = recs.length;
        params["DBName"] = "BPMDB";//**修改處標記**  搜尋的資料庫(需先於Web.config設定連接字串)
        params["TableName"] = "示範_產品主檔";//**修改處標記**  資料表名稱
        params["Filter"] = "產品編號";//**修改處標記**  條件對應欄位
        for (var i = 0 ;i < recs.length ;i++)
        {
            params["Item" + i] = recs[i].data.產品編號;//**修改處標記**  對應Filter修改recs[i].data.XXX
        }
        YZSoft.Ajax.request({
            url: YZSoft.$url('SF_AppForm/Ashx/DeleteData.ashx'),
            async: false,
            params: params,
            success: function (action) {
                me.store.reload({
                    loadMask: {
                        msg: '刪除成功',
                        delay: 'x'
                    }
                });
            },
            failure: function (action) {
                var json = Ext.decode(action.responseText);
                alert("刪除失敗!\r\n" + json.errorMessage);
            }
        });

    }
});