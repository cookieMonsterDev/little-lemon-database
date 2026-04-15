USE little_lemon_db;
DROP PROCEDURE IF EXISTS UpdateBooking;
DELIMITER //
CREATE PROCEDURE UpdateBooking(
    IN p_BookingID INT,
    IN p_BookingDate DATE
)
BEGIN
    UPDATE Bookings SET BookingDate = p_BookingDate WHERE BookingID = p_BookingID;
    SELECT CONCAT('Booking ', p_BookingID, ' updated.') AS Result;
END //
DELIMITER ;
