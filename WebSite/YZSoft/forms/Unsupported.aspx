<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Unsupported.aspx.cs" Inherits="YZSoft_forms_Unsupported" %>

<!DOCTYPE html>

<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title><%= PageLangs.Get("UnsupportedBrowser","瀏覽器已不受支援") %></title>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=0.5">

    <script src="scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="scripts/jquery-3.5.1.min.js"></script>
    <!--icon font-awesome-->
    <link href="style/eForm/icon.css" rel="stylesheet" />
    <link href="style/eForm/fontawesome/all.min.css" rel="stylesheet" />
    <style>
        body {
            margin: 0;
            background: #fdfdfd;
            font-family: Microsoft JhengHei;
        }

        .container {
            margin: 0 17%;
        }

            .container img {
                width: 100%;
            }

        .header_quare {
            background: #eee;
            text-align: right;
        }

        .title_quare {
            float: left;
            margin-top: 5%;
            width: 100%;
        }

            .title_quare .img {
                width: 40%;
                float: left;
            }

            .title_quare .title {
                padding-top: 5%;
                float: left;
                width: 60%;
            }

            .title_quare h1 {
                color: #a6b726;
                font-weight: bold;
                margin-bottom: 0;
                font-size: 40px;
            }

            .title_quare p {
                font-size: 24px;
                color: #444;
                font-weight: bold;
                margin: 5px 0 20px;
            }

            .title_quare span {
                font-size: 18px;
                color: #666;
            }

        .row {
            float: left;
            width: 100%;
        }

            .row .box {
                width: 25%;
                border: 1px solid #ddd;
                background: #eee;
                padding: 1% 3%;
                float: left;
                margin-right: 1%;
            }

                .row .box .b_left {
                    width: 15%;
                    float: left;
                }

                .row .box .b_right {
                    float: left;
                    margin-left: 15px;
                }

            .row a .box:hover {
                border: 1px solid #a6b726;
                background: #faffef;
            }

            .row a .box {
                text-decoration: none;
            }

                .row a .box .b_right h4 {
                    margin: 0;
                }

                .row a .box .b_right span {
                    color: #666;
                }
    </style>
</head>
<body>
    <div class="header_quare">
        <div class="logo-box">
            <img alt="logo" src="<%= LogoURL %>">
        </div>
    </div>
    <div class="container">
        <div class="title_quare">
            <div class="img">
                <img src="images/eForm/11132.png" />
            </div>
            <div class="title">
                <h1><%= PageLangs.Get("UnsupportedBrowser","瀏覽器已不受支援") %></h1>
                <p><%= PageLangs.Get("UnsupportedMemo","為了您的安全，請改使用其他瀏覽器，謝謝") %></p>
            </div>
        </div>
        <div class="row">
            <h3><%= PageLangs.Get("GetLatestBroswer","取得最新版本的瀏覽器") %></h3>
            <a href="https://www.microsoft.com/zh-tw/windows/microsoft-edge" target="_blank">
                <div class="box">
                    <div class="b_left">
                        <img src="images/eForm/Edge.png">
                    </div>
                    <div class="b_right">
                        <h4>Edge</h4>
                        <span>Microsoft</span>
                    </div>
                </div>
            </a>
            <a href="https://www.google.com.tw/chrome/" target="_blank">
                <div class="box">
                    <div class="b_left">
                        <img src="./images/eForm/Chrome.png">
                    </div>
                    <div class="b_right">
                        <h4>Chrome</h4>
                        <span>Google</span>
                    </div>
                </div>
            </a>
            <a href="https://www.mozilla.org/zh-TW/firefox/" target="_blank">
                <div class="box">
                    <div class="b_left">
                        <img src="images/eForm/firefox.png">
                    </div>
                    <div class="b_right">
                        <h4>FireFox</h4>
                        <span>Mozilla</span>
                    </div>
                </div>
            </a>
        </div>
    </div>
    <script>
        $(window).resize(function () {
            var win = $(this).width();
            if (win < 768) { //宽度小于1493时，按1493和窗口实际宽度计算等比
                $("body").css("zoom", win / 768);
            } else {
                $("body").css("zoom", "normal");
            }
        }).trigger('resize');
    </script>
</body>
</html>

