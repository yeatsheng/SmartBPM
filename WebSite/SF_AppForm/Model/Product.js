Ext.define('SF_AppForm.Model.Product', {//**修改處標記**  若有需要新增第二個頁面時需將Custom改名(不然可能會引用到不同頁面上的Code)
    extend: 'Ext.data.Model',
    idProperty: '產品編號',//**修改處標記**  
    fields: [
        //**修改處標記**  撈出的資料欄位
        { name: "產品編號"},
        { name: "產品編碼"},
        { name: "產品名稱"},
        { name: "初期單價"},
        { name: "單位"},
        { name: "規格"},
        { name: "提供廠商"},
        { name: "產品類別代號"},
        { name: "最低安全庫存"},
        { name: "最大庫存上限"},
        { name: "目前庫存量"}
        //**修改處標記**  
    ]
});