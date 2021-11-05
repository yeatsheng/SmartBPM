/*
config:
folderPath
objectName
*/
Ext.define('YZSoft.connections.SQLServer.Dlg', {
    extend: 'YZSoft.connections.DlgAbstract',
    title: '新增SQL Server資料庫連接',
    bodyPadding: 0,
    minHeight: 478,
    default: {
        r: {
            name: null,
            cn: {
                DataSource: '(local)',
                IntegratedSecurity: false,
                UserID: null,
                Password: null,
                InitialCatalog: null,
                Port: 1433,
                CommandTimeout:30
            }
        }
    },
    viewModel: {
        formulas: {
            testdisabled: function (get) {
                return !get('r.name');
            },
            savedisabled: function (get) {
                return !get('r.name');
            },
            uiddisabled: function (get) {
                return get('r.cn.IntegratedSecurity');
            }
        }
    },

    constructor: function (config) {
        var me = this,
            cfg;

        me.pageGeneral = me.createPageGeneral({
            title: '常規',
            padding: '25 46 5 46'
        });

        me.pageAdvanced = me.createPageAdvanced({
            title: '高級',
            padding: '25 46 5 46'
        });

        me.tabMain = Ext.create('Ext.tab.Panel', {
            tabBar: {
                cls: 'yz-tab-bar-window-main'
            },
            items: [
                me.pageGeneral,
                me.pageAdvanced
            ]
        });

        cfg = {
            layout: 'fit',
            items: [me.tabMain]
        };

        Ext.apply(cfg, config);
        me.callParent([cfg]);
    },

    createPageGeneral: function (config) {
        return Ext.create('Ext.panel.Panel', Ext.apply({
            layout: 'anchor',
            defaults: {
                anchor: '100%',
                msgTarget: 'under'
            },
            items: [{
                xtype: 'textfield',
                fieldLabel: '連接名稱',
                cls: 'yz-field-required',
                defaultfocusfield:true,
                bind: '{r.name}',
                //allowBlank: false,
                vtype: 'objname'
            }, {
                xtype: 'textfield',
                fieldLabel: '服務器名稱',
                bind: '{r.cn.DataSource}'
            }, {
                xtype: 'radiogroup',
                fieldLabel: '身份驗證',
                simpleValue: true,  // set simpleValue to true to enable value binding
                bind: '{r.cn.IntegratedSecurity}',
                vertical: true,
                columns: 1,
                margin: '0 0 6 0',
                items: [
                    { boxLabel: 'Windows', inputValue: true },
                    { boxLabel: 'SQL Server', inputValue: false },
                ]
            }, {
                xtype: 'textfield',
                fieldLabel: '用戶名',
                bind: {
                    value: '{r.cn.UserID}',
                    disabled: '{uiddisabled}'
                },
                margin: '0 0 10 110'
            }, {
                xtype: 'textfield',
                inputType: 'password',
                fieldLabel: '密碼',
                bind: {
                    value: '{r.cn.Password}',
                    disabled: '{uiddisabled}'
                },
                margin: '0 0 12 110'
            }, {
                xtype: 'textfield',
                fieldLabel: '資料庫名稱',
                bind: '{r.cn.InitialCatalog}'
            }]
        }, config));
    },

    createPageAdvanced: function (config) {
        return Ext.create('Ext.panel.Panel', Ext.apply({
            layout: 'anchor',
            defaults: {
                anchor: '100%',
                msgTarget: 'under'
            },
            items: [{
                xtype: 'numberfield',
                fieldLabel: '端口',
                bind: '{r.cn.Port}',
                minValue: 0,
                allowDecimals: false,
                hideTrigger: true
            }, {
                xtype: 'fieldcontainer',
                fieldLabel: RS.$('ExtServer_CommandTimeout'),
                margin: 0,
                layout: 'hbox',
                items: [{
                    xtype: 'numberfield',
                    bind: '{r.cn.CommandTimeout}',
                    width: 80,
                    minValue: -1,
                    allowDecimals: false
                }, {
                    xtype: 'displayfield',
                    value: RS.$('ExtServer_CommandTimeoutUnit'),
                    margin: '0 0 0 6'
                }]
            }]
        }, config));
    }
});