/*
config:
folderPath
objectName
*/
Ext.define('YZSoft.connections.WebService.Dlg', {
    extend: 'YZSoft.connections.DlgAbstract',
    title: '新增Web Service連接',
    bodyPadding: 0,
    minHeight: 478,
    default: {
        r: {
            name: null,
            cn: {
                wsdl: 'http://localhost/2020/Demo/MyWebService.asmx',
                service: null,
                port: null,
                location: null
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
            items: [me.tabMain],
            viewModel: {
                formulas: {
                    testdisabled: function (get) {
                        return !get('r.cn.wsdl') || !get('r.cn.service') || !get('r.cn.port') || !get('r.cn.location');
                    },
                    savedisabled: function (get) {
                        return !get('r.name');
                    },
                    filters: function (get) {
                        me.curService = get('r.cn.service');
                        me.storePort.setFilters([
                            function (item) {
                                return !me.curService || item.data.serviceName == me.curService;
                            }
                        ]);
                    }
                }
            },
        };

        Ext.apply(cfg, config);
        me.callParent([cfg]);
    },

    createPageGeneral: function (config) {
        var me = this;

        me.storeService = Ext.create('Ext.data.JsonStore', {
            fields: ['name']
        });

        me.cmbService = Ext.create('Ext.form.field.ComboBox', {
            fieldLabel: '服務',
            store: me.storeService,
            queryMode: 'local',
            displayField: 'name',
            valueField: 'name',
            editable: false,
            forceSelection: true,
            bind: '{r.cn.service}'
        });

        me.storePort = Ext.create('Ext.data.JsonStore', {
            fields: ['name']
        });

        me.cmbPort = Ext.create('Ext.form.field.ComboBox', {
            fieldLabel: '端口',
            store: me.storePort,
            queryMode: 'local',
            displayField: 'name',
            valueField: 'name',
            editable: false,
            forceSelection: true,
            bind: '{r.cn.port}',
            listeners: {
                select: function (combo, record, eOpts) {
                    if (record.data.location)
                        me.getViewModel().set('r.cn.location', record.data.location)
                }
            }
        });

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
                vtype: 'objname'
            }, {
                xtype: 'fieldcontainer',
                fieldLabel: 'Wsdl',
                layout: {
                    type: 'hbox',
                    align:'stretch'
                },
                items: [{
                    xtype: 'textfield',
                    bind: '{r.cn.wsdl}',
                    flex:1
                }, {
                    xtype: 'button',
                    text: '轉到',
                    margin: '0 0 0 3',
                    scope:me,
                    handler: 'onGoCLick'
                }]
            }, me.cmbService, me.cmbPort, {
                xtype: 'textfield',
                fieldLabel: '服務地址',
                bind: '{r.cn.location}'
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
    },

    onGoCLick: function () {
        var me = this,
            value = me.save();

        me.updateOptions(value.cn.wsdl, {
            waitMsg: {
                target: me,
                msg:RS.$('All_Loading')
            },
            fn: function (services, ports) {
                if (services.length) {
                    var defaultServiceName = services[0].name;
                    me.cmbService.setValue(defaultServiceName);

                    var curRecord;
                    me.storePort.each(function (record) {
                        if (record.data.serviceName != defaultServiceName)
                            return;

                        if (!curRecord || record.data.soapVersion > curRecord.data.soapVersion)
                            curRecord = record;
                    });

                    if (curRecord) {
                        me.getViewModel().set('r.cn.port', curRecord.data.name);
                        me.getViewModel().set('r.cn.location', curRecord.data.location);
                    }
                }
            }
        });
    },

    updateOptions: function (wsdl, cfg) {
        var me = this;

        YZSoft.Ajax.request(Ext.apply({
            url: YZSoft.$url('YZSoft.Services.REST/Connections/WebService.ashx'),
            params: {
                method: 'GetServiceDescption',
                wsdl: wsdl
            },
            success: function (action) {
                var services = [],
                    ports = [];

                Ext.each(action.result, function (service) {
                    services.push({
                        name: service.name
                    });

                    Ext.each(service.ports, function (port) {
                        ports.push({
                            serviceName: service.name,
                            name: port.name,
                            soapVersion: port.soapVersion,
                            location: port.location
                        });
                    });
                });

                me.storeService.setData(services);

                me.storePort.setFilters([
                ]);
                me.storePort.setData(ports);
                cfg.fn && cfg.fn(services, ports);
            }
        }, cfg));
    },

    save: function () {
        var me = this,
            rv = me.callParent(),
            rec = me.storePort.findRecord('name', rv.cn.port);

        if (rec)
            rv.cn.soapVersion = rec.data.soapVersion;

        return rv;
    }
});