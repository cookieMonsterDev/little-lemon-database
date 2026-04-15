USE little_lemon_db;

DROP PROCEDURE IF EXISTS GetMaxQuantity;
DELIMITER //
CREATE PROCEDURE GetMaxQuantity()
BEGIN
    SELECT MAX(Quantity) AS MaxQuantity
    FROM Orders;
END //
DELIMITER ;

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

    SELECT COUNT(*)
      INTO booking_count
      FROM Bookings
     WHERE BookingDate = p_BookingDate
       AND TableNumber = p_TableNumber;

    IF booking_count > 0 THEN
        SELECT 'Booking failed: table is already reserved for this date.' AS Result;
    ELSE
        INSERT INTO Bookings (BookingID, CustomerID, BookingDate, TableNumber)
        VALUES (p_BookingID, p_CustomerID, p_BookingDate, p_TableNumber);
        SELECT 'New booking added.' AS Result;
    END IF;
END //
DELIMITER ;

DROP PROCEDURE IF EXISTS UpdateBooking;
DELIMITER //
CREATE PROCEDURE UpdateBooking(
    IN p_BookingID INT,
    IN p_BookingDate DATE
)
BEGIN
    UPDATE Bookings
       SET BookingDate = p_BookingDate
     WHERE BookingID = p_BookingID;

    SELECT CONCAT('Booking ', p_BookingID, ' updated.') AS Result;
END //
DELIMITER ;

DROP PROCEDURE IF EXISTS CancelBooking;
DELIMITER //
CREATE PROCEDURE CancelBooking(IN p_BookingID INT)
BEGIN
    DELETE FROM Bookings
     WHERE BookingID = p_BookingID;

    SELECT CONCAT('Booking ', p_BookingID, ' canceled.') AS Result;
END //
DELIMITER ;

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

    SELECT COUNT(*)
      INTO booking_count
      FROM Bookings
     WHERE BookingDate = p_BookingDate
       AND TableNumber = p_TableNumber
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
