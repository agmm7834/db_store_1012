INSERT INTO users(full_name,email,password_hash,role) VALUES
('Ali Ahmed','ali@example.com','hash1','customer'),
('Gulnora Karimova','gul@example.com','hash2','customer'),
('Bekzod Rakhmon','bek@example.com','hash3','customer'),
('Mariya Sultanova','mariya@example.com','hash4','customer'),
('Rustam Ismoil','rustam@example.com','hash5','admin');

INSERT INTO categories(name,slug,parent_id) VALUES
('Electronics','electronics',NULL),
('Computers','computers',1),
('Smartphones','smartphones',1),
('Home Appliances','home-appliances',NULL),
('Accessories','accessories',NULL);

INSERT INTO products(sku,title,description,price,category_id) VALUES
('SKU-1001','Laptop Pro 14','14-inch laptop, 16GB RAM',1299.99,2),
('SKU-1002','Smartphone X','128GB smartphone',799.00,3),
('SKU-1003','Wireless Headphones','Noise cancelling',199.50,5),
('SKU-1004','4K Monitor 27','27-inch IPS 4K',349.99,2),
('SKU-1005','Electric Kettle','1.7L boil kettle',49.90,4);

INSERT INTO product_images(product_id,url,alt,position) VALUES
(1,'https://cdn/img1.jpg','Laptop',1),
(2,'https://cdn/img2.jpg','Phone',1),
(3,'https://cdn/img3.jpg','Headphones',1),
(4,'https://cdn/img4.jpg','Monitor',1),
(5,'https://cdn/img5.jpg','Kettle',1);

INSERT INTO inventory(product_id,stock,reserved) VALUES
(1,10,1),
(2,25,2),
(3,50,5),
(4,15,0),
(5,100,10);

INSERT INTO addresses(user_id,line1,city,country,is_default) VALUES
(1,'123 Amir Temur','Tashkent','Uzbekistan',true),
(2,'45 Navoi Ave','Samarkand','Uzbekistan',true),
(3,'Pushkin St','Bukhara','Uzbekistan',true),
(4,'Mirabad','Namangan','Uzbekistan',true),
(5,'Independence Ave','Fergana','Uzbekistan',true);

INSERT INTO orders(user_id,status,total) VALUES
(1,'pending',1299.99),
(2,'confirmed',799.00),
(3,'shipped',249.50),
(4,'delivered',399.99),
(5,'cancelled',49.90);

INSERT INTO order_items(order_id,product_id,quantity,unit_price) VALUES
(1,1,1,1299.99),
(2,2,1,799.00),
(3,3,1,199.50),
(4,4,1,349.99),
(5,5,1,49.90);

INSERT INTO payments(order_id,amount,method,status) VALUES
(1,1299.99,'card','pending'),
(2,799.00,'card','completed'),
(3,249.50,'paypal','completed'),
(4,399.99,'card','completed'),
(5,49.90,'card','failed');

INSERT INTO reviews(product_id,user_id,rating,title,body) VALUES
(1,1,5,'Excellent','Very good'),
(2,2,4,'Good phone','Nice camera'),
(3,3,4,'Comfortable','Good sound'),
(4,4,5,'Amazing','4K quality'),
(5,5,3,'Works fine','Value for money');
