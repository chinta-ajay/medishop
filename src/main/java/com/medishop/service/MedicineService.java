package com.medishop.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.medishop.model.Category;
import com.medishop.model.Medicine;
import com.medishop.repository.CategoryRepository;
import com.medishop.repository.MedicineRepository;

@Service
public class MedicineService {

    @Autowired
    private MedicineRepository medicineRepository;

    @Autowired
    private CategoryRepository categoryRepository;

    // ✅ REQUIRED BY AdminPageController
    public List<Medicine> getAllMedicines() {
        return medicineRepository.findAll();
    }

    public void addMedicine(Medicine medicine, int categoryId) {
        Category category = categoryRepository.findById(categoryId)
                .orElseThrow(() -> new RuntimeException("Category not found"));

        medicine.setCategory(category);
        medicineRepository.save(medicine);
    }


    public void deleteMedicineById(int medicineId) {
        medicineRepository.deleteById(medicineId);
    }
    
 // ✅ REQUIRED BY UserDashboardController
    public List<Category> getAllCategories() {
        return categoryRepository.findAll();
    }
    
 // =====================
 // GET MEDICINE BY ID
 // =====================
 public Medicine getMedicineById(int medicineId) {
     return medicineRepository.findById(medicineId)
             .orElseThrow(() -> new RuntimeException("Medicine not found"));
 }

 // =====================
 // UPDATE MEDICINE
 // =====================
 public void updateMedicine(Medicine medicine, int categoryId) {

     Category category = categoryRepository.findById(categoryId)
             .orElseThrow(() -> new RuntimeException("Category not found"));

     medicine.setCategory(category);
     medicineRepository.save(medicine);
 }


}
