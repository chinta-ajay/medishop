package com.medishop.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.medishop.model.User;
import com.medishop.service.AuthService;

import jakarta.servlet.http.HttpSession;
@Controller
public class HomeController {
	
	@Autowired
	private AuthService authService;
	// =====================
    // HOME
    // =====================
	@GetMapping("/")
	public String home() {
	    return "users/index";
	}
	// =====================
    // Register with out data
    // =====================
	
	@GetMapping("/register")
	public String registerPage() {
	    return "users/register";
	}
	
	// =====================
    // Register with data
    // =====================
	
	@PostMapping("/register")
	public String registerUser(User user, Model model) {

	    authService.register(user);

	    // 🔴 IMPORTANT: login page ki redirect
	    return "redirect:/login";
	}
	
	// =====================
    // login  with out data
    // =====================
	@GetMapping("/login")
	public String login() {
	    return "users/login";
	}
	
	// =====================
    // Register with  data
    // =====================
	@PostMapping("/login")
	public String loginUser(@RequestParam String email,
	                        @RequestParam String password,
	                        HttpSession session,
	                        Model model) {

	    User user = authService.login(email, password);

	    if (user == null) {
	        model.addAttribute("error", "Invalid email or password");
	        return "users/login";
	    }

	    // store user in session
	    session.setAttribute("loggedInUser", user);

	    // 🔀 ROLE BASED REDIRECT
	    if ("ADMIN".equals(user.getRole())) {
	        return "redirect:/admin/dashboard";
	    } else {
	        return "redirect:/user/dashboard";
	    }
	}
	@GetMapping("/logout")
	 public String adminLogout(HttpSession session) {

	     session.invalidate();   // 🔥 clears session completely
	     return "redirect:/login";
	 }

}
