package com.example.demo.controller;

import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;

import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import com.example.demo.entity.User;
import com.example.demo.model.UserModel;
import com.example.demo.service.UserService;

@Controller
public class AuthController {

    @Autowired
    UserService userService;

    // --- XỬ LÝ ĐĂNG NHẬP ---
    @GetMapping("/login")
    public String loginPage(HttpServletRequest req, HttpSession session, ModelMap model) {
        // Kiểm tra session
        if (session.getAttribute("account") != null) {
            return "redirect:/waiting";
        }

        // Kiểm tra Cookie 
        Cookie[] cookies = req.getCookies();
        if (cookies != null) {
            for (Cookie cookie : cookies) {
                if (cookie.getName().equals("email")) {
                    session.setAttribute("email", cookie.getValue());
                    return "redirect:/waiting";
                }
            }
        }
        return "views/login"; // Trả về login.jsp
    }

    @PostMapping("/login")
    public String loginProcess(HttpSession session, ModelMap model,
                               @RequestParam("email") String email,
                               @RequestParam("password") String password) {
        
        if (email.isEmpty() || password.isEmpty()) {
            model.addAttribute("alert", "Tài khoản hoặc mật khẩu không được rỗng");
            return "views/login";
        }

        User user = userService.login(email, password);
        if (user != null) {
            session.setAttribute("account", user);
            return "redirect:/waiting";
        } else {
            model.addAttribute("alert", "Tài khoản hoặc mật khẩu không đúng");
            return "views/login";
        }
    }

    // XỬ LÝ ĐIỀU HƯỚNG (WAITING)
    @GetMapping("/waiting")
    public String waiting(HttpSession session) {
        User user = (User) session.getAttribute("account");
        if (user != null) {
            session.setAttribute("email", user.getEmail());
            if (user.is_admin()) {
                return "redirect:/admin/home";
            } else {
                return "redirect:/home"; 
            }
        }
        return "redirect:/login";
    }

    // --- XỬ LÝ ĐĂNG KÝ ---
    @GetMapping("/register")
    public String registerPage(ModelMap model) {
        model.addAttribute("user", new UserModel()); 
        return "views/register";
    }

    @PostMapping("/register")
    public String registerProcess(ModelMap model,
                                  @Valid @ModelAttribute("user") UserModel userModel,
                                  BindingResult result) {
        
    	if (result.hasErrors()) {
            return "views/register"; // Quay lại trang đăng ký để hiện lỗi
        }
    	
        if (userService.existsByEmail(userModel.getEmail())) {
            model.addAttribute("alert", "Email đã tồn tại!");
            return "views/register";
        }
        
        User entity = new User();
        BeanUtils.copyProperties(userModel, entity);
        
        
        boolean isSuccess = userService.Register(entity);
        if (isSuccess) {
            return "redirect:/login";
        } else {
            model.addAttribute("alert", "System error!");
            return "views/register";
        }
    }

    // --- XỬ LÝ ĐĂNG XUẤT ---
    @GetMapping("/logout")
    public String logout(HttpSession session, HttpServletResponse resp) {
        if (session != null) {
            session.invalidate();
        }
        // Xóa Cookie
        Cookie cookie = new Cookie("email", "");
        cookie.setMaxAge(0);
        resp.addCookie(cookie);
        return "redirect:/login";
    }
}