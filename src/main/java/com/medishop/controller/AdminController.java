package com.medishop.controller;

//import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.medishop.model.Medicine;
import com.medishop.model.User;
import com.medishop.service.AdminDashboardService;
import com.medishop.service.MedicineService;
import com.medishop.service.PaymentService;
//import com.medishop.service.UserService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/admin")
public class AdminController {

    @Autowired
    private MedicineService medicineService;

    // =====================
    // ADMIN DASHBOARD
    // =====================
    @Autowired
    private AdminDashboardService dashboardService;

    @GetMapping("/dashboard")
    public String adminDashboard(HttpSession session, Model model) {

        User admin = (User) session.getAttribute("loggedInUser");
        if (admin == null || !"ADMIN".equals(admin.getRole())) {
            return "redirect:/login";
        }

        model.addAttribute("totalUsers", dashboardService.getTotalUsers());
        model.addAttribute("totalOrders", dashboardService.getTotalOrders());
        model.addAttribute("totalRevenue", dashboardService.getTotalRevenue());
        
        return "admin/dashboard";
    }

    // =====================
    // SHOW ADD MEDICINE PAGE
    // =====================
    @GetMapping("/medicine/add")
    public String showAddMedicinePage(Model model, HttpSession session) {

        User user = (User) session.getAttribute("loggedInUser");
        if (user == null || !"ADMIN".equals(user.getRole())) {
            return "redirect:/login";
        }

        model.addAttribute("medicine", new Medicine());
        model.addAttribute("categories", medicineService.getAllCategories());

        return "admin/add-medicine";
    }

    // =====================
    // SAVE MEDICINE
    // =====================
    @PostMapping("/medicine/add")
    public String saveMedicine(
            @ModelAttribute Medicine medicine,
            @RequestParam int categoryId,
            HttpSession session) {

        User user = (User) session.getAttribute("loggedInUser");
        if (user == null || !"ADMIN".equals(user.getRole())) {
            return "redirect:/login";
        }

        medicineService.addMedicine(medicine, categoryId);
        return "redirect:/admin/medicine/list";
    }

    // =====================
    // LIST MEDICINES
    // =====================
    @GetMapping("/medicine/list")
    public String listMedicines(Model model, HttpSession session) {

        User user = (User) session.getAttribute("loggedInUser");
        if (user == null || !"ADMIN".equals(user.getRole())) {
            return "redirect:/login";
        }

        model.addAttribute("medicines", medicineService.getAllMedicines());
        return "admin/medicine-list";
    }


    // =====================
    // DELETE MEDICINE
    // =====================
    @GetMapping("/medicine/delete/{id}")
    public String deleteMedicine(@PathVariable int id, HttpSession session) {

        User user = (User) session.getAttribute("loggedInUser");
        if (user == null || !"ADMIN".equals(user.getRole())) {
            return "redirect:/login";
        }

        medicineService.deleteMedicineById(id);
        return "redirect:/admin/medicine/list";
    }
    
 // =====================
 // SHOW EDIT MEDICINE PAGE
 // =====================
 @GetMapping("/medicine/edit/{id}")
 public String editMedicinePage(@PathVariable int id,
                                Model model,
                                HttpSession session) {

     User user = (User) session.getAttribute("loggedInUser");
     if (user == null || !"ADMIN".equals(user.getRole())) {
         return "redirect:/login";
     }

     model.addAttribute("medicine", medicineService.getMedicineById(id));
     model.addAttribute("categories", medicineService.getAllCategories());

     return "admin/edit-medicine";
 }

 // =====================
 // UPDATE MEDICINE
 // =====================
 @PostMapping("/medicine/edit")
 public String updateMedicine(@ModelAttribute Medicine medicine,
                              @RequestParam int categoryId,
                              HttpSession session) {

     User user = (User) session.getAttribute("loggedInUser");
     if (user == null || !"ADMIN".equals(user.getRole())) {
         return "redirect:/login";
     }

     medicineService.updateMedicine(medicine, categoryId);
     return "redirect:/admin/medicine/list";
 }
 
// 
// @Autowired
// private UserService userService;

// @GetMapping("/users")
// public String viewAllUsers(HttpSession session, Model model) {
//
//     User admin = (User) session.getAttribute("loggedInUser");
//     if (admin == null || !"ADMIN".equals(admin.getRole())) {
//         return "redirect:/login";
//     }
//
//     model.addAttribute("users", userService.getAllUsers());
//     return "admin/users";
// }
// 
 	@Autowired
	private PaymentService paymentService;
		 @GetMapping("/payment/approve/{id}")
		 public String approvePayment(@PathVariable int id, HttpSession session) {
		
		     User admin = (User) session.getAttribute("loggedInUser");
		     if (admin == null || !"ADMIN".equals(admin.getRole())) {
		         return "redirect:/login";
		     }
		
		     paymentService.approvePayment(id);
		     return "redirect:/admin/payments";
		 }
		
		 @GetMapping("/payment/reject/{id}")
		 public String rejectPayment(@PathVariable int id, HttpSession session) {
		
		     User admin = (User) session.getAttribute("loggedInUser");
		     if (admin == null || !"ADMIN".equals(admin.getRole())) {
		         return "redirect:/login";
		     }
		
		     paymentService.rejectPayment(id);
		     return "redirect:/admin/payments";
		 }



}
