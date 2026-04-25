SELECT product_name, category, price, stock 
FROM products 
WHERE category = 'Do uong' 
  AND price BETWEEN 10000 AND 50000 
  AND stock > 0;
  
SELECT * FROM customers 
WHERE full_name LIKE 'Nguyen%' 
   OR address = 'Hanoi';
   

SELECT 
    o.id AS Ma_Don, 
    o.order_date AS Ngay_Mua, 
    o.status AS Trang_Thai, 
    c.full_name AS Ten_Khach_Hang
FROM orders o
JOIN customers c ON o.customer_id = c.id
ORDER BY o.order_date DESC;

SELECT 
    c.full_name AS Ten_Khach_Hang, 
    o.order_date AS Ngay_Mua, 
    p.product_name AS Ten_San_Pham, 
    od.quantity AS So_Luong, 
    p.price AS Don_Gia
FROM order_details od
JOIN orders o ON od.order_id = o.id
JOIN customers c ON o.customer_id = c.id
JOIN products p ON od.product_id = p.id;

SELECT 
    c.id, 
    c.full_name, 
    c.phone, 
    c.address
FROM customers c
LEFT JOIN orders o ON c.id = o.customer_id
WHERE o.id IS NULL;