-- Ejercicio 1:
SELECT flight_id, route_no, status
FROM bookings.flights
WHERE status = 'On Time';

-- Ejercicio 2: (no salen resultados por que la base de datos no tiene nada mayor a ese número)
SELECT *
FROM bookings
WHERE total_amount > 1000000;

-- Ejercicio 3: 
SELECT *
FROM bookings.airplanes_data;

-- Ejercicio 4: (aquí, igualmente, no aparece ningún resultado por que en esta versión de la BBDD no hay ningún avión con ese código)
SELECT f.flight_id
FROM bookings.flights f
JOIN bookings.routes r ON f.route_no = r.route_no
WHERE r.airplane_code = '733';

-- Ejercicio 5: (En esta BBDD no hay ningún pasajero con ese nombre, por lo que no dará respuestas. Si cambiaramos Irina por otro nombre, como Claudio, sí aparecerían esos usuarios llamados así)
SELECT *
FROM bookings.tickets
WHERE passenger_name LIKE 'IRINA %';

-- Ejercicio 6:
SELECT city AS ciudad, COUNT(*) AS num_aeropuertos
FROM bookings.airports_data
GROUP BY city
HAVING COUNT(*) > 1;

-- Ejercicio 7:
SELECT airplane_code AS modelo, COUNT(*) AS num_vuelos
FROM bookings.routes
GROUP BY airplane_code
ORDER BY num_vuelos DESC;

-- Ejercicio 8:
SELECT book_ref, COUNT(*) AS num_tickets
FROM bookings.tickets
GROUP BY book_ref
HAVING COUNT(*) > 1
ORDER BY num_tickets DESC;

-- Ejercicio 9:
SELECT *, actual_departure - scheduled_departure AS retraso
FROM bookings.flights
WHERE actual_departure IS NOT NULL
  AND actual_departure - scheduled_departure > INTERVAL '1 hour'
ORDER BY retraso DESC;

