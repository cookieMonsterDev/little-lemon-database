USE little_lemon_db;
DROP PROCEDURE IF EXISTS CancelBooking;
DELIMITER //
CREATE PROCEDURE CancelBooking(IN p_BookingID INT)
BEGIN
    DELETE FROM Bookings WHERE BookingID = p_BookingID;
    SELECT CONCAT('Booking ', p_BookingID, ' canceled.') AS Result;
END //
DELIMITER ;
