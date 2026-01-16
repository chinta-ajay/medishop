package com.medishop.controller;

import java.io.File;
import java.io.IOException;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.core.io.Resource;
import org.springframework.core.io.UrlResource;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.medishop.model.Prescription;
import com.medishop.model.User;
import com.medishop.service.PrescriptionService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/admin/prescriptions")
public class AdminPrescriptionController {

    @Autowired
    private PrescriptionService prescriptionService;

    @GetMapping
    public String prescriptions(Model model, HttpSession session) {

        User admin = (User) session.getAttribute("loggedInUser");
        if (admin == null || !"ADMIN".equals(admin.getRole())) {
            return "redirect:/login";
        }

        model.addAttribute("prescriptions",
                prescriptionService.getAllPrescriptions());

        return "admin/prescriptions";
    }

    @GetMapping("/approve/{id}")
    public String approve(@PathVariable int id) {
        prescriptionService.updateStatus(id, "APPROVED");
        return "redirect:/admin/prescriptions";
    }

    @GetMapping("/reject/{id}")
    public String reject(@PathVariable int id) {
        prescriptionService.updateStatus(id, "REJECTED");
        return "redirect:/admin/prescriptions";
    }

    @PostMapping("/update")
    public String updateStatus(@RequestParam int prescriptionId,
                               @RequestParam String status) {

        prescriptionService.updateStatus(prescriptionId, status);
        return "redirect:/admin/prescriptions";
    }

    // ✅ VIEW PRESCRIPTION FILE
    @GetMapping("/view/{id}")
    public ResponseEntity<Resource> viewPrescription(
            @PathVariable int id,
            HttpSession session) throws IOException {

        User admin = (User) session.getAttribute("loggedInUser");
        if (admin == null || !"ADMIN".equals(admin.getRole())) {
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).build();
        }

        Prescription prescription =
                prescriptionService.getPrescriptionById(id);

        File file = new File(prescription.getFilePath());

        if (!file.exists()) {
            return ResponseEntity.notFound().build();
        }

        Resource resource = new UrlResource(file.toURI());

        return ResponseEntity.ok()
                .header(HttpHeaders.CONTENT_DISPOSITION,
                        "inline; filename=\"" + file.getName() + "\"")
                .contentType(MediaType.APPLICATION_PDF)
                .body(resource);
    }
    
    
}
