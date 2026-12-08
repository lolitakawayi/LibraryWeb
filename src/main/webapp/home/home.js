$(function () {
    var username = sessionStorage.getItem('username');
    if (username) {
        $('.hint').text('欢迎您，' + username + ' · 双福图书馆正在建设中');
    }
});