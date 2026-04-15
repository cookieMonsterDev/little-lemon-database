USE little_lemon_db;
DROP PROCEDURE IF EXISTS ManageBooking;
DELIMITER //
CREATE PROCEDURE ManageBooking(
    IN p_BookingID INT,
    IN p_CustomerID INT,
    IN p_BookingDate DATE,
    IN p_TableNumber INT
)
BEGIN
    DECLARE booking_count INT DEFAULT 0;

    START TRANSACTION;
    SELECT COUNT(*) INTO booking_count
    FROM Bookings
    WHERE BookingDate = p_BookingDate AND TableNumber = p_TableNumber
    FOR UPDATE;

    IF booking_count > 0 THEN
        ROLLBACK;
        SELECT CONCAT('Table ', p_TableNumber, ' is already booked - booking canceled.') AS Result;
    ELSE
        INSERT INTO Bookings (BookingID, CustomerID, BookingDate, TableNumber)
        VALUES (p_BookingID, p_CustomerID, p_BookingDate, p_TableNumber);
        COMMIT;
        SELECT CONCAT('Table ', p_TableNumber, ' is available - booking confirmed.') AS Result;
    END IF;
END //
DELIMITER ;
