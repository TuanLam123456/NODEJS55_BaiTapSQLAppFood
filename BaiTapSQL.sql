# ======================================================
# CREATE DATABASE
# ======================================================

# tạo database tên food_app
CREATE DATABASE food_app;

# sử dụng database food_app
USE food_app;


# ======================================================
# TABLE: user
# ======================================================

# bảng lưu thông tin người dùng
CREATE TABLE `user` (

	# khóa chính, tự tăng
	user_id INT PRIMARY KEY AUTO_INCREMENT,

	# họ tên người dùng
	full_name VARCHAR(255),

	# email
	email VARCHAR(255),

	# mật khẩu
	password VARCHAR(255)
);


# ======================================================
# TABLE: food_type
# ======================================================

# bảng loại món ăn
CREATE TABLE food_type (

	# khóa chính
	type_id INT PRIMARY KEY AUTO_INCREMENT,

	# tên loại món ăn
	type_name VARCHAR(255)
);


# ======================================================
# TABLE: food
# ======================================================

# bảng món ăn
CREATE TABLE food (

	# khóa chính
	food_id INT PRIMARY KEY AUTO_INCREMENT,

	# tên món ăn
	food_name VARCHAR(255),

	# hình ảnh món ăn
	image VARCHAR(255),

	# giá món ăn
	price FLOAT,

	# mô tả món ăn
	`desc` VARCHAR(255),

	# khóa ngoại liên kết food_type
	type_id INT,

	# tạo khóa ngoại
	FOREIGN KEY (type_id)
	REFERENCES food_type(type_id)
);


# ======================================================
# TABLE: sub_food
# ======================================================

# bảng topping / món phụ
CREATE TABLE sub_food (

	# khóa chính
	sub_id INT PRIMARY KEY AUTO_INCREMENT,

	# tên topping
	sub_name VARCHAR(255),

	# giá topping
	sub_price FLOAT,

	# khóa ngoại liên kết food
	food_id INT,

	# tạo khóa ngoại
	FOREIGN KEY (food_id)
	REFERENCES food(food_id)
);


# ======================================================
# TABLE: restaurant
# ======================================================

# bảng nhà hàng
CREATE TABLE restaurant (

	# khóa chính
	res_id INT PRIMARY KEY AUTO_INCREMENT,

	# tên nhà hàng
	res_name VARCHAR(255),

	# hình ảnh nhà hàng
	image VARCHAR(255),

	# mô tả nhà hàng
	`desc` VARCHAR(255)
);


# ======================================================
# TABLE: order
# ======================================================

# bảng đặt món
CREATE TABLE `order` (

	# user đặt món
	user_id INT,

	# món ăn được đặt
	food_id INT,

	# số lượng món
	amount INT,

	# mã đơn hàng
	code VARCHAR(255),

	# danh sách topping
	arr_sub_id VARCHAR(255),

	# khóa ngoại user
	FOREIGN KEY (user_id)
	REFERENCES `user`(user_id),

	# khóa ngoại food
	FOREIGN KEY (food_id)
	REFERENCES food(food_id)
);


# ======================================================
# TABLE: like_res
# ======================================================

# bảng like nhà hàng
CREATE TABLE like_res (

	# user like
	user_id INT,

	# nhà hàng được like
	res_id INT,

	# ngày like
	date_like DATETIME,

	# khóa chính kép
	PRIMARY KEY (user_id, res_id),

	# khóa ngoại user
	FOREIGN KEY (user_id)
	REFERENCES `user`(user_id),

	# khóa ngoại restaurant
	FOREIGN KEY (res_id)
	REFERENCES restaurant(res_id)
);


# ======================================================
# TABLE: rate_res
# ======================================================

# bảng đánh giá nhà hàng
CREATE TABLE rate_res (

	# user đánh giá
	user_id INT,

	# nhà hàng được đánh giá
	res_id INT,

	# số sao đánh giá
	amount INT,

	# ngày đánh giá
	date_rate DATETIME,

	# khóa chính kép
	PRIMARY KEY (user_id, res_id),

	# khóa ngoại user
	FOREIGN KEY (user_id)
	REFERENCES `user`(user_id),

	# khóa ngoại restaurant
	FOREIGN KEY (res_id)
	REFERENCES restaurant(res_id)
);

# ======================================================
# INSERT DATA: user
# ======================================================

# thêm dữ liệu người dùng
INSERT INTO `user`
(full_name, email, password)
VALUES
("Nguyen Van A", "a@gmail.com", "123"),
("Tran Thi B", "b@gmail.com", "123"),
("Le Van C", "c@gmail.com", "123"),
("Pham Thi D", "d@gmail.com", "123"),
("Hoang Van E", "e@gmail.com", "123");


# kiểm tra dữ liệu
SELECT *
FROM `user`;


# ======================================================
# INSERT DATA: food_type
# ======================================================

# thêm loại món ăn
INSERT INTO food_type
(type_name)
VALUES
("Fast Food"),
("Drink"),
("Dessert");


# kiểm tra dữ liệu
SELECT *
FROM food_type;


# ======================================================
# INSERT DATA: food
# ======================================================

# thêm món ăn
INSERT INTO food
(food_name, image, price, `desc`, type_id)
VALUES
("Burger", "burger.jpg", 50000, "Burger bo", 1),
("Pizza", "pizza.jpg", 120000, "Pizza hai san", 1),
("Milk Tea", "milktea.jpg", 35000, "Tra sua", 2),
("Coffee", "coffee.jpg", 30000, "Cafe den", 2),
("Cake", "cake.jpg", 45000, "Banh ngot", 3);


# kiểm tra dữ liệu
SELECT *
FROM food;


# ======================================================
# INSERT DATA: sub_food
# ======================================================

# thêm topping
INSERT INTO sub_food
(sub_name, sub_price, food_id)
VALUES
("Cheese", 10000, 1),
("Egg", 7000, 1),
("Pearl", 5000, 3),
("Cream", 8000, 5);


# kiểm tra dữ liệu
SELECT *
FROM sub_food;


# ======================================================
# INSERT DATA: restaurant
# ======================================================

# thêm nhà hàng
INSERT INTO restaurant
(res_name, image, `desc`)
VALUES
("KFC", "kfc.jpg", "Ga ran"),
("Lotteria", "lotte.jpg", "Fast food"),
("Highlands", "highlands.jpg", "Coffee shop"),
("Tocotoco", "toco.jpg", "Milk tea");


# kiểm tra dữ liệu
SELECT *
FROM restaurant;


# ======================================================
# INSERT DATA: order
# ======================================================

# thêm đơn hàng
INSERT INTO `order`
(user_id, food_id, amount, code, arr_sub_id)
VALUES
(1, 1, 2, "ORD001", "1"),
(1, 2, 1, "ORD002", "2"),
(2, 3, 1, "ORD003", "3"),
(3, 1, 3, "ORD004", "1"),
(3, 4, 2, "ORD005", "4");


# kiểm tra dữ liệu
SELECT *
FROM `order`;


# ======================================================
# INSERT DATA: like_res
# ======================================================

# thêm dữ liệu like nhà hàng
INSERT INTO like_res
(user_id, res_id, date_like)
VALUES
(1, 1, NOW()),
(1, 2, NOW()),
(1, 3, NOW()),
(2, 1, NOW()),
(2, 2, NOW()),
(3, 1, NOW()),
(4, 2, NOW());


# kiểm tra dữ liệu
SELECT *
FROM like_res;


# ======================================================
# INSERT DATA: rate_res
# ======================================================

# thêm dữ liệu đánh giá nhà hàng
INSERT INTO rate_res
(user_id, res_id, amount, date_rate)
VALUES
(1, 1, 5, NOW()),
(1, 2, 4, NOW()),
(2, 1, 5, NOW()),
(3, 3, 3, NOW()),
(4, 4, 4, NOW());


# kiểm tra dữ liệu
SELECT *
FROM rate_res;

# ======================================================
# QUERY 1: TÌM 5 NGƯỜI LIKE NHÀ HÀNG NHIỀU NHẤT
# ======================================================

SELECT 
	COUNT(like_res.user_id) AS total_like,
	`user`.user_id,
	`user`.full_name
FROM like_res
INNER JOIN `user`
ON like_res.user_id = `user`.user_id
GROUP BY like_res.user_id
ORDER BY total_like DESC
LIMIT 5;


# ======================================================
# QUERY 2: TÌM 2 NHÀ HÀNG CÓ LƯỢT LIKE NHIỀU NHẤT
# ======================================================

SELECT 
	COUNT(like_res.res_id) AS total_like,
	restaurant.res_id,
	restaurant.res_name
FROM like_res
INNER JOIN restaurant
ON like_res.res_id = restaurant.res_id
GROUP BY like_res.res_id
ORDER BY total_like DESC
LIMIT 2;


# ======================================================
# QUERY 3: TÌM NGƯỜI ĐẶT HÀNG NHIỀU NHẤT
# ======================================================

SELECT 
	COUNT(`order`.user_id) AS total_order,
	`user`.user_id,
	`user`.full_name
FROM `order`
INNER JOIN `user`
ON `order`.user_id = `user`.user_id
GROUP BY `order`.user_id
ORDER BY total_order DESC
LIMIT 1;


# ======================================================
# QUERY 4: TÌM NGƯỜI DÙNG KHÔNG HOẠT ĐỘNG
# không order, không like, không rate
# ======================================================

SELECT 
	`user`.user_id,
	`user`.full_name,
	`user`.email
FROM `user`
LEFT JOIN `order`
ON `user`.user_id = `order`.user_id
LEFT JOIN like_res
ON `user`.user_id = like_res.user_id
LEFT JOIN rate_res
ON `user`.user_id = rate_res.user_id
WHERE `order`.user_id IS NULL
AND like_res.user_id IS NULL
AND rate_res.user_id IS NULL;