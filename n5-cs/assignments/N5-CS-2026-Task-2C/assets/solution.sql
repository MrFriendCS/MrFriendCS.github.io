-- N5 CS 2026 Task 2 Part C


-- Q2d(i)
SELECT customerName,
       email,
       telephone
    FROM Customer,
         Booking
    WHERE Customer.customerID = Booking.customerID
      AND sessionType = "birthday party"
      AND children >= 20
    ORDER BY children DESC;


-- Q2d(ii)
INSERT INTO Booking
    VALUES (404, "2026-03-15", 10, 4, "45 min", "soft", "CUST007");


-- Q2d(iii)
SELECT customerName,
       email
    FROM Customer,
         Booking
    WHERE Customer.customerID = Booking.customerID
      AND member = TRUE
      AND sessionType = "birthday party"
      AND bookingDate >= "2026-01-01"
      AND bookingDate <= "2026-01-31";


-- Q2e - Info only
SELECT bookingID,
       sessionType,
       area,
       Customer.customerID
FROM Booking,
     Customer
WHERE Customer.customerID = Booking.customerID
      AND (area = 'adventure' 
        OR area = 'soft')
ORDER BY bookingDate DESC;

