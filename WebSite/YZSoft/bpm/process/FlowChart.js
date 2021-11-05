/*
config
    processName
    processVersion

    tbar
*/

Ext.define('YZSoft.bpm.process.FlowChart', {
    extend: 'Ext.panel.Panel',
    title: RS.$('All_ProcessChart'),
    border: false,
    scrollable: true,
    containerConfig: {},
    constructor: function (config) {
        var me = this,
            data = config && config.data,
            memberfullname = data && data.Header && data.Header.OwnerMemberFullName;

        //代填
        if (data && data.Header && data.Header.delagationPost && memberfullname) {
            YZSoft.Ajax.request({
                async: false,
                url: YZSoft.$url('YZSoft.Services.REST/BPM/Org.ashx'),
                params: {
                    method: 'GetPositionsFromFullName',
                    memberfullname: memberfullname
                },
                success: function (action) {
                    me.positions = action.result;
                }
            });
        }
        else {
            YZSoft.Ajax.request({
                async: false,
                url: YZSoft.$url('YZSoft.Services.REST/BPM/Org.ashx'),
                params: {
                    method: 'GetUserPositions'
                },
                success: function (action) {
                    me.positions = action.result;
                }
            });
        }

        var pos = me.positions;

        memberfullname = memberfullname || (pos[0] && pos[0].value);
        var defpos = Ext.Array.findBy(pos, function (item) {
            return String.Equ(item.value, memberfullname);
        });
        defpos = defpos || {};
        me.defpos = defpos;

        me.drawContainer = Ext.create('YZSoft.bpm.src.flowchart.ProcessContainer', Ext.apply({
        }, config.containerConfig, me.containerConfig));

        me.drawContainer.on({
            processLoaded: function (process, nodes, links) {
                var bbox1 = me.drawContainer.getSurface('shape').getBBox(nodes, false),
                    bbox2 = me.drawContainer.getSurface('link').getBBox(links, false),
                    minWidth = Math.max(bbox1.x + bbox1.width + 100, bbox2.x + bbox2.width + 100),
                    minHeight = Math.max(bbox1.y + bbox1.height + 80, bbox2.y + bbox2.height + 40);

                me.drawContainer.setMinWidth(minWidth);
                me.drawContainer.setMinHeight(minHeight);
                me.scrollContainer.updateLayout(false, true);
            }
        });

        me.scrollContainer = Ext.create('Ext.container.Container', {
            layout: 'fit',
            scrollable: true,
            items: [me.drawContainer]
        });

        me.labPosition = Ext.create('Ext.toolbar.TextItem', {
            text: defpos.name
        });

        var menus = [];
        Ext.each(pos, function (positm) {
            menus.push({
                iconCls: 'yz-glyph yz-glyph-e629',
                text: positm.shortName,
                pos: positm,
                handler: function (item) {
                    me.defpos = this.pos;
                    me.openProcess(config.processName, config.processVersion, config);
                    me.labPosition.setText(this.pos.name);
                }
            });
        });

        me.btnSelPosition = Ext.create('Ext.button.Button', {
            iconCls: 'yz-glyph yz-glyph-e629',
            text: RS.$('All_ChangePosition'),
            disabled: pos.length == 0,
            menu: {
                items: menus
            }
        });

        var cfg = {
            layout: 'fit',
            tbar: [me.labPosition, '->', me.btnSelPosition],//流程圖新增流程預示 
            items: [me.scrollContainer]
        };

        Ext.apply(cfg, config);
        me.callParent([cfg]);
    },

    openProcess: function (processName, version, config) {
        var me = this;

        YZSoft.Ajax.request(Ext.apply({
            url: YZSoft.$url('YZSoft.Services.REST/BPM/FlowChart.ashx'),
            params: {
                Method: 'GetProcessTraceInfo',
                processName: processName,
                version: version,
                owner: me.defpos.value
            },
            success: function (action) {
                var rv = action.result;

                me.drawContainer.loadProcess(rv.Process);
                me.drawContainer.applyTaskInfo(rv.Steps);

                me.steps = rv.Steps;
            }
        }, config));

        /*
        YZSoft.Ajax.request(Ext.apply({
            method: 'GET',
            url: YZSoft.$url('YZSoft.Services.REST/BPM/FlowChart.ashx'),
            params: {
                method: 'GetProcessDefine',
                processName: processName,
                version: version
            },
            success: function (action) {
                me.drawContainer.loadProcess(action.result);
            }
        },config));
        */
    },

    getVersionDisplayString: function (processVersion) {
        return Ext.String.format('{0} - {1}', RS.$('All_Version'), processVersion);
    }
});