package org.example;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.example.login.LoginDAO;
import org.json.JSONObject;

import java.io.IOException;

public class LoginServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setContentType("application/json;charset=UTF-8");

        String name = req.getParameter("name");
        String password = req.getParameter("password");
        String captcha = req.getParameter("captcha");

        JSONObject jsonObject = new JSONObject();

        HttpSession session = req.getSession();
        String sessionCaptcha = (String) session.getAttribute("captcha");

        if (sessionCaptcha == null || captcha == null || !sessionCaptcha.equalsIgnoreCase(captcha)) {
            jsonObject.put("message", "验证码错误");
            resp.getWriter().write(jsonObject.toString());
            return;
        }
        session.removeAttribute("captcha");

        LoginDAO loginDAO = new LoginDAO();
        if (loginDAO.checkLoginServlet(name, password)) {
            session.setAttribute("user", name);
            jsonObject.put("message", "ok");
        } else {
            jsonObject.put("message", "用户名或密码错误");
        }

        resp.getWriter().write(jsonObject.toString());
    }
}