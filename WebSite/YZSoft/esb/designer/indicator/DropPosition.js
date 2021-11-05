
//指示位置
Ext.define('YZSoft.esb.designer.indicator.DropPosition', {
    extend: 'YZSoft.esb.sprites.SpriteAbstract',
    inheritableStatics: {
        def: {
            defaults: {
                fillStyle: 'none',
                lineDash: [7, 3],
                strokeStyle: '#666666',
                lineWidth: 1
            }
        }
    },
    isIndicator: true,
    selectable: false
});
