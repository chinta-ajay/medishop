package com.medishop.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.medishop.model.CartItem;
import com.medishop.model.Medicine;
import com.medishop.model.OrderItem;
import com.medishop.model.Orders;
import com.medishop.model.Prescription;
import com.medishop.model.User;
import com.medishop.repository.CartItemRepository;
import com.medishop.repository.MedicineRepository;
import com.medishop.repository.OrderItemRepository;
import com.medishop.repository.OrdersRepository;
import com.medishop.repository.PrescriptionRepository;
@Service
public class OrderService {

    @Autowired
    private OrdersRepository ordersRepository;

    @Autowired
    private OrderItemRepository orderItemRepository;

    @Autowired
    private PrescriptionRepository prescriptionRepository;
    
    @Autowired
    private MedicineRepository medicineRepository;
    

    @Autowired
    private CartItemRepository cartItemRepository;

    // -------------------------
    // PLACE ORDER
    // -------------------------
//    public Orders placeOrder(int userId, int medicineId, int quantity) {
//
//        // 1️⃣ Create User reference
//        User user = new User();
//        user.setUserId(userId);
//
//        // 2️⃣ Prescription check
//        Prescription prescription = prescriptionRepository.findByUser(user);
//        if (prescription == null || !"APPROVED".equals(prescription.getStatus())) {
//            throw new RuntimeException("Prescription not approved. Order cannot be placed.");
//        }
//
//        // 3️⃣ Fetch medicine from DB
//        Medicine medicine = medicineRepository.findById(medicineId)
//                .orElseThrow(() -> new RuntimeException("Medicine not found"));
//
//        // 4️⃣ Stock validation
//        if (medicine.getQuantity() < quantity) {
//            throw new RuntimeException(
//                "Insufficient stock for medicine: " + medicine.getMedicineName()
//            );
//        }
//
//        // 5️⃣ Reduce stock
//        medicine.setQuantity(medicine.getQuantity() - quantity);
//        medicineRepository.save(medicine);
//
//        // 6️⃣ Create Order
//        Orders order = new Orders();
//        order.setUser(user);
//        order.setStatus("PLACED");
//        order = ordersRepository.save(order);
//
//        // 7️⃣ Create OrderItem
//        OrderItem orderItem = new OrderItem();
//        orderItem.setOrder(order);
//        orderItem.setMedicine(medicine);
//        orderItem.setQuantity(quantity);
//        orderItemRepository.save(orderItem);
//
//        return order;
//    }
 // -------------------------
 // ADMIN: MARK ORDER AS DELIVERED
 // -------------------------
 public Orders markOrderAsDelivered(int orderId) {

     Orders order = ordersRepository.findById(orderId)
             .orElseThrow(() -> new RuntimeException("Order not found"));

     if (!"PAID".equals(order.getStatus())) {
         throw new RuntimeException("Only PAID orders can be delivered");
     }

     order.setStatus("DELIVERED");
     return ordersRepository.save(order);
 }
 public List<Orders> getAllOrders() {
	    return ordersRepository.findAll();
	}

//-------------------------
//USER: VIEW OWN ORDERS
//-------------------------
public List<Orders> getOrdersByUser(int userId) {
  return ordersRepository.findByUserUserId(userId);
}

//-------------------------
//USER: additional ga add chesaa
//
//-------------------------
@Transactional
public Orders placeOrderFromCart(int userId) {

    User user = new User();
    user.setUserId(userId);

    // 1️⃣ Get cart items
    List<CartItem> cartItems =
            cartItemRepository.findByCartUserUserId(userId);

    if (cartItems.isEmpty()) {
        throw new RuntimeException("Cart is empty");
    }

    // 2️⃣ Prescription check (ONLY if any medicine needs it)
    Prescription prescription = prescriptionRepository.findByUser(user);
    for (CartItem item : cartItems) {
        if (item.getMedicine().isPrescriptionRequired()) {
            if (prescription == null ||
                !"APPROVED".equals(prescription.getStatus())) {
                throw new RuntimeException("Prescription not approved");
            }
        }
    }

    // 3️⃣ Create Order
    Orders order = new Orders();
    order.setUser(user);
    order.setStatus("PLACED");
    order = ordersRepository.save(order);

    // 4️⃣ Convert cart → order items
    for (CartItem cartItem : cartItems) {

        Medicine medicine = cartItem.getMedicine();

        if (medicine.getQuantity() < cartItem.getQuantity()) {
            throw new RuntimeException(
                "Insufficient stock for " + medicine.getMedicineName()
            );
        }

        medicine.setQuantity(
            medicine.getQuantity() - cartItem.getQuantity()
        );
        medicineRepository.save(medicine);

        OrderItem orderItem = new OrderItem();
        orderItem.setOrder(order);
        orderItem.setMedicine(medicine);
        orderItem.setQuantity(cartItem.getQuantity());
        orderItemRepository.save(orderItem);
    }

    // 5️⃣ Clear cart
    cartItemRepository.deleteByCartUserUserId(userId);

    return order;
}


@Transactional
public Orders placeOrderFromCart(int userId, String paymentMethod) {

    User user = new User();
    user.setUserId(userId);

    List<CartItem> cartItems =
            cartItemRepository.findByCartUserUserId(userId);

    if (cartItems.isEmpty()) {
        throw new RuntimeException("Cart is empty");
    }

    // ✅ Prescription check
    Prescription prescription = prescriptionRepository.findByUser(user);
    for (CartItem item : cartItems) {
        if (item.getMedicine().isPrescriptionRequired()) {
            if (prescription == null ||
                !"APPROVED".equals(prescription.getStatus())) {
                throw new RuntimeException("Prescription not approved");
            }
        }
    }

    // ✅ Calculate total
    double total = 0;
    for (CartItem item : cartItems) {
        total += item.getMedicine().getPrice() * item.getQuantity();
    }

    // ✅ Create order
    Orders order = new Orders();
    order.setUser(user);
    order.setTotalAmount(total);

    if ("ONLINE".equals(paymentMethod)) {
        order.setStatus("PAID");      // mock success
    } else {
        order.setStatus("COD");
    }

    order = ordersRepository.save(order);

    // ✅ Create order items
    for (CartItem item : cartItems) {

        Medicine medicine = item.getMedicine();

        if (medicine.getQuantity() < item.getQuantity()) {
            throw new RuntimeException(
                "Insufficient stock for " + medicine.getMedicineName());
        }

        medicine.setQuantity(
            medicine.getQuantity() - item.getQuantity());
        medicineRepository.save(medicine);

        OrderItem oi = new OrderItem();
        oi.setOrder(order);
        oi.setMedicine(medicine);
        oi.setQuantity(item.getQuantity());
        oi.setPrice(medicine.getPrice());

        orderItemRepository.save(oi);
    }

    // ✅ Clear cart
    cartItemRepository.deleteByCartUserUserId(userId);

    return order;
}



}
