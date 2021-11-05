
Ext.syncRequire('YZSoft.src.ux.EmptyText');

Ext.define('YZSoft.src.library.IconView', {
    extend: 'Ext.view.View',
    scrollable: true,
    cls: 'yz-dataview-bpafolder',
    tpl: [
        '<tpl for=".">',
            '<tpl if="$$$isFolder">',
                '<div class="yz-dataview-item yz-dataview-item-block yz-dataview-item-bpafile yz-dataview-item-bpafile-folder">',
                    '<div class="inner">',
                    '</div>',
                    '<div class="txt">',
                        '{name}',
                    '</div>',
                '</div>',
            '</tpl>',
            '<tpl if="$$$isObject">',
                '<div class="yz-dataview-item yz-dataview-item-block yz-dataview-item-bpafile yz-dataview-item-bpafile-file">',
                    '<div class="inner">',
                        '<img class="img" src="{url}">',
                    '</div>',
                    '<div class="txt">',
                        '{name}',
                    '</div>',
                '</div>',
            '</tpl>',
        '</tpl>'
    ],
    overItemCls: 'yz-dataview-item-over',
    selectedItemCls: 'yz-dataview-item-selected',
    itemSelector: '.yz-dataview-item-bpafile',
    txtSelector: '.yz-dataview-item-bpafile .txt',
    emptyText: YZSoft.src.ux.EmptyText.normal.apply({
        text: RS.$('BPA_EmptyText_EmptyFolder')
    }),
    dblClickOpenFolder: true,
    libPanel:null,

    initComponent: function () {
        var me = this;

        me.callParent(arguments);
    }
});
