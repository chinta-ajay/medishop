package com.medishop.repository;

import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.medishop.model.Prescription;
import com.medishop.model.User;

@Repository
public interface PrescriptionRepository
        extends JpaRepository<Prescription, Integer> {
    // 🔥 REQUIRED FOR uploadPrescription()
    Prescription findByUser(User user);

    // 🔥 REQUIRED FOR admin view
    List<Prescription> findByStatus(String status);
 }
