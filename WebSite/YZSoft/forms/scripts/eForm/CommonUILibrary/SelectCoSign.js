
function onChange(target, row, text) {
    var grid = agent.findGridFromTableName('', 'APP_EFORM_COSIGN');
    var index = grid.Blocks.length - 1;

    if (index < 0) {
        grid.appendBlock(0);
        index++;
    }

    if (row === undefined) {
        //重新解析字串重塞
        var sourceText = $(target.currentTarget).val();

        //沒有任何會簽人員，清空BPM控件
        if (sourceText == '') {
            grid.deleteBlocks(0, grid.Blocks.length);
            return false;
        }

        var empnos = getEmpnosFromText(sourceText);
        for (var i = 0; i < grid.Blocks.length;) {

            var block = grid.Blocks[i];

            if (empnos.indexOf(block.Eles[1].getValue()) < 0) {
                grid.deleteBlocks(i, 1);
                continue;
            }

            i++;
        }

        return false;
    }

    //新增資料
    if (grid.Blocks[index].Eles[1].getValue() != '') {
        grid.appendBlock(0);
        index++;
    }

    grid.Blocks[index].Eles[1].setValue(row["EMPNO"]);
    grid.Blocks[index].Eles[2].setValue(row["EMPNAMEC"]);

    return false;
}

function getEmpnosFromText(sourceText) {
    var reg = new RegExp('"(.*)"\((.*)\)');
    var emps = sourceText.split(';');
    var empnos = [];

    emps.forEach(function (emp) {
        var ms = emp.match(reg);

        if (ms == null) return;

        empnos.push(ms[2].replace('(', '').replace(')', ''));//不知道為啥JS正則後沒有濾掉括號
    });
    return empnos;
}

$(document).ready(function (e) {
    agent.on({
        ready: function () {
            var rows = agent.FormTablesByName['APP_EFORM_COSIGN'].Rows;
            var emps = '';
            rows.forEach(function (row) {
                var cosignUser = row['CosignUser'];
                var cosignUserName = row['CosignUserName'];
                if (cosignUser == '') return;
                emps += ('"' + cosignUser + '"(' + cosignUserName + ');');
            });

            $('#tbCoSign textarea').val(emps);
        }
    });
});