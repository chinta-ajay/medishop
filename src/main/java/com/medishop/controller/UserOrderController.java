package com.medishop.controller;



import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
//import org.springframework.ui.Model;
//import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.medishop.model.User;

import com.medishop.service.OrderService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/user")
public class UserOrderController {

	 @Autowired
	    private OrderService orderService;

//	    @GetMapping("/checkout")
//	    public String checkout(HttpSession session) {
//
//	        User user = (User) session.getAttribute("loggedInUser");
//	        if (user == null) {
//	            return "redirect:/login";
//	        }
//
//	        return "users/checkout";
//	    }

//	    @PostMapping("/place-order")
//	    public String placeOrder(HttpSession session, Model model) {
//
//	        User user = (User) session.getAttribute("loggedInUser");
//	        if (user == null) {
//	            return "redirect:/login";
//	        }
//
//	        try {
//	            orderService.placeOrderFromCart(user.getUserId());
//	        } catch (RuntimeException e) {
//	            model.addAttribute("error", e.getMessage());
//	            return "users/cart";
//	        }
//
//	        return "redirect:/user/orders";
//	    }
//	    @PostMapping("/place-order")
//	    public String placeOrder(HttpSession session) {
//
//	        User user = (User) session.getAttribute("loggedInUser");
//	        if (user == null) {
//	            return "redirect:/login";
//	        }
//
//	        orderService.placeOrderFromCart(user.getUserId());
//
//	        return "redirect:/user/orders";
//	    }


	    @PostMapping("/place-order")
	    public String placeOrder(
	            @RequestParam String paymentMethod,
	            HttpSession session,
	            RedirectAttributes ra) {

	        User user = (User) session.getAttribute("loggedInUser");
	        if (user == null) return "redirect:/login";

	        try {
	            orderService.placeOrderFromCart(user.getUserId(), paymentMethod);
	            return "redirect:/user/orders";
	        } catch (RuntimeException e) {
	            ra.addFlashAttribute("error", e.getMessage());
	            return "redirect:/user/cart";
	        }
	    }



	    // -------------------------
	    // VIEW USER ORDERS
	    // -------------------------
	    @GetMapping("/orders")
	    public String viewOrders(HttpSession session, Model model) {

	        User user = (User) session.getAttribute("loggedInUser");
	        if (user == null) return "redirect:/login";

	        model.addAttribute(
	            "orders",
	            orderService.getOrdersByUser(user.getUserId())
	        );

	        return "users/orders";
	    }
}

