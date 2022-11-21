<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Unsupported.aspx.cs" Inherits="YZSoft_forms_Unsupported" %>

<!DOCTYPE html>

<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title><%= PageLangs.Get("UnsupportedBrowser","瀏覽器已不受支援") %></title>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=0.5">

    <link href="style/eForm/bootstrap.min.css" rel="stylesheet">
    <script src="scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="scripts/jquery-3.5.1.min.js"></script>
    <!--icon font-awesome-->
    <link href="style/eForm/icon.css" rel="stylesheet" />
    <link href="style/eForm/fontawesome/all.min.css" rel="stylesheet" />
    <style>
        body {
            vertical-align: middle;
            background: #fdfdfd;
        }

        .container img {
            width: 100%;
        }

        .title_quare {
            margin: 5vh 0;
        }

            .title_quare h1 {
                color: #a6b726;
                font-weight: bold;
            }

            .title_quare p {
                font-size: 22px;
                color: #444;
                font-weight: bold;
            }

            .title_quare span {
                font-size: 15px;
                color: #666;
            }

        .title {
            padding-top: 15vh;
        }

        @media (max-width: 991px) {
            .title {
                padding-top: 3vh;
            }
        }

        .header_quare {
            background: #eee;
            text-align: right;
        }

        .box {
            border: 1px solid #ddd;
            background: #eee;
            padding: 15px 20px;
        }

            .box:hover {
                border: 1px solid #a6b726;
                background: #faffef;
            }

            .box a {
                text-decoration: none;
            }

                .box a h4 {
                    margin-bottom: 0;
                }

                .box a span {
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
            <div class="row">
                <div class="col-md-6 col-sm-12">
                    <img src="images/eForm/11132.png" />
                </div>
                <div class="col-md-6 col-sm-12 title">
                    <h1><%= PageLangs.Get("UnsupportedBrowser","瀏覽器已不受支援") %></h1>
                    <p><%= PageLangs.Get("UnsupportedMemo","為了您的安全，請改使用其他瀏覽器，謝謝") %></p>
                </div>
            </div>
        </div>
        <div class="row">
            <div class="col-12">
                <h5><%= PageLangs.Get("GetLatestBroswer","取得最新版本的瀏覽器") %></h5>
            </div>
            <div class="col-lg-3 col-md-4 col-sm-12">
                <div class="box">
                    <a href="https://www.microsoft.com/zh-tw/windows/microsoft-edge" target="_blank">
                        <div class="row">
                            <div class="col-md-3 col-sm-2 col-2">
                                <img src="images/eForm/Edge.png">
                            </div>
                            <div class="col-md-9 col-sm-10 col-10">
                                <h4>Edge</h4>
                                <span>Microsoft</span>
                            </div>
                        </div>
                    </a>
                </div>
            </div>
            <div class="col-lg-3 col-md-4 col-sm-12">
                <div class="box">
                    <a href="https://www.google.com.tw/chrome/" target="_blank">
                        <div class="row">
                            <div class="col-md-3 col-sm-2 col-2">
                                <img src="./images/eForm/Chrome.png">
                            </div>
                            <div class="col-md-9 col-sm-10 col-10">
                                <h4>Chrome</h4>
                                <span>Google</span>
                            </div>
                        </div>
                    </a>
                </div>
            </div>
            <div class="col-lg-3 col-md-4 col-sm-12">
                <div class="box">
                    <a href="https://www.mozilla.org/zh-TW/firefox/" target="_blank">
                        <div class="row">
                            <div class="col-md-3 col-sm-2 col-2">
                                <img src="images/eForm/firefox.png">
                            </div>
                            <div class="col-md-9 col-sm-10 col-10">
                                <h4>FireFox</h4>
                                <span>Mozilla</span>
                            </div>
                        </div>
                    </a>
                </div>
            </div>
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

