package com.medishop.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.medishop.model.Medicine;
//import com.medishop.model.Product;
import com.medishop.service.MedicineService;
import com.medishop.service.PaymentService;
import com.medishop.model.User;
//import com.medishop.service.ProductService;

import jakarta.servlet.http.HttpSession;

//@Controller
//public class UserController {
//
//    @GetMapping("/user/dashboard")
//    public String userDashboard(HttpSession session, Model model) {
//
//        User user = (User) session.getAttribute("loggedInUser");
//        if (user == null) {
//            return "redirect:/login";
//        }
//
//        model.addAttribute("loggedInUser", user);
//        return "users/dashboard";
//   }
//    @Controller
//    @RequestMapping("/user")
//    public class UserDashboardController {

//        @Autowired
//        private ProductService productService;
//
//        @GetMapping("/dashboard")
//        public String dashboard(
//                @RequestParam(required = false) String keyword,
//                @RequestParam(required = false) String category,
//                Model model) {
//
//            List<Product> products;
//
//            if (keyword != null && !keyword.isEmpty()) {
//                products = productService
//                        .getAllActiveProducts()
//                        .stream()
//                        .filter(p -> p.getName()
//                        .toLowerCase()
//                        .contains(keyword.toLowerCase()))
//                        .toList();
//
//            } else if (category != null && !category.isEmpty()) {
//                products = productService.getProductsByCategory(category);
//
//            } else {
//                products = productService.getAllActiveProducts();
//            }
//            model.addAttribute("categories", productService.getAllCategories());
//
//            model.addAttribute("products", products);
//            return "users/dashboard";
//        }
    	@Controller
    	@RequestMapping("/user")
    	public class UserDashboardController {

    	    @Autowired
    	    private MedicineService medicineService;

    	    @GetMapping("/dashboard")
    	    public String dashboard(
    	            @RequestParam(required = false) String keyword,
    	            @RequestParam(required = false) Integer categoryId,
    	            Model model) {

    	        List<Medicine> medicines;

    	        if (keyword != null && !keyword.isEmpty()) {
    	            medicines = medicineService.getAllMedicines()
    	                    .stream()
    	                    .filter(m -> m.getMedicineName().toLowerCase()
    	                            .contains(keyword.toLowerCase()))
    	                    .toList();
    	        } 
    	        else if (categoryId != null) {
    	            medicines = medicineService.getAllMedicines()
    	                    .stream()
    	                    .filter(m -> m.getCategory().getCategoryId() == categoryId)
    	                    .toList();
    	        } 
    	        else {
    	            medicines = medicineService.getAllMedicines();
    	        }

    	        // ✅ THIS IS THE KEY LINE
    	        model.addAttribute("categories", medicineService.getAllCategories());
    	        model.addAttribute("medicines", medicines);

    	        return "users/dashboard";
    	    }
    	@Autowired
    	private PaymentService paymentService;
    	@PostMapping("/payment/pay")
    	public String makePayment(@RequestParam int orderId,
    	                          @RequestParam String paymentMethod,
    	                          HttpSession session) {

    	    User user = (User) session.getAttribute("loggedInUser");
    	    if (user == null) {
    	        return "redirect:/login";
    	    }

    	    paymentService.initiatePayment(orderId, paymentMethod);

    	    return "redirect:/user/orders";
    	}

       
 }
