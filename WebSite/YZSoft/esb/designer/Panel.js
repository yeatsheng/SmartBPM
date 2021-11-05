
Ext.define('YZSoft.esb.designer.Panel', {
    extend: 'Ext.panel.Panel',
    html: 'aaa',
    bannerHeight: 66,

    constructor: function (config) {
        var me = this,
            config = config || {},
            mode = config.designMode,
            readOnly = config.readOnly,
            sp, cfg;

        me.cmpLogo = Ext.create('Ext.Component', {
            cls: 'yz-logo-circle',
            width: 47,
            height: 47
        });

        me.btnChartColumn = Ext.create('Ext.button.Button', {
            text: RS.$('ReportDesigner_ChartType_Column'),
            glyph: 0xeafb,
            iconAlign: 'top',
            dragContext: {
                ctype: 'chart.column',
                height: 72
            }
        });

        me.btnSave = Ext.create('Ext.button.Button', {
            text: RS.$('All_Save'),
            margin: '0 8 0 8',
            disabled: readOnly,
            handler: function () {
                if (me.designMode == 'new')
                    me.saveNew();
                else
                    me.saveEdit();
            }
        });

        sp = {
            xtype: 'tbseparator',
            cls: 'yz-sp-reportdesigner-tbar'
        };

        me.titlebar = Ext.create('Ext.container.Container', {
            region: 'north',
            height: me.bannerHeight,
            cls: 'yz-border-b',
            style: 'background-color:#fcfcfc;',
            padding: '0 10 0 0',
            layout: {
                type: 'hbox',
                align: 'middle'
            },
            items: [{
                xtype: 'container',
                cls: 'yz-border-r',
                height: '100%',
                width: 68,
                layout: {
                    type: 'hbox',
                    align: 'middle',
                    pack: 'center'
                },
                items: [
                    me.cmpLogo
                ]
            }, {
                xtype: 'container',
                layout: {
                    type: 'hbox',
                    align: 'center'
                },
                padding: '0 10',
                defaults: {
                    cls: 'yz-btn-report-chart'
                },
                items: [
                    me.btnChartColumn
                ]
            }, {
                xtype: 'tbfill'
            }, me.btnSave]
        });

        me.spriteBar = Ext.create('YZSoft.esb.designer.toolbar.SpriteBar', {
            region: 'west',
            width: 180,
            split: {
                size: 5,
                collapseOnDblClick: false,
                collapsible: true
            },
            listeners: {
                dragSprite: function (e, sprite) {
                    me.drawContainer.designPlugin.beginDragDropNewSprite(e, sprite, me.spriteBar, { right: 5 });
                }
            }
        });

        me.drawContainer = Ext.create('YZSoft.esb.designer.DrawContainer', {
            minWidth: 500,
            minHeight: 180
        });

        me.pnlDesignContainer = Ext.create('Ext.container.Container', {
            region: 'north',
            height: 200,
            split: {
                size: 5
            },
            layout: 'fit',
            scrollable: false,
            items: [me.drawContainer]
        });

        me.pnlProperty = Ext.create('YZSoft.esb.designer.property.Panel', {
            region: 'center',
            style: 'background-color:#fff;'
        });

        cfg = {
            layout: 'border',
            items: [
                me.titlebar,
                me.spriteBar,
                {
                    xtype: 'container',
                    region:'center',
                    layout: 'border',
                    items: [
                        me.pnlDesignContainer,
                        me.pnlProperty
                    ]
                }
            ]
        }

        Ext.apply(cfg, config);
        me.callParent([cfg]);

        me.pnlProperty.relayEvents(me.drawContainer, ['selectionchange']);
    }
});