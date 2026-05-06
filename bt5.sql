-- not in tương đương so sánh room_id <> a and room_id <> b .... nếu trong tập có null → xuất hiện điều kiện room_id <> null → kết quả là unknown → toàn bộ biểu thức không còn true → trả về 0 dòng.
-- giải pháp an toàn: loại null trong subquery
-- code:

select r.room_id, r.room_name
from rooms r
left join bookings b on r.room_id = b.room_id
where b.room_id is null;