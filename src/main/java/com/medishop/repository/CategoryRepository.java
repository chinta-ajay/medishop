package com.medishop.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.medishop.model.Category;

public interface CategoryRepository
        extends JpaRepository<Category, Integer> {
}
