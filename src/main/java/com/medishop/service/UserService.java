package com.medishop.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.medishop.model.User;
import com.medishop.repository.UserRepository;

@Service
public class UserService {

    @Autowired
    private UserRepository userRepository;

    public void registerUser(User user) {
        userRepository.save(user);
    }

    public boolean emailExists(String email) {
        return userRepository.findByEmail(email) != null;
    }
    // -------------------------
    // UPDATE PROFILE
    // -------------------------
    public User updateProfile(User user) {

        User existingUser = userRepository
                .findById(user.getUserId())
                .orElseThrow(() -> new RuntimeException("User not found"));

        existingUser.setName(user.getName());
        existingUser.setPhone(user.getPhone());
        existingUser.setAddress(user.getAddress());

        return userRepository.save(existingUser);
    }
    

    public List<User> getAllUsers() {
        return userRepository.findAll();
    }
}
