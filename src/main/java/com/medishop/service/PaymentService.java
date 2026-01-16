package com.medishop.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.medishop.model.Orders;
import com.medishop.model.Payment;
import com.medishop.repository.OrdersRepository;
import com.medishop.repository.PaymentRepository;

@Service
public class PaymentService {

    @Autowired
    private PaymentRepository paymentRepository;

    @Autowired
    private OrdersRepository ordersRepository;

    // USER MAKES PAYMENT REQUEST
    public Payment initiatePayment(int orderId, String paymentMethod) {

        Orders order = ordersRepository.findById(orderId)
                .orElseThrow(() -> new RuntimeException("Order not found"));

        // ❌ BLOCK IF ADMIN NOT APPROVED ORDER
        if (!"APPROVED".equals(order.getStatus())) {
            throw new RuntimeException("Order not approved by admin yet");
        }

        Payment payment = new Payment();
        payment.setOrder(order);
        payment.setPaymentMethod(paymentMethod);

        // ✅ WAITING FOR ADMIN
        payment.setPaymentStatus("PENDING");

        // order moves to payment pending
        order.setStatus("PAYMENT_PENDING");
        ordersRepository.save(order);

        return paymentRepository.save(payment);
    }

    // ADMIN APPROVES PAYMENT
    public void approvePayment(int paymentId) {

        Payment payment = paymentRepository.findById(paymentId)
                .orElseThrow(() -> new RuntimeException("Payment not found"));

        payment.setPaymentStatus("SUCCESS");

        Orders order = payment.getOrder();
        order.setStatus("PAID");

        ordersRepository.save(order);
        paymentRepository.save(payment);
    }

    // ADMIN REJECTS PAYMENT
    public void rejectPayment(int paymentId) {

        Payment payment = paymentRepository.findById(paymentId)
                .orElseThrow(() -> new RuntimeException("Payment not found"));

        payment.setPaymentStatus("FAILED");

        Orders order = payment.getOrder();
        order.setStatus("APPROVED"); // user can retry

        ordersRepository.save(order);
        paymentRepository.save(payment);
    }
}
