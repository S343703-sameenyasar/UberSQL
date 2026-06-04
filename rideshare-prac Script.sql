SELECT * FROM drivers d;

SELECT * FROM users u ;

SELECT * FROM paymants;

SELECT * FROM cancellations c  ;

SELECT * FROM trips t ;

SELECT * FROM locations l  ;



--Driver with best rating
SELECT u.name,d.driver_id, MAX(d.rating)
FROM drivers d JOIN users u 
ON d.user_id = u.user_id ;


-- Highest amount of trips from which area
Select MAX(pickup_location_id), city, zone_name 
FROM locations l 
JOIN trips t 
ON l.location_id = t.pickup_location_id;



-- Driver income cummlatively
SELECT d.driver_id ,t.Trip_id,p.amount, SUM(p.amount ) OVER(partition By d.driver_id  Order BY t.trip_id ) AS Total
FROM drivers d 
Join trips t 
ON  d.driver_id = t.driver_id 
JOIN payments p 
ON  t.trip_id = p.trip_id 
Order BY d.driver_id,t.trip_id  ASC;




--Driver with the highest income
WITH DriverInfo (driver_id, user_id,Trip_id,amount,Total)

as(

SELECT d.driver_id ,d.user_id ,t.Trip_id,p.amount, SUM(p.amount ) OVER(partition By d.driver_id  Order BY t.trip_id ) AS Total
FROM drivers d 
Join trips t 
ON  d.driver_id = t.driver_id 
JOIN payments p 
ON  t.trip_id = p.trip_id 
)

SELECT driver_id , di.user_id, u.name, MAX(Total)
FROM DriverInfo di
JOIN users u 
ON di.user_id = u.user_id ;


-- Driver with Highest cancellations
SELECT u.name,d.driver_id,t.trip_id,c.cancel_id ,COUNT(c.cancel_id) AS TotalCancellations
FROM cancellations c 
JOIN trips t ON c.trip_id = t.trip_id  
JOIN drivers d ON d.driver_id = t.driver_id
JOIN users u ON u.user_id = d.driver_id 
AND c.cancelled_by = 'driver'
GROUP  BY d.driver_id 
Order BY TotalCancellations DESC 
Limit 1;




