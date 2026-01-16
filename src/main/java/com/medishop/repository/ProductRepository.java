package com.medishop.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import com.medishop.model.Product;

@Repository
public interface ProductRepository extends JpaRepository<Product, Long> {
    // get only active products
    List<Product> findByIsActiveTrue();

    // get products by category
    List<Product> findByCategory(String category);

    // get products that require prescription
    List<Product> findByRequiresPrescriptionTrue();

    List<Product> findByNameContainingIgnoreCase(String keyword);
    
    // ✅ FIXED: custom JPQL query
    @Query("SELECT DISTINCT p.category FROM Product p WHERE p.isActive = true")
    List<String> getDistinctCategories();
    
}
