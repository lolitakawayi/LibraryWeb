$(function () {
    var $form = $('#loginForm');
    var $username = $('#username');
    var $password = $('#password');
    var $captcha = $('#captcha');
    var $captchaImg = $('#captchaImg');
    var $resultModal = $('#resultModal');
    var $resultIcon = $('#resultIcon');
    var $resultMessage = $('#resultMessage');
    var $closeModal = $('#closeModal');

    function refreshCaptcha() {
        $captchaImg.attr('src', 'captcha?t=' + Date.now());
    }

    function showResult(success, message) {
        $resultIcon.text(success ? '✓' : '✕');
        $resultIcon.attr('class', 'modal-icon ' + (success ? 'success' : 'error'));
        $resultMessage.text(message);
        $resultModal.addClass('show');
    }

    $captchaImg.on('click', refreshCaptcha);

    $closeModal.on('click', function () {
        $resultModal.removeClass('show');
    });

    $resultModal.on('click', function (event) {
        if (event.target === $resultModal[0]) {
            $resultModal.removeClass('show');
        }
    });

    $form.on('submit', function (event) {
        event.preventDefault();

        var name = $username.val().trim();
        var password = $password.val();
        var captcha = $captcha.val().trim();

        if (!name || !password) {
            showResult(false, '请输入用户名和密码');
            return;
        }
        if (!captcha) {
            showResult(false, '请输入验证码');
            return;
        }

        axios.get('login', {
            params: {
                name: name,
                password: password,
                captcha: captcha
            }
        }).then(function (response) {
            var data = response.data;
            if (data.message === 'ok') {
                sessionStorage.setItem('username', name);
                showResult(true, '登录成功，正在跳转...');
                setTimeout(function () {
                    window.location.href = 'home/home.html';
                }, 800);
            } else {
                showResult(false, data.message || '登录失败');
                refreshCaptcha();
                $captcha.val('');
            }
        }).catch(function () {
            showResult(false, '请求失败，请稍后再试');
            refreshCaptcha();
            $captcha.val('');
        });
    });
});