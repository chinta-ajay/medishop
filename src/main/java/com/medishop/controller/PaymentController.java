package com.medishop.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.medishop.model.User;
import com.medishop.service.PaymentService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/user")
public class PaymentController {

    @Autowired
    private PaymentService paymentService;

    @PostMapping("/pay")
    public String makePayment(@RequestParam int orderId,
                              @RequestParam String paymentMethod,
                              HttpSession session) {

        User user = (User) session.getAttribute("loggedInUser");
        if (user == null) return "redirect:/login";

        paymentService.initiatePayment(orderId, paymentMethod);

        return "redirect:/user/orders";
    }
}

