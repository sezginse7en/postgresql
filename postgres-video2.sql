-----ŞEMA OLUŞTURMA---------------------------------
create schema sales;
create schema stock;

-----IF NOT EXIST-----------------------------------

create schema if not exists sales;
create schema if not exists stock;

-----TABLO OLUŞTURMA--------------------------------

create table if not exists sales.product(
	
	id SERIAL PRIMARY KEY,
	name TEXT NOT NULL,
	price NUMERIC(10,2),
	stock INT
);

-----AKTIF ŞEMAYI GÖRME------------------------------

show search_path;

--ALTER -> yapısal değişiklik, UPDATE -> veri güncellemesi

ALTER TABLE sales.product 
ADD COLUMN category TEXT;

-- 1 satur product => id + name + price + stock + category

select * from sales.product;

--TABLOYA VERİ EKLEME--------------------------------------

INSERT INTO sales.product (name, category, price, stock) VALUES
('Laptop Pro 14"',     'Elektronik', 25000.00, 10);

------------------------------------------------------------
select * from sales.product;
------------------------------------------------------------
INSERT INTO sales.product (name, category, price, stock) VALUES
('Gaming Mouse',       'Aksesuar',      950.00, 40),
('Kablolu Mouse',       'Aksesuar',      150.00, 40),
('ABC Monitor 27"',        'Elektronik',   8200.00, 12),
('DEF Monitor 27"',        'Elektronik',   7000.00, 12),
('XYZ Monitor 27"',        'Elektronik',   5000.00, 0),
('XYZ Monitor 32"',        'Elektronik',   21000.00, 18),
('Tablet Mini',        'Elektronik',   5200.00,  0),
('Klavye Mekanik',     'Aksesuar',     1700.00, 20),
('Kulaklık Bluetooth', 'Aksesuar',     1300.00, 15),
('Kulaklık Kablolu', 'Aksesuar',     300.00, 30),
('Masaüstü PC',        'Bilgisayar',  32000.00,  5),
('SSD 1TB',            'Depolama',     2800.00, 25),
('Kablo',            NULL,     100.00, 250);


 --- SELECT WHERE
---------------------------------------------
select * from sales.product;
---------------------------------------------
select name,price from sales.product;
---------------------------------------------
select * from sales.product
where + koşul;
---------------------------------------------
select * from sales.product
where price > 10000;
---------------------------------------------
select * from sales.product
where stock = 0;
---------------------------------------------
select * from sales.product
where price > 8000 and price < 20000;
---------------------------------------------
select * from sales.product
where price between  8000 and 20000;
---------------------------------------------
select * from sales.product
where category IN ('Elektronik','Aksesuar')
---------------------------------------------
select * from sales.product
where category NOT IN ('Elektronik','Aksesuar')
---------------------------------------------
select * from sales.product
WHERE name like 'Kulak%'
---------------------------------------------
select * from sales.product
WHERE name like '%Mouse'
---------------------------------------------
select * from sales.product
WHERE name like '%Kablolu%'
---------------------------------------------
select * from sales.product
WHERE category IS NULL
---------------------------------------------
select * from sales.product
WHERE category IS NOT NULL


---ORDER BY SIRALAMA-------------------------
select * from sales.product
ORDER BY id asc
---------------------------------------------
select * from sales.product
ORDER BY id desc
---------------------------------------------
select * from sales.product
ORDER BY price asc
---------------------------------------------
select * from sales.product
ORDER BY stock desc, price asc


--LIMIT OFFSET-------------------------------------------
/*
 LIMIT : getirilecek kayıt sayısı
 OFFSET : tabolada atlanacak kayıt sayısı
 LIMIT S, OFFSET (N-1)*S
 
 Tek sayfada 3 sayıda kayıt getirmek istersek :
 1. sayfa => LIMIT 3, OFFSET 0
 2. sayfa => LIMIT 3, OFFSET 3
 3. sayfa => LIMIT 3, OFFSET 6
 
*/
select * from sales.product
ORDER BY id asc
LIMIT 3 OFFSET 6
--LIMIT S, OFFSET (N-1)*S


--UPDATE DELETE--------------------------------
UPDATE sales.product
SET stock = 5
WHERE id = 6;
------------------------------------------------------------
select * from sales.product
------------------------------------------------------------
DELETE FROM sales.product
WHERE id = 2
------------------------------------------------------------
select * from sales.product
------------------------------------------------------------
DELETE FROM sales.product
where category = 'Aksesuar'
------------------------------------------------------------
select * from sales.product
where category = 'Aksesuar'



/* ÖDEV
Bir elektronik mağazasında çalışıyorsunuz diyelim, karşınızda da mağazanın veritabanı var. 
Müşteri geliyor ve size “Bana Elektronik kategorisindeki stokta olan monitörleri göster. 
Fiyatı 5000 ile 20000 TL arasında olsun. Ama marka ismi ‘XYZ’ ile başlayanları görmek istemiyorum. 
Ürün adını ve fiyatını, en uygun fiyattan en pahalıya doğru sıralar mısın? 
Ayrıca sadece ilk 3 tanesini görmek istiyorum.”
*/











