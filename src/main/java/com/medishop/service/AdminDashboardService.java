package com.medishop.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.medishop.repository.OrdersRepository;
import com.medishop.repository.UserRepository;

@Service
public class AdminDashboardService {

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private OrdersRepository ordersRepository;

    public long getTotalUsers() {
        return userRepository.count();
    }

    public long getTotalOrders() {
        return ordersRepository.count();
    }

    public double getTotalRevenue() {
        Double revenue = ordersRepository.getTotalRevenue();
        return revenue != null ? revenue : 0.0;
    }
}
