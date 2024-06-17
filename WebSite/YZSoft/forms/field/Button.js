
Ext.define('YZSoft.forms.field.Button', {
    extend: 'YZSoft.forms.field.Element',
    onClick: Ext.emptyFn,

    getEleTypeConfig: function () {
        var me = this;

        return {
            DisableExpress: me.getDisableExp(),
            DisableCssClass: me.getAttribute('DisableCssClass'),
            HiddenExpress: me.getHiddenExp()
        };
    },

    onReady: function () {
        var me = this,
            ctrls = me.controls = me.controls || {};

        me.dom.id = Ext.id();
        Ext.apply(ctrls, {
            button: Ext.get(me.dom)
        });

        ctrls.button.on({
            scope: me,
            click: function (e) {
                if (!me.dom) return;
                if (!me.dom.disabled) { //IE10 bug 按鈕disable 還能觸發click事件
                    Ext.defer(function () { //IE10 bug 處理程序中存在錯誤，會導致click事件不斷發送
                        me.onClick(e);
                    }, 1);
                }
            }
        });
    },

    setDisabled: function (disable) {
        var me = this,
            ctrls = me.controls,
            et = me.getEleType(),
            readForm = me.agent.Params.ReadOnly,
            disableCssCls = et.DisableCssClass || me.defauleDisableCls;

        me.dom.disabled = disable;

        if (readForm) {
            me.addCls(disableCssCls);
            return;
        }

        if (disable)
            me.addCls(disableCssCls);
        else
            me.removeCls(disableCssCls);
    }
});