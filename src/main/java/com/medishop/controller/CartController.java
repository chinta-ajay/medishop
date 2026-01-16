package com.medishop.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import com.medishop.model.CartItem;
import com.medishop.model.User;
import com.medishop.service.CartService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/user/cart")
public class CartController {

    @Autowired
    private CartService cartService;

    // --------------------
    // VIEW CART
    // --------------------
    @GetMapping
    public String viewCart(HttpSession session, Model model) {

        User user = (User) session.getAttribute("loggedInUser"); // ✅ FIX
        if (user == null) {
            return "redirect:/login";
        }

        List<CartItem> cartItems = cartService.getCartItems(user.getUserId());

        double total = 0;
        for (CartItem item : cartItems) {
            total += item.getMedicine().getPrice() * item.getQuantity();
        }

        model.addAttribute("cartItems", cartItems);
        model.addAttribute("cartTotal", total);

        return "users/cart";
    }

    // --------------------
    // ADD TO CART
    // --------------------
    @GetMapping("/add/{medicineId}")
    public String addToCart(@PathVariable int medicineId,
                            HttpSession session) {

        User user = (User) session.getAttribute("loggedInUser"); // ✅ FIX
        if (user == null) {
            return "redirect:/login";
        }

        cartService.addMedicineToCart(user.getUserId(), medicineId, 1);

        return "redirect:/user/dashboard";
    }

    // --------------------
    // REMOVE ITEM
    // --------------------
    @GetMapping("/remove/{cartItemId}")
    public String removeItem(@PathVariable int cartItemId,
                             HttpSession session) {

        User user = (User) session.getAttribute("loggedInUser"); // ✅ FIX
        if (user == null) {
            return "redirect:/login";
        }

        cartService.removeCartItem(cartItemId);
        return "redirect:/user/cart";
    }
}

