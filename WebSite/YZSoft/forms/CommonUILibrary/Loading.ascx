<%@ Control Language="C#" AutoEventWireup="true" CodeFile="Loading.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_Loading" %>
<div tabindex="-1" class="modal fade" id="loadingModal" data-bs-backdrop="static" style="z-index: 2000;">
    <div class="modal-dialog modal-fullscreen">
        <div class="modal-content" style="background: #282a3759;align-items: center; justify-content: center; position: fixed; display: flex;">
            <div>
                <img src="../../images/eForm/wait.gif" />
                <p class="loading-text" style="color: #ffffff63; font-size: 14px;"><%= PageLangs.Get("LoadingWait","處理中, 請稍候..") %></p>
            </div>
            <%--<button type="button" class="btn btn-secondary d-none" data-bs-dismiss="modal" id="btnCloseLoading">Close</button>--%>
        </div>
    </div>
</div>
<%--<button type="button" class="btn btn-primary d-none" data-bs-toggle="modal" data-bs-target="#loadingModal" id="btnShowLoading">Show Loading</button>--%>
<script>
    loadingText = "<%= PageLangs.Get("Running","處理中..") %>";
    queryFormError = "<%= PageLangs.Get("QueryError","查詢出錯，麻煩重新再試..") %>";
    loadingWait = "<%= PageLangs.Get("LoadingWait","處理中, 請稍候..") %>";
</script>
