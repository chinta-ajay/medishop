package com.medishop.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.medishop.model.Prescription;
import com.medishop.model.User;
import com.medishop.repository.PrescriptionRepository;

@Service
public class PrescriptionService {

    @Autowired
    private PrescriptionRepository prescriptionRepository;

    // -------------------------
    // USER: UPLOAD PRESCRIPTION
    // -------------------------
    public Prescription uploadPrescription(int userId, String filePath) {

        User user = new User();
        user.setUserId(userId);

        Prescription prescription = prescriptionRepository.findByUser(user);

        if (prescription == null) {
            prescription = new Prescription();
            prescription.setUser(user);
        }

        prescription.setFilePath(filePath);
        prescription.setStatus("PENDING");

        return prescriptionRepository.save(prescription);
    }

    // -------------------------
    // ADMIN: APPROVE PRESCRIPTION
    // -------------------------
    public Prescription approvePrescription(int prescriptionId) {

        Prescription prescription =
                prescriptionRepository.findById(prescriptionId)
                        .orElseThrow(() -> new RuntimeException("Prescription not found"));

        prescription.setStatus("APPROVED");
        return prescriptionRepository.save(prescription);
    }

    // -------------------------
    // ADMIN: VIEW PENDING ONLY
    // -------------------------
    public List<Prescription> getPendingPrescriptions() {
        return prescriptionRepository.findByStatus("PENDING");
    }

    // ==================================================
    // 🔽 ADD THESE TWO METHODS (IMPORTANT)
    // ==================================================

    // ADMIN JSP: VIEW ALL PRESCRIPTIONS
    public List<Prescription> getAllPrescriptions() {
        return prescriptionRepository.findAll();
    }

    // ADMIN JSP: UPDATE STATUS (Approve / Reject)
    public void updateStatus(int prescriptionId, String status) {

        Prescription prescription =
                prescriptionRepository.findById(prescriptionId)
                        .orElseThrow(() -> new RuntimeException("Prescription not found"));

        prescription.setStatus(status);
        prescriptionRepository.save(prescription);
    }
    
 // -------------------------
 // USER: GET PRESCRIPTION BY USER
 // -------------------------
 public Prescription getPrescriptionByUser(int userId) {

     User user = new User();
     user.setUserId(userId);

     return prescriptionRepository.findByUser(user);
 }
 public Prescription getPrescriptionById(int id) {
	    return prescriptionRepository.findById(id)
	            .orElseThrow(() -> new RuntimeException("Prescription not found"));
	}

}
