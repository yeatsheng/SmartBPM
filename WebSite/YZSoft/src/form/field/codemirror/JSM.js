
Ext.Loader.loadScriptsSync([
    YZSoft.$url('YZSoft/src/form/field/codemirror/source/lib/codemirror.css'),
    YZSoft.$url('YZSoft/src/form/field/codemirror/source/lib/codemirror.js'),
    YZSoft.$url('YZSoft/src/form/field/codemirror/source/addon/edit/matchbrackets.js'),
    YZSoft.$url('YZSoft/src/form/field/codemirror/source/addon/comment/continuecomment.js'),
    YZSoft.$url('YZSoft/src/form/field/codemirror/source/addon/comment/comment.js'),
    YZSoft.$url('YZSoft/src/form/field/codemirror/source/mode/javascript/javascript.js')
]);

Ext.define('YZSoft.src.form.field.codemirror.JSM', {
    extend: 'YZSoft.src.form.field.codemirror.Abstract',
    requires: [
        'YZSoft.src.ast.JSM.Parser'
    ],
    codeMirror: {
        lineNumbers: true,
        mode: {
            name: 'javascript',
            json: true
        },
        matchBrackets: true,
        continueComments: 'Enter',
        indentUnit: 4
    },

    initComponent: function () {
        var me = this;

        me.callParent(arguments);

        me.on({
            scope: me,
            mapdrop: 'onMapDrop'
        });
    },

    onMapDrop: function (fromTree, fromRecord, toTree, toRecord) {
        var me = this,
            js = me.getValue(),
            from = fromRecord.getTypeDescriptsPath(),
            to = toRecord.getTypeDescriptsPath(),
            writer;

        YZSoft.src.ast.JSM.Parser.parse(js, function (ast) {
            writer = Ext.create('YZSoft.src.ast.JSM.JsonMappingWrite', {
                js: js,
                ast: ast,
                rootNode: toTree.getRootNode()
            });

            writer.addMap(from, to, function (newcode) {
                me.setValue(newcode);
                me.fireEvent('mapdropprocessed');
            });
        });
    },

    deleteProperty: function (path) {
        var me = this,
            js = me.getValue(),
            writer;

        YZSoft.src.ast.JSM.Parser.parse(js, function (ast) {
            writer = Ext.create('YZSoft.src.ast.JSM.JsonMappingWrite', {
                js: js,
                ast: ast
            });

            writer.deleteProperty(path, function (newcode) {
                me.setValue(newcode);
            });
        });
    }
});