package com.medishop.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.medishop.model.Cart;
import com.medishop.model.CartItem;
import com.medishop.model.Medicine;
import com.medishop.model.User;
import com.medishop.repository.CartItemRepository;
import com.medishop.repository.CartRepository;
@Transactional
@Service
public class CartService {

    @Autowired
    private CartRepository cartRepository;

    @Autowired
    private CartItemRepository cartItemRepository;

    // --------------------
    // GET OR CREATE CART
    // --------------------
    public Cart getOrCreateCart(int userId) {

        User user = new User();
        user.setUserId(userId);

        Cart cart = cartRepository.findByUser(user);

        if (cart == null) {
            cart = new Cart();
            cart.setUser(user);
            cart = cartRepository.save(cart);
        }

        return cart;
    }

    // --------------------
    // ADD MEDICINE TO CART
    // --------------------
    public CartItem addMedicineToCart(int userId, int medicineId, int quantity) {

        Cart cart = getOrCreateCart(userId);

        // Create Medicine reference (NO repository)
        Medicine medicine = new Medicine();
        medicine.setMedicineId(medicineId);

        CartItem cartItem =
                cartItemRepository.findByCartAndMedicine(cart, medicine);

        if (cartItem == null) {
            cartItem = new CartItem();
            cartItem.setCart(cart);
            cartItem.setMedicine(medicine);   // ✅ CORRECT
            cartItem.setQuantity(quantity);
        } else {
            cartItem.setQuantity(cartItem.getQuantity() + quantity);
        }

        return cartItemRepository.save(cartItem);
    }
    public void removeCartItem(int cartItemId) {
        cartItemRepository.deleteById(cartItemId);
    }
    public List<CartItem> getCartItems(int userId) {
        Cart cart = getOrCreateCart(userId);
        return cartItemRepository.findByCart(cart);
    }

}
