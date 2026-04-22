-- "Derived Table" (Bảng dẫn xuất) là kết quả của một subquery trong mệnh đề from hoạt động như một bảng tạm thời mà outer quẻy có thể truy xuất
-- alias bắt buộc phải có trong derived table để outer query biết gọi bảng tạm từ subquery
-- Để đảm bảo sự rõ ràng, tránh nhầm lẫn khi join vào nhiều derived table
-- sửa đoạn code:
	SELECT SUM(total_spent)
	FROM (
		SELECT student_id, SUM(amount) AS total_spent
		FROM Payments
		GROUP BY student_id
		HAVING SUM(amount) > 10000000
	) AS vip_spending;