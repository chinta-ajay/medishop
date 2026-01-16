package com.medishop.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.medishop.model.User;
import com.medishop.repository.UserRepository;

@Service
public class AuthService {

    @Autowired
    private UserRepository userRepository;

    // --------------------
    // LOGIN
    // --------------------
    public User login(String email, String password) {

        User user = userRepository.findByEmail(email);

        if (user == null || !user.getPassword().equals(password)) {
            return null;
        }

        return user;
    }

    // --------------------
    // REGISTER  ✅ THIS WAS MISSING
    // --------------------
    public void register(User user) {

        // default role for new users
        userRepository.save(user);
    }
    
    public boolean emailExists(String email) {
        return userRepository.findByEmail(email) != null;
    }

}
