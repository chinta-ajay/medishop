package com.medishop.model;

import jakarta.persistence.*;

@Entity
@Table(name = "order_items")
public class OrderItem {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "order_item_id")
    private int orderItemId;

    private int quantity;
    private double price;

 // ✅ ONE Order only
    @ManyToOne
    @JoinColumn(name = "order_id")   // MUST exist in DB
    private Orders order;

    // ✅ Explicit join column
    @ManyToOne
    @JoinColumn(name = "medicine_id")  // MUST exist in DB
    private Medicine medicine;
    
    
    // getters and setters
    public int getOrderItemId() {
        return orderItemId;
    }

    public void setOrderItemId(int orderItemId) {
        this.orderItemId = orderItemId;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public Orders getOrder() {
        return order;
    }

    public void setOrder(Orders order) {
        this.order = order;
    }

    public Medicine getMedicine() {
        return medicine;
    }

    public void setMedicine(Medicine medicine) {
        this.medicine = medicine;
    }
}

//
//package com.medishop.model;
//
//import jakarta.persistence.*;
//
//@Entity
//@Table(name = "order_items") // Matches your SQL table name
//public class OrderItem {
//
//    @Id
//    @GeneratedValue(strategy = GenerationType.IDENTITY)
//    @Column(name = "order_item_id") // Explicitly match the primary key column
//    private int orderItemId;
//
//    private int quantity;
//    
//    private double price; // Matches the 'price' column in your table
//
//    // -----------------------------------------------------------------
//    // FIX IS HERE: You MUST use @JoinColumn to prevent 'medicine_medicine_id' error
//    // -----------------------------------------------------------------
//    @ManyToOne
//    @JoinColumn(name = "medicine_id", nullable = false) 
//    private Medicine medicine;
//
//    @ManyToOne
//    @JoinColumn(name = "order_id", nullable = false)
//    private Orders orders; 
//    // Note: Variable is named 'orders' (plural) to match your previous errors. 
//    // If you change this to 'order', update your Repository Query too!
//
//    // --- Getters and Setters ---
//    public int getOrderItemId() { return orderItemId; }
//    public void setOrderItemId(int orderItemId) { this.orderItemId = orderItemId; }
//
//    public int getQuantity() { return quantity; }
//    public void setQuantity(int quantity) { this.quantity = quantity; }
//
//    public double getPrice() { return price; }
//    public void setPrice(double price) { this.price = price; }
//
//    public Medicine getMedicine() { return medicine; }
//    public void setMedicine(Medicine medicine) { this.medicine = medicine; }
//
//    public Orders getOrders() { return orders; }
//    public void setOrders(Orders orders) { this.orders = orders; }
//}