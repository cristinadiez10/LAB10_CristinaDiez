USE sakila;
-- Obtener todos los datos de las tablas actor, film y customer
SELECT * FROM actor;
SELECT * FROM film;
SELECT * FROM customer;
-- Obtener títulos de películas
SELECT title FROM film;
-- Obtener una lista única de idiomas de las películas bajo el alias language
SELECT DISTINCT name AS language FROM language;
-- 5.1 ¿Cuántas tiendas tiene la empresa?
SELECT COUNT(*) AS store_count 
FROM store;
-- 5.2 ¿Cuántos empleados tiene la empresa?
SELECT 
    COUNT(*) AS employee_count
FROM staff; 
-- 5.3 ¿Devolver una lista solo con los nombres de los empleados?
SELECT first_name, last_name 
FROM staff;
-- Seleccionar todos los actores con el nombre "Scarlett"
SELECT * FROM actor
WHERE first_name = 'Scarlett';
-- Seleccionar todos los actores con el apellido "Johansson"
SELECT * FROM actor
WHERE last_name = 'Johansson';
-- ¿Cuántas películas están disponibles para alquilar?
SELECT COUNT(*) AS available_films 
FROM inventory;
-- ¿Cuántas películas se han alquilado?
SELECT COUNT(*) AS rented_films
 FROM rental;
 -- ¿Cuál es el período de alquiler más corto y más largo?
SELECT 
  MIN(rental_duration) AS min_rental_period,
  MAX(rental_duration) AS max_rental_period
FROM film;
-- ¿Cuál es la duración más corta y más larga de una película?
SELECT 
  MIN(length) AS min_duration,
  MAX(length) AS max_duration
FROM film;
-- ¿Cuál es la duración media de una película?
SELECT 
  ROUND(AVG(length), 2) AS avg_duration
FROM film;
-- ¿Cuál es la duración promedio expresada en formato (horas, minutos)?
SELECT 
  FLOOR(AVG(length) / 60) AS avg_hours,
  ROUND(AVG(length) % 60) AS avg_minutes
FROM film;
-- ¿Cuántas películas duran más de 3 horas?
SELECT COUNT(*) AS over_3_hours
FROM film
WHERE length > 180;
-- Formatear el nombre y el correo electrónico
SELECT 
  CONCAT(first_name, ' ', UPPER(last_name), ' - ', email) AS formatted_contact
FROM customer;
-- ¿Cuál es la duración del título más largo de una película?
SELECT 
  MAX(CHAR_LENGTH(title)) AS max_title_length
FROM film;