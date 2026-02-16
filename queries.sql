-- table creation

create table if not exists users(
  user_id serial primary key,
  name varchar(50) not null,
  email varchar(50) unique not null,
  password varchar(50) not null,
  phone int not null,
  role varchar(10) check (role in ('Admin','Customer'))
);

create table if not exists vehicles(
  vehicle_id serial primary key,
  name varchar(50) not null,
  type varchar(10) not null check (type in ('car','bike','truck')),
  model int not null,
  registration_number varchar(20) unique not null,
  rental_price int not null,
  status varchar(15) check (status in ('available','rented','maintenance'))
);

create table if not exists bookings(
  booking_id serial primary key,
  user_id int references users(user_id),
  vehicle_id int references vehicles(vehicle_id),
  start_date date not null,
  end_date date not null,
  status varchar(20) check(status in ('pending','confirmed','completed','cancelled')),
  total_cost int
);

-- Data Insertion

INSERT INTO users (user_id, name, email, password, phone, role) VALUES
(1, 'Alice', 'alice@example.com', 'alice123', 1234567890, 'Customer'),
(2, 'Bob', 'bob@example.com', 'bob123', 987654321, 'Admin'),
(3, 'Charlie', 'charlie@example.com', 'charlie123', 1122334455, 'Customer');

INSERT INTO vehicles (vehicle_id, name, type, model, registration_number, rental_price, status) VALUES
(1, 'Toyota Corolla', 'car', 2022, 'ABC-123', 50, 'available'),
(2, 'Honda Civic', 'car', 2021, 'DEF-456', 60, 'rented'),
(3, 'Yamaha R15', 'bike', 2023, 'GHI-789', 30, 'available'),
(4, 'Ford F-150', 'truck', 2020, 'JKL-012', 100, 'maintenance');

INSERT INTO bookings (booking_id, user_id, vehicle_id, start_date, end_date, status, total_cost) VALUES
(1, 1, 2, '2023-10-01', '2023-10-05', 'completed', 240),
(2, 1, 2, '2023-11-01', '2023-11-03', 'completed', 120),
(3, 3, 2, '2023-12-01', '2023-12-02', 'confirmed', 60),
(4, 1, 1, '2023-12-10', '2023-12-12', 'pending', 100);



-- solutions
-- query 1
select b.booking_id, u.name as customer_name, v.name as vehicle_name, b.start_date, b.end_date, b.status from
bookings as b 
join 
users as u 
on b.user_id = u.user_id
join 
vehicles as v 
on b.vehicle_id = v.vehicle_id;


-- query 2
select * from vehicles where vehicle_id not in (select vehicle_id from bookings);

-- query 3
select * from vehicles where type='car';

-- query 4
select name as vehicle_name,count(*) from
bookings as b 
join
vehicles as v 
on b.vehicle_id = v.vehicle_id
group by name having (count(*)>2);