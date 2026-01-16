package com.medishop.repository;

import java.util.List;

import org.jspecify.annotations.Nullable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import com.medishop.model.Medicine;

@Repository
public interface MedicineRepository extends JpaRepository<Medicine, Integer> {
	 List<Medicine> findByMedicineNameContainingIgnoreCaseOrCategoryContainingIgnoreCase(
	            String name, String category);

	 @Nullable
	 Object findByMedicineNameContainingIgnoreCase(String keyword);
}
