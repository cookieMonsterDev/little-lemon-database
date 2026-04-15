USE little_lemon_db;
DROP PROCEDURE IF EXISTS AddBooking;
DELIMITER //
CREATE PROCEDURE AddBooking(
    IN p_BookingID INT,
    IN p_CustomerID INT,
    IN p_BookingDate DATE,
    IN p_TableNumber INT
)
BEGIN
    DECLARE booking_count INT DEFAULT 0;

    SELECT COUNT(*) INTO booking_count
    FROM Bookings
    WHERE BookingDate = p_BookingDate AND TableNumber = p_TableNumber;

    IF booking_count > 0 THEN
        SELECT 'Booking failed: table is already reserved for this date.' AS Result;
    ELSE
        INSERT INTO Bookings (BookingID, CustomerID, BookingDate, TableNumber)
        VALUES (p_BookingID, p_CustomerID, p_BookingDate, p_TableNumber);
        SELECT 'New booking added.' AS Result;
    END IF;
END //
DELIMITER ;
