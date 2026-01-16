package com.medishop.repository;

import org.springframework.data.jpa.repository.Query;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.medishop.model.OrderItem;

@Repository
public interface OrderItemRepository
        extends JpaRepository<OrderItem, Integer> {
	
//	@Query("""
//			   SELECT COALESCE(SUM(oi.price * oi.quantity), 0)
//			   FROM OrderItem oi
//			   WHERE oi.order.status = 'PAID'
//			""")
//			Double getTotalRevenue();
//	
//	@Query("SELECT COALESCE(SUM(oi.price * oi.quantity), 0) FROM OrderItem oi WHERE oi.orders.status = 'Approved'")
//    Double getTotalRevenue();
	@Query("""
	        SELECT COALESCE(SUM(oi.price * oi.quantity), 0)
	        FROM OrderItem oi
	        WHERE oi.order.status = 'PAID'
	    """)
	    Double getTotalRevenue();

}
