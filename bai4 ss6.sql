SELECT 
    hotel_id
FROM 
    Bookings
WHERE 
    status = 'COMPLETED' -- Lọc sớm: Loại bỏ đơn rác trước khi gom nhóm
GROUP BY 
    hotel_id
HAVING 
    COUNT(booking_id) >= 50 
    AND AVG(total_price) > 3000000;