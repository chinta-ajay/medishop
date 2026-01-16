package com.medishop.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.medishop.model.Cart;
import com.medishop.model.CartItem;
import com.medishop.model.Medicine;

@Repository
public interface CartItemRepository extends JpaRepository<CartItem, Integer> {

    CartItem findByCartAndMedicine(Cart cart, Medicine medicine);
    List<CartItem> findByCart(Cart cart);
    List<CartItem> findByCartUserUserId(int userId);

    void deleteByCartUserUserId(int userId);
    


}
