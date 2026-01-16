package com.medishop.service;

import com.medishop.model.Product;
import com.medishop.repository.ProductRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Service
public class ProductService {

    @Autowired
    private ProductRepository productRepository;

    // ADMIN: add product
    public Product addProduct(Product product) {
        product.setActive(true);
        product.setCreatedAt(LocalDateTime.now());
        product.setUpdatedAt(LocalDateTime.now());
        return productRepository.save(product);
    }

    // ADMIN: update product
    public Product updateProduct(Long id, Product updatedProduct) {
        Optional<Product> optionalProduct = productRepository.findById(id);

        if (optionalProduct.isPresent()) {
            Product product = optionalProduct.get();
            product.setName(updatedProduct.getName());
            product.setBrand(updatedProduct.getBrand());
            product.setCategory(updatedProduct.getCategory());
            product.setPrice(updatedProduct.getPrice());
            product.setStockQuantity(updatedProduct.getStockQuantity());
            product.setExpiryDate(updatedProduct.getExpiryDate());
            product.setRequiresPrescription(updatedProduct.isRequiresPrescription());
            product.setDosageForm(updatedProduct.getDosageForm());
            product.setStrength(updatedProduct.getStrength());
            product.setUpdatedAt(LocalDateTime.now());

            return productRepository.save(product);
        }
        return null; // (we’ll handle this better with exceptions later)
    }

    // ADMIN: disable product (soft delete)
    public void disableProduct(Long id) {
        Optional<Product> optionalProduct = productRepository.findById(id);
        if (optionalProduct.isPresent()) {
            Product product = optionalProduct.get();
            product.setActive(false);
            product.setUpdatedAt(LocalDateTime.now());
            productRepository.save(product);
        }
    }

    // CUSTOMER: view active products
    public List<Product> getAllActiveProducts() {
        return productRepository.findByIsActiveTrue();
    }

    // CUSTOMER: view by category
    public List<Product> getProductsByCategory(String category) {
        return productRepository.findByCategory(category);
    }

    // CUSTOMER: prescription required products
    public List<Product> getPrescriptionProducts() {
        return productRepository.findByRequiresPrescriptionTrue();
    }
    
 // CUSTOMER: get all categories (for dashboard filter)
    public List<String> getAllCategories() {
        return productRepository.getDistinctCategories();
    }

}
