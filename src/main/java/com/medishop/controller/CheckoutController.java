package com.medishop.controller;

import java.io.File;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
//import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
//import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;
import com.medishop.model.Prescription;

import com.medishop.model.CartItem;
import com.medishop.model.User;
import com.medishop.service.CartService;
import com.medishop.service.PrescriptionService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/user")
public class CheckoutController {

    @Autowired
    private CartService cartService;

//    @Autowired
//    private PrescriptionService prescriptionService;

    @PostMapping("/checkout")
    public String checkout(HttpSession session, Model model) {

        User user = (User) session.getAttribute("loggedInUser");
        if (user == null) return "redirect:/login";

        List<CartItem> cartItems = cartService.getCartItems(user.getUserId());

        if (cartItems.isEmpty()) {
            model.addAttribute("msg", "Your cart is empty");
            return "users/cart";
        }

        // 1️⃣ Check if ANY medicine requires prescription
        boolean prescriptionRequired = false;

        for (CartItem item : cartItems) {
            if (item.getMedicine().isPrescriptionRequired()) {
                prescriptionRequired = true;
                break;
            }
        }

        // 2️⃣ If prescription required → STRICT CHECK
        if (prescriptionRequired) {

            Prescription prescription =
                    prescriptionService.getPrescriptionByUser(user.getUserId());

            // ❌ NO prescription OR NOT approved → STOP HERE
            if (prescription == null) {
                return "redirect:/user/upload-prescription";
            }

            if (!"APPROVED".equalsIgnoreCase(prescription.getStatus())) {
                return "redirect:/user/upload-prescription";
            }
        }

        // ✅ ONLY if everything is OK
        return "users/confirm-order";
    }


    
    @Autowired
    private PrescriptionService prescriptionService;

    // -------------------------
    // SHOW UPLOAD PAGE (GET)
    // -------------------------
    @GetMapping("/upload-prescription")
    public String showUploadPrescription(HttpSession session) {

        User user = (User) session.getAttribute("loggedInUser");
        if (user == null) return "redirect:/login";

        return "users/upload-prescription";
    }

    // -------------------------
    // HANDLE FILE UPLOAD (POST)
    // -------------------------
    @PostMapping("/upload-prescription")
    public String uploadPrescription(
            @RequestParam("file") MultipartFile file,
            HttpSession session) throws Exception {

        User user = (User) session.getAttribute("loggedInUser");
        if (user == null) return "redirect:/login";

        // ✅ absolute safe directory
        String uploadDir = "C:/medishop/uploads/";

        File dir = new File(uploadDir);
        if (!dir.exists()) {
            dir.mkdirs(); // 🔥 create folders
        }

        String filePath = uploadDir + System.currentTimeMillis() + "_" + file.getOriginalFilename();

        file.transferTo(new File(filePath));

        prescriptionService.uploadPrescription(user.getUserId(), filePath);

        return "redirect:/user/cart";
    }

//    @PostMapping("/checkout")
//    @ResponseBody
//    public String testPost() {
//        return "POST WORKING";
//    }

}
