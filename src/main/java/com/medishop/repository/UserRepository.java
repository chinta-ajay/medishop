package com.medishop.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import com.medishop.model.User;

@Repository
public interface UserRepository extends JpaRepository<User, Integer> {
	 User findByEmail(String email);
	 long count();
}
