DROP DATABASE IF EXISTS b2s6;
CREATE DATABASE b2s6;
USE b2s6;

CREATE TABLE Rooms (
    id INT PRIMARY KEY,
    hotel_id INT,
    room_name VARCHAR(100),
    price_per_night DECIMAL(15,2)
);

INSERT INTO Rooms (id, hotel_id, room_name, price_per_night) VALUES
(1, 101, 'Standard', 500000),
(2, 101, 'Deluxe', 800000),
(3, 101, 'Suite', 1200000),
(4, 102, 'Standard', 400000),
(5, 102, 'Deluxe', 700000),
(6, 103, 'Standard', 0),
(7, 103, 'Suite', -100000);

SELECT hotel_id, MIN(price_per_night) AS min_price
FROM Rooms
GROUP BY hotel_id;

/*
SQL không thực thi theo thứ tự viết mà theo thứ tự logic:
FROM → WHERE → GROUP BY → HAVING → SELECT → ORDER BY

Giải thích lỗi ở query sai:

SELECT hotel_id, room_name, MIN(price_per_night)
FROM Rooms
GROUP BY hotel_id;

=> Tại bước GROUP BY:
- Dữ liệu được gom theo hotel_id
- Mỗi nhóm có nhiều room_name khác nhau

=> Khi tới SELECT:
- MIN(price_per_night) đã có thể tính được
- Nhưng room_name:
  + Không nằm trong GROUP BY
  + Không được tổng hợp (aggregate)
  + Không xác định được giá trị duy nhất

=> Database Engine không biết chọn room_name nào cho mỗi hotel_id
=> Vi phạm tính xác định (deterministic)
=> MySQL 8 (ONLY_FULL_GROUP_BY) từ chối thực thi

Kết luận:
- Chỉ được SELECT:
  + Cột nằm trong GROUP BY
  + Hoặc cột dùng hàm aggregate
*/